-- Only the server owns the animal. Peers receive farm-scoped inspection
-- details and public pickup sites, never the outcome draw or saved animal.
FreeformRecovery = {}
local R = FreeformRecovery
local D = DerwenFieldPastures
local finders = {"Gareth Roberts", "Carys Jones", "Rhys Evans", "Megan Hughes", "Dafydd Williams"}
local fields = {
    "key","farmId","state","time","due","recover","animalXML","individual",
    "uid","identity","pendingVehicle","pendingCount","subType","subTypeIndex","animalType","age","health","breed","name","variation",
    "originX","originZ","location","stage","material","site","finder","notified","pickupName",
    "x","z","yaw","field","tier","status","value","day","period","confirmed","reported"
}
local numeric = {}
for _, k in ipairs({"farmId","pendingCount","time","due","recover","individual","subTypeIndex","age","health","variation",
    "originX","originZ","notified","x","z","yaw","field","value","day","period","confirmed","reported"}) do
    numeric[k] = true
end

function R:removeFarm(farmId)
    for k,r in pairs(self.records) do
        if r.farmId==farmId then self.records[k]=nil end
    end
    self.revision = self.revision+1
end

function R.start()
    g_messageCenter:subscribe(MessageType.FARM_DELETED,R.removeFarm,R)
    R.records, R.peers, R.visible, R.rolled = {}, {}, {}, {}
    R.timer, R.serial, R.revision, R.seed, R.lastHour = 0, 0, 1, nil, nil
    R.elapsed, R.error = 0, nil
    g_currentMission.derwenPastureRecovery = {inspect=R.inspect}
end

function R.stop()
    g_messageCenter:unsubscribeAll(R)
    if g_currentMission then g_currentMission.derwenPastureRecovery = nil end
    FreeformRecoveryScene.clear()
    R.records, R.peers, R.visible, R.rolled = {}, {}, {}, {}
end

function R.register(reg)
    local base = "fieldPastures.recovery"
    for _, k in ipairs({"serial","seed","hour","count","rollCount"}) do reg(XMLValueType.INT, base.."#"..k) end
    for _, k in ipairs(fields) do reg(XMLValueType.STRING, base..".case(?)#"..k) end
    reg(XMLValueType.STRING, base..".roll(?)#site")
    reg(XMLValueType.INT, base..".roll(?)#day")
end

function R.save(xml)
    -- A queued arrival can complete between ticks. Inspect without flushing
    -- here because the vehicle may have already been written to this save.
    for _,r in pairs(R.records) do
        if r.pending then R.reconcile(r,true) end
    end
    local base = "fieldPastures.recovery"
    xml:setInt(base.."#serial", R.serial)
    if R.seed then xml:setInt(base.."#seed", R.seed) end
    if R.lastHour then xml:setInt(base.."#hour", R.lastHour) end
    local n = 0
    for _, r in pairs(R.records) do
        local path = string.format("%s.case(%d)#", base, n)
        for _, k in ipairs(fields) do
            if r[k] ~= nil then xml:setString(path..k, tostring(r[k])) end
        end
        n = n + 1
    end
    xml:setInt(base.."#count", n)
    n = 0
    for site, day in pairs(R.rolled) do
        local path = string.format("%s.roll(%d)#", base, n)
        xml:setString(path.."site", site)
        xml:setInt(path.."day", day)
        n = n + 1
    end
    xml:setInt(base.."#rollCount", n)
end

function R.load(xml)
    local base = "fieldPastures.recovery"
    R.serial, R.seed = xml:getInt(base.."#serial",0), xml:getInt(base.."#seed")
    R.lastHour = xml:getInt(base.."#hour")
    R.records, R.rolled = {}, {}
    for i = 0, xml:getInt(base.."#count",0)-1 do
        local path, r = string.format("%s.case(%d)#",base,i), {}
        for _, k in ipairs(fields) do
            local v = xml:getString(path..k)
            if numeric[k] then v = tonumber(v) end
            r[k] = v
        end
        if r.state=="FOUND" then r.state="RESTORING" end
        if r.key and r.farmId and r.originX and r.originZ and r.due then R.records[r.key] = r end
    end
    for i = 0, xml:getInt(base.."#rollCount",0)-1 do
        local path = string.format("%s.roll(%d)#",base,i)
        local site = xml:getString(path.."site")
        if site then R.rolled[site] = xml:getInt(path.."day") end
    end
    R.revision = R.revision + 1
end

local function count(c)
    return c.getNumAnimals and c:getNumAnimals() or c.numAnimals or 0
end

local function identity(c)
    if not c.uniqueId then return "" end
    local sub=g_currentMission.animalSystem:getSubTypeByIndex(fpMpGetClusterSubTypeIndexForNetwork(c))
    local kind=sub and g_currentMission.animalSystem:getTypeByIndex(sub.typeIndex)
    return table.concat({tostring(kind and kind.name),tostring(c.farmId),tostring(c.uniqueId),
        tostring(c.birthday and c.birthday.country)}, "/")
end

-- The frozen snapshot uses the same serializer and schema as a grazing
-- session. Keep the original XML even if the provider is later disabled.
local storageKey = "fieldPastures.session(0)"
local function snapshot(c, farm, individual)
    local system = D.createNativePastureClusterSystem(farm, {})
    if not system then return end
    local animal = c
    if individual then
        if count(c) ~= 1 or type(system.animals) ~= "table" then return end
        system.animals = {c}
    else
        animal = c:clone()
        if not animal or animal == c then return end
        animal:changeNumAnimals(1-count(animal))
        if count(animal) ~= 1 then return end
        system:addPendingAddCluster(animal)
        system:updateNow()
    end
    local xml = XMLFile.create("fpSingleAnimal", "", "fieldPastures", D.recoverySchema())
    if not xml then return end
    local ok, data = pcall(function()
        system:saveToXMLFile(xml, storageKey, nil)
        if not xml:hasProperty(storageKey..".animal(0)") and not xml:hasProperty(storageKey..".cluster(0)") then return end
        return xml:getAsString()
    end)
    xml:delete()
    if ok and data and #data > 0 then return data, animal end
end

local function restore(r)
    if r.held then return r.held end
    local system = D.createNativePastureClusterSystem(r.farmId, {})
    if not system or not r.animalXML or (r.individual==1 and type(system.animals)~="table") then return end
    local handle = loadXMLFileFromMemory("fpSingleAnimal", r.animalXML)
    if not handle or handle==0 then return end
    local xml = XMLFile.new("fpSingleAnimal", "", handle, D.recoverySchema())
    local ok = pcall(function()
        system:loadFromXMLFile(xml, storageKey)
        system:updateNow()
    end)
    xml:delete()
    if not ok then return end
    local list = system:getClusters()
    local c = list and list[1]
    if not c or #list~=1 or count(c)~=1 or (r.identity and r.identity~="" and identity(c)~=r.identity) then return end
    r.held = c
    r.subTypeIndex = fpMpGetClusterSubTypeIndexForNetwork(c)
    return c
end

-- Local reproducible draws avoid perturbing weather and other mods.
local function roll(site, hour, purpose)
    local n = R.seed
    local text = site.."/"..tostring(hour).."/"..purpose
    for i=1,#text do n = (n*131+string.byte(text,i))%2147483647 end
    -- Mix adjacent hour values non-linearly before sampling. Keep all
    -- intermediate products below the exact integer range of a double.
    for i=1,4 do
        n=(n*48271+(n%65536)^2*257+17)%2147483647
    end
    return n/2147483647
end

function R.risk(damage, species)
    local worst, sum = nil, 0
    for _, bay in ipairs(damage) do
        sum = sum + bay.risk
        if not worst or bay.risk > worst.risk then worst = bay end
    end
    if not worst then return 0 end
    local p = worst.risk + (sum-worst.risk)*0.25
    if species=="COW" and worst.risk<0.6 then p=p*0.6 end
    return math.min(0.9, p), worst
end

local function selectAnimal(session, fraction)
    local total = 0
    for _, c in ipairs(session.storedClusters) do
        if not c.isDead and not c.isSold then total = total+count(c) end
    end
    local pos = math.floor(fraction*total)
    for i, c in ipairs(session.storedClusters) do
        if not c.isDead and not c.isSold then
            pos = pos-count(c)
            if pos<0 then return i,c end
        end
    end
end

local function expose(session, hour, minute)
    local api = g_currentMission.derwenWelshBoundary
    if not api or not session.polygon or #session.polygon<3 or not session.storedClusters
        or #session.storedClusters==0 or not session.farmId or session.farmId<=0 then return end
    local day = math.floor(hour/24)
    local site = D.recoverySite(session)
    if R.rolled[site]==day then return end
    local damage = api.damaged(session.polygon)
    if not damage or not damage[1] then return end
    local index, c = selectAnimal(session,roll(site,hour,"animal"))
    if not c then return end
    local subIndex = fpMpGetClusterSubTypeIndexForNetwork(c)
    local sub = g_currentMission.animalSystem:getSubTypeByIndex(subIndex)
    if not sub then return end
    local species = g_currentMission.animalSystem:getTypeByIndex(sub.typeIndex).name
    if string.find(string.upper(sub.name or ""), "GOAT", 1, true) then species = "GOAT" end
    local p, bay = R.risk(damage, species)
    -- Equivalent daily probability with uninterrupted exposure. Re-evaluate
    -- at each game hour, so repairs don't leave a full day's risk pending.
    if not bay or roll(site,hour,"escape") >= 1-(1-p)^(1/24) then return end
    local individual = c.isIndividual==true or c.uniqueId~=nil or c.genetics~=nil
    local data, held = snapshot(c,session.farmId,individual)
    if not data then
        Logging.warning("[Freeform Pastures] Could not preserve one animal, leaving paddock unchanged")
        return
    end
    local found = roll(site,hour,"found")<0.75
    local serial = R.serial+1
    local r = {
        key=string.format("FP-%d-%d-%d",session.farmId,R.seed,serial),
        farmId=session.farmId, site=site, location=D.recoveryLocation(session),
        originX=bay.x, originZ=bay.z, stage=bay.stage, material=bay.material,
        time=minute, state="SEARCH", recover=found and 1 or 0,
        due=minute+1440+(found and 1+math.floor(roll(site,hour,"delay")*1440) or 0),
        finder=finders[1+math.floor(roll(site,hour,"finder")*#finders)],
        animalXML=data, held=held, individual=individual and 1 or 0,
        uid=tostring(c.uniqueId or ""), identity=individual and identity(c) or "", name=tostring(c.name or ""), breed=tostring(c.breed or ""),
        subType=sub.name, subTypeIndex=subIndex, animalType=species,
        age=fpMpGetClusterAgeForNetwork(c), health=tonumber(c.health) or 0, variation=tonumber(c.variation) or 1
    }
    local insurance = g_currentMission.derwenLivestockInsurance
    if insurance then
        local s = insurance.snapshot(session.farmId,held)
        if not s then return end
        r.tier,r.status,r.value,r.day,r.period=s.tier,s.status,s.value,s.day,s.period
    end
    -- A last-head departure may remove the client's only visual provider.
    if g_client and individual and c.visualAnimal then
        pcall(FreeformRecoveryVisual.remember,g_currentMission,c.visualAnimal)
    end
    if not D:removeEscapedHead(session,index,c) then return end
    R.records[r.key], R.rolled[site], R.serial = r,day,serial
    R.revision = R.revision + 1
    D:refreshAfterDeparture(session)
end

local function description(r)
    local species = ({SHEEP="sheep",GOAT="goat",COW="cow",ALPACA="alpaca"})[r.animalType] or "animal"
    if r.name and r.name~="" then return species.." ("..r.name..")" end
    return species
end

function R.inspect(farmId,x,z)
    local latest
    for _, r in pairs(R.records or {}) do
        if r.farmId==farmId and (r.originX-x)^2+(r.originZ-z)^2<0.35^2
            and (not latest or latest.time<r.time) then latest=r end
    end
    if latest then
        return string.format("Escape tracks here: 1 %s from %s",description(latest),latest.location)
    end
end

local function display(text)
    g_currentMission:addIngameNotification(FSBaseMission.INGAME_NOTIFICATION_OK,text)
end

local function localFarm()
    return g_localPlayer and g_localPlayer:getFarmId() or 0
end

-- A complete replacement is sent only on a change, new connection or farm
-- switch. The event contains no policy details or future recovery information.
FreeformRecoveryEvent = {}
local E = FreeformRecoveryEvent
local eventMt = Class(E,Event)
InitEventClass(E,"FreeformRecoveryEvent")
function E.emptyNew() return Event.new(eventMt) end
local public = {"key","time","originX","originZ","location","animalType","name"}
local found = {"finder","x","z","yaw","field","subTypeIndex","age","variation"}

function E.new(farm,hud)
    local event = E.emptyNew()
    event.farm, event.hud, event.rows = farm,hud,{}
    if not hud then
        for _,r in pairs(R.records) do
            if r.farmId==farm then event.rows[#event.rows+1]=r end
        end
    end
    return event
end

local function writeFields(stream,r,list)
    for _,k in ipairs(list) do streamWriteString(stream,tostring(r[k] or "")) end
end
local function readFields(stream,r,list)
    for _,k in ipairs(list) do
        local v=streamReadString(stream)
        if numeric[k] then v=tonumber(v) end
        r[k]=v
    end
end
function E:writeStream(stream,connection)
    streamWriteInt32(stream,self.farm)
    streamWriteBool(stream,self.hud~=nil)
    if self.hud then streamWriteString(stream,self.hud) return end
    streamWriteInt32(stream,#self.rows)
    for _,r in ipairs(self.rows) do
        writeFields(stream,r,public)
        streamWriteBool(stream,r.state=="FOUND")
        if r.state=="FOUND" then
            writeFields(stream,r,found)
            local look=FreeformRecoveryVisual.describe(r)
            streamWriteBool(stream,look~=nil)
            if look then writeFields(stream,look,FreeformRecoveryVisual.fields) end
        end
    end
end

function E:readStream(stream,connection)
    if not connection:getIsServer() or g_server then return end
    local farm=streamReadInt32(stream)
    if streamReadBool(stream) then
        local text=streamReadString(stream)
        if localFarm()==farm then display(text) end
        return
    end
    local records={}
    for i=1,streamReadInt32(stream) do
        local r={farmId=farm}
        readFields(stream,r,public)
        if streamReadBool(stream) then
            r.state="FOUND"
            readFields(stream,r,found)
            if streamReadBool(stream) then
                r.look={}
                readFields(stream,r.look,FreeformRecoveryVisual.fields)
            end
        end
        records[r.key]=r
    end
    R.records=records
end

local function eachPeer(callback)
    local players = g_currentMission.playerSystem
    if not players then return end
    for i=1,players:getPlayerCount() do
        local p=players:getPlayerByIndex(i)
        local connection=p and p.connection
        if connection and not connection:getIsLocal() and not connection:getIsServer() then
            callback(connection,p:getFarmId() or 0)
        end
    end
end

local function sync()
    local active={}
    eachPeer(function(c,farm)
        local stamp = farm.."/"..R.revision
        if R.peers[c]~=stamp then c:sendEvent(E.new(farm)) end
        active[c]=stamp
    end)
    R.peers=active
end

local function notify(r)
    local where = r.field and r.field>0 and ("the entrance to field "..r.field) or r.pickupName or "the marked loading bay"
    local title = "Livestock found"
    local body = string.format("I've found your %s from %s. I'm waiting by %s. Bring a livestock trailer to the map marker. - %s",
        description(r),r.location,where,r.finder)
    local m=g_currentMission
    if m.derwenPhoneAPI and m.derwenPhoneAPI.sendNotification then
        local ok,sent=pcall(m.derwenPhoneAPI.sendNotification,r.finder,title,body,
            {sourceId="FreeformPastures",farmId=r.farmId,dedupKey=r.key})
        if ok and sent then return true end
    end
    if m.derwenLivestockInsurance then
        local ok,sent=pcall(m.derwenLivestockInsurance.found,r,title,body)
        if ok and sent then return true end
    end
    local sent=false
    local message="Found your "..description(r).." at "..where..". Bring a livestock trailer."
    if g_client and localFarm()==r.farmId then display(message) sent=true end
    eachPeer(function(c,farm)
        if farm==r.farmId then c:sendEvent(E.new(farm,message)) sent=true end
    end)
    return sent
end

local rangeSq=12*12
function R.nearest(farm,x,z)
    local best,distance=nil,rangeSq
    for _,r in pairs(R.records or {}) do
        if r.state=="FOUND" and r.farmId==farm and r.x and r.z then
            local d=(r.x-x)^2+(r.z-z)^2
            if d<=distance then best,distance=r,d end
        end
    end
    return best
end

local function contains(trailer,r)
    local n=0
    for _,c in ipairs(trailer:getClusters()) do
        if c==r.held or (r.identity and r.identity~="" and identity(c)==r.identity) then return true,n end
        if fpMpGetClusterSubTypeIndexForNetwork(c)==r.subTypeIndex then n=n+count(c) end
    end
    return false,n
end

-- The RM trailer wrapper may return while updateNow is still pending.
-- Keep the case locked while the same individual remains in its queue.
local function releasePending(r)
    r.pending,r.pendingCount,r.pendingVehicle=nil,nil,nil
    return false
end

function R.reconcile(r,saving)
    local pending=r.pending
    local trailer=pending and pending.trailer or g_currentMission.vehicleSystem:getVehicleByUniqueId(r.pendingVehicle)
    if not trailer or trailer.isDeleted or trailer.markedForDeletion then return releasePending(r) end
    local system=trailer:getClusterSystem()
    local present,n=contains(trailer,r)
    local queued=system.clustersToAdd and r.held and system.clustersToAdd[r.held]
    if queued and not present and not saving then
        pcall(system.updateNow,system)
        present,n=contains(trailer,r)
        queued=system.clustersToAdd and system.clustersToAdd[r.held]
    end
    if present or (r.individual==0 and n==r.pendingCount+1) then
        R.records[r.key]=nil
        R.revision=R.revision+1
        return true
    end
    if queued then return false end
    return releasePending(r)
end

function R.collect(trailer,farm,connection,key)
    local r=R.records[key]
    if not g_server or not r or r.farmId~=farm or r.state~="FOUND" or not r.x or r.pending or r.pendingVehicle then
        return false,"This animal is unavailable."
    end
    local m=g_currentMission
    local player=connection and m.playerSystem:getPlayerByConnection(connection) or nil
    if not connection then player=g_localPlayer end
    if not player or player:getFarmId()~=farm or fpMpGetVehicleOwnerFarmId(trailer)~=farm
        or not m:getHasPlayerPermission(Farm.PERMISSION.TRADE_ANIMALS,connection,farm) then
        return false,"You need permission to collect this farm's livestock."
    end
    local vehicle=player:getCurrentVehicle()
    local root=vehicle and vehicle.rootNode or player.rootNode
    if not root or root==0 then return false,"Move closer to the trailer." end
    local px,_,pz=getWorldTranslation(root)
    local x,_,z=getWorldTranslation(trailer.rootNode)
    if (px-x)^2+(pz-z)^2>35^2 or (r.x-x)^2+(r.z-z)^2>rangeSq then
        return false,"Move the livestock trailer closer to the finder."
    end
    if not trailer.spec_livestockTrailer or not trailer.addCluster or not restore(r) then
        return false,"Check the livestock trailer and the animal's required mods."
    end
    if not trailer:getSupportsAnimalSubType(r.subTypeIndex) or trailer:getNumOfFreeAnimalSlots(r.subTypeIndex)<1 then
        return false,"Bring a compatible livestock trailer with a free space."
    end
    local present,before=contains(trailer,r)
    if present then return false,"This animal is already in the trailer." end
    local id=trailer:getUniqueId()
    if not id or id=="" then return false,"Trailer registration is not ready." end
    r.pendingVehicle,r.pendingCount,r.pending=id,before,{trailer=trailer}
    local ok,err=pcall(trailer.addCluster,trailer,r.held)
    if not ok then Logging.warning("[Freeform Pastures] Recovery transfer: %s",tostring(err)) end
    if R.reconcile(r) then return true,"Recovered animal loaded." end
    return false,"Loading has not been confirmed. The finder will wait."
end

local function advance(r,minute)
    if r.pending or r.pendingVehicle then R.reconcile(r) return end
    if minute<r.due then return end
    if r.recover==0 then
        local env=g_currentMission.environment
        if r.state=="SEARCH" then
            r.state,r.confirmed="LOST",env.currentYear*12+env.currentPeriod
            r.animalXML,r.held=nil,nil
            R.revision=R.revision+1
        end
        local insurance=g_currentMission.derwenLivestockInsurance
        if not r.tier or env.currentYear*12+env.currentPeriod>=r.confirmed+2 then r.reported=1 end
        if not r.reported and insurance and insurance.confirm(r) then r.reported=1 end
        -- Keep the tracks inspectable for a week even if there is no policy.
        if r.reported and minute-r.due>=7*1440 then
            R.records[r.key]=nil
            R.revision=R.revision+1
        end
        return
    end
    if not r.checkAt or R.elapsed>=r.checkAt then
        r.checkAt=R.elapsed+30000
        if r.state=="FOUND" or r.state=="RESTORING" then
            if not FreeformRecoveryScene.valid(r) or not restore(r) then
                r.state,r.x,r.z,r.yaw,r.field="SEARCH",nil,nil,nil,nil
                R.revision=R.revision+1
            elseif r.state=="RESTORING" then
                if not FreeformRecoveryScene.canRespawn(r) then return end
                r.state="FOUND"
                R.revision=R.revision+1
            end
        end
        if r.state=="SEARCH" then
            local site=FreeformRecoveryScene.choose(r,R.records)
            -- A sparse map may only have a usable entrance on a distant parcel.
            if not site then site=FreeformRecoveryScene.choose(r,R.records,math.huge) end
            if site and restore(r) then
                r.x,r.z,r.yaw,r.field=site.x,site.z,site.yaw,site.field
                r.pickupName=site.label
                r.state="FOUND"
                R.revision=R.revision+1
            end
        end
    end
    if r.state=="FOUND" and not r.notified and notify(r) then r.notified=1 end
end

local function guarded(fn,...)
    local ok,err=pcall(fn,...)
    if not ok then
        if R.error~=tostring(err) then Logging.warning("[Freeform Pastures] Recovery: %s",tostring(err)) end
        R.error=tostring(err)
    end
end

local function tick(minute)
    local hour=math.floor(minute/60)
    if not R.seed then R.seed=1+math.floor(math.random()*100000000) end
    if not R.lastHour then R.lastHour=hour end
    if hour>R.lastHour then
        local previous=R.lastHour
        R.lastHour=hour
        for site,day in pairs(R.rolled) do
            if day<math.floor(hour/24) then R.rolled[site]=nil end
        end
        for h=math.max(previous+1,hour-23),hour do
            for _,session in pairs(D.sessions) do
                if session.isPaddock or session.locationType=="paddock" then guarded(expose,session,h,minute) end
            end
        end
    end
    for _,r in pairs(R.records) do guarded(advance,r,minute) end
    sync()
end

function R.update(dt,gameTime)
    if not gameTime or not g_currentMission.isMissionStarted or not g_currentMission.isRunning then return end
    R.elapsed=(R.elapsed or 0)+dt
    R.timer=R.timer-dt
    if R.timer<=0 then
        R.timer=500
        if g_server then guarded(tick,math.floor(gameTime/60000)) end
        if g_client then
            R.visible={}
            for k,r in pairs(R.records) do
                if r.farmId==localFarm() and r.state=="FOUND" then R.visible[k]=r end
            end
        end
    end
    if g_client then guarded(FreeformRecoveryScene.update,R.visible,dt) end
end
