-- Client-only display. The server keeps the sole transferable animal.
-- No animal cluster, registered placeable, inventory, or biology events.
FreeformRecoveryVisual = {}
local V = FreeformRecoveryVisual

-- Only found records carry this data. The herd number on a tag is not
-- the player's farm ID. Preserve leading zeroes on both identifiers.
V.fields = {"tag","herd","day","month","year","country","gender","breed","marked","monitor","fleece"}
function V.describe(record)
    if record.look then return record.look end
    local a = record.held
    if record.individual~=1 or not a or not a.uniqueId or not a.farmId then return end
    local b = a.birthday
    if not b or not (b.day and b.month and b.year and b.country) then return end
    local marked = false
    if a.getMarked then
        local ok,value = pcall(a.getMarked,a)
        marked = ok and value==true
    end
    return {tag=tostring(a.uniqueId), herd=tostring(a.farmId),
        day=b.day, month=b.month, year=b.year, country=b.country,
        gender=a.gender, breed=a.breed or record.breed,
        marked=marked and "1" or "0", monitor=a.monitor and a.monitor.active and "1" or "0",
        fleece=a.fleeceState}
end

local function displayAnimal(record,look,sub)
    local a = {
        uniqueId=look.tag, farmId=look.herd, name=record.name or "",
        breed=look.breed, gender=look.gender, isIndividual=true,
        birthday={day=tonumber(look.day), month=tonumber(look.month),
            year=tonumber(look.year), country=tonumber(look.country)},
        monitor={active=look.monitor=="1"}, marked=look.marked=="1",
        age=record.age==-1 and 0 or record.age, subTypeIndex=record.subTypeIndex, subType=sub.name,
        animalTypeIndex=sub.typeIndex, variation=record.variation,
        fleeceState=tonumber(look.fleece) or 0
    }
    function a:getName() return self.name end
    function a:getBirthday() return self.birthday end
    function a:getMarked() return self.marked end
    function a:getAge() return self.age end
    function a:getSubTypeIndex() return self.subTypeIndex end
    function a:getFleeceState() return self.fleeceState end
    return a
end

-- Resolve the renderer on the host or on a remote client without creating
-- a second Animal. Only take the unbound method, never a live visual.
local function renderer(mission,record)
    local env = _G.FS25_RealisticLivestockRM
    if record.held and record.held.createVisual then return record.held.createVisual end
    if env and env.Animal and env.Animal.createVisual then return env.Animal.createVisual end
    for _,p in pairs(mission.placeableSystem.placeables or {}) do
        local spec = p.spec_husbandryAnimals
        local system = spec and spec.clusterSystem
        for _,a in pairs(system and system.animals or {}) do
            if a.isIndividual and a.createVisual and a.deleteVisual then return a.createVisual end
        end
    end
    for _,bucket in pairs(mission.animalSystem.animals or {}) do
        if type(bucket)=="table" then
            if bucket.isIndividual and bucket.createVisual then return bucket.createVisual end
            for _,a in pairs(bucket) do
                if type(a)=="table" and a.isIndividual and a.createVisual and a.deleteVisual then
                    return a.createVisual
                end
            end
        end
    end
end

-- The figure check reserves +/-1.85 m across and +/-1.95 m along the
-- entrance. Keep the animal's spawn offset and its full collision radius.
local function buildSurface(s,scene,kind,a,radius,attempt)
    local cell = attempt==1 and 0.1 or 0.05
    local inner = radius + (attempt==1 and 0.60 or 0.80)
    local outer = math.min(1.18,radius+0.60)
    local length = radius + 0.76
    local dx,dz = math.sin(scene.yaw),math.cos(scene.yaw)
    s.x,s.z = scene.x+0.65*dz,scene.z-0.65*dx
    -- Follow the working field sweep (+Z towards +X, negative signed XZ
    -- area). Sample the rotated corners on terrain, including on slopes.
    local contour = {}
    s.stage = "terrain"
    for _,corner in ipairs({{-inner,-length},{-inner,length},{outer,length},{outer,-length}}) do
        local side,forward = corner[1],corner[2]
        local x,z = s.x+side*dz+forward*dx,s.z-side*dx+forward*dz
        contour[#contour+1] = x
        contour[#contour+1] = getTerrainHeightAtWorldPos(g_terrainNode,x,0,z)
        contour[#contour+1] = z
    end
    s.stage = "createNavMesh"
    s.mesh = createNavMesh("FreeformRecoveredAnimal")
    if not s.mesh or s.mesh==0 then return false,"mesh allocation failed" end
    s.stage = "link"
    link(getRootNode(),s.mesh)
    local mask = CollisionFlag.TREE + CollisionFlag.ANIMAL_NAV_MESH_BLOCKING
    s.stage = "buildNavMeshFromContour"
    local built = buildNavMeshFromContour(s.mesh,contour,g_terrainNode,mask,cell,0.1,
        a.height or 1.6,radius,a.maxClimbMeters or 0.8,a.maxSlope or math.rad(15),2,2,12,1)
    local area
    if built then
        s.stage = "getNavMeshSurfaceArea"
        area = getNavMeshSurfaceArea(s.mesh)
    end
    Logging.info("[Freeform Pastures] Pickup mesh %s type=%s attempt=%d x=%.2f z=%.2f size=%.2fx%.2f radius=%.2f cell=%.2f built=%s area=%s",
        scene.key,kind.name,attempt,s.x,s.z,inner+outer,2*length,radius,cell,tostring(built),tostring(area))
    if not built then return false,"contour build failed" end
    if type(area)~="number" or not (area>0) then return false,"no positive mesh surface" end
    return true
end

local function buildPen(s,scene,kind)
    local a = kind.navMeshAgentAttributes or {}
    local radius = a.radius or 0.6
    if not (radius>0 and radius<=1) then return false,"unsupported agent radius "..tostring(radius) end
    for attempt=1,2 do
        local usable,reason = buildSurface(s,scene,kind,a,radius,attempt)
        if usable then break end
        if attempt==2 or not s.mesh or s.mesh==0 then return false,reason end
        -- Retry once on a fresh, finer grid. Never bypass navigation blockers.
        s.stage = "release rejected mesh"
        delete(s.mesh)
        s.mesh = nil
    end
    s.stage = "createAnimalHusbandry"
    local info = scene.mission.missionDynamicInfo
    local collision = info and info.isMultiplayer and CollisionMask.ANIMAL_MULTIPLAYER
        or CollisionMask.ANIMAL_SINGLEPLAYER
    s.pen = createAnimalHusbandry(kind.name,s.mesh,kind.configFilename,10,
        CollisionMask.ANIMAL_POSITIONING,collision,AudioGroup.ENVIRONMENT)
    if not s.pen or s.pen==0 then return false,"husbandry creation failed" end
    s.stage = nil
    Logging.info("[Freeform Pastures] Pickup husbandry created for %s",scene.key)
    return true
end

-- A found animal only has to wait beside its finder. Use the configured
-- skinned model and a looping idle. No walking AI or collision controller.
-- Retain only unbound RLRM functions, never a reference to a live animal.
local methods = {"load","delete","setMonitor","setNoseRing","setBumId","setMarker",
    "setEarTagColours","setLeftEarTag","setRightEarTag"}

function V.remember(mission,source)
    if mission.freeformPickupMethods then return true end
    if type(source)~="table" then return false end
    local api = {}
    for _,name in ipairs(methods) do
        if type(source[name])~="function" then return false end
        api[name] = source[name]
    end
    mission.freeformPickupMethods = api
    return true
end

local function findMethods(mission)
    local env = _G.FS25_RealisticLivestockRM
    if V.remember(mission,env and env.VisualAnimal) then return mission.freeformPickupMethods end
    local function scan(animals)
        for _,animal in pairs(animals or {}) do
            if type(animal)=="table" and V.remember(mission,animal.visualAnimal) then return true end
        end
    end
    local manager = mission.DerwenFieldPastures
    for _,session in pairs(manager and manager.sessions or {}) do
        if scan(session.storedClusters) then return mission.freeformPickupMethods end
        for _,group in pairs(session.nativeVisualHusbandries or {}) do
            if scan(group.clusters) then return mission.freeformPickupMethods end
        end
    end
    for _,p in pairs(mission.placeableSystem.placeables or {}) do
        local system = p.spec_husbandryAnimals and p.spec_husbandryAnimals.clusterSystem
        if system and scan(system.animals) then return mission.freeformPickupMethods end
    end
end

local function decorate(s,api)
    -- VisualAnimal.new requires engine herd IDs. Supply the display root
    -- directly to the same load/colour/delete methods on an isolated receiver.
    local v = setmetatable({animal=s.animal,nodes={root=s.display},
        texts={earTagLeft={},earTagRight={}},leftTextColour={0,0,0},rightTextColour={0,0,0}},
        {__index=api})
    s.animal.visualAnimal = v
    v:load()
    local c = s.colours
    if c then v:setEarTagColours(c.earTagLeft,c.earTagLeft_text,c.earTagRight,c.earTagRight_text) end
    return v.nodes.earTagLeft~=nil or v.nodes.earTagRight~=nil
end

local function releaseDisplay(s)
    local v = s.animal.visualAnimal
    if v then
        s.animal.visualAnimal = nil
        pcall(v.delete,v)
    end
    if s.config then s.config:delete() s.config=nil end
    if s.animation and s.animation~=0 then delete(s.animation) s.animation=nil end
    if s.display and s.display~=0 then delete(s.display) s.display=nil end
end

local function skeleton(root,path)
    local node = root
    for index in path:gmatch("%d+") do
        if tonumber(index)>=getNumOfChildren(node) then return end
        node = getChildAt(node,tonumber(index))
    end
    return node
end

-- Clip labels can be opaque. Consult the animal's state mapping when
-- no stationary clip can be identified in the character set by name.
local function configuredIdle(s,set,locomotion,dir)
    if not locomotion then return end
    local filename = Utils.getFilename(locomotion,dir)
    s.config = XMLFile.load("pickupLocomotion",filename)
    if not s.config then return end
    local states = s.config:getString("locomotion.animation#filename")
    s.config:delete()
    s.config = nil
    if not states then return end
    local stateFile = Utils.getFilename(states,Utils.getDirectory(filename))
    s.config = XMLFile.load("pickupStates",stateFile)
    if not s.config then return end
    local index
    for _,key in s.config:iterator("animation.states.state") do
        if string.lower(s.config:getString(key.."#id") or "")=="idle" then
            for _,row in s.config:iterator(key..".animation") do
                local name = s.config:getString(row.."#clip")
                local id = name and getAnimClipIndex(set,name)
                if id and id>=0 then index=id break end
            end
        end
        if index then break end
    end
    s.config:delete()
    s.config = nil
    return index
end

local function bindIdle(s,path,locomotion,dir)
    local source,target = skeleton(s.animation,path),skeleton(s.display,path)
    if not source or not target then return end
    local set
    if getNumOfChildren(source)>0 and getNumOfChildren(target)>0 then
        local skin = getChildAt(target,0)
        if cloneAnimCharacterSet(getChildAt(source,0),skin) then set=getAnimCharacterSet(skin) end
    end
    if not set or set==0 then
        if not cloneAnimCharacterSet(source,target) then return end
        set = getAnimCharacterSet(target)
    end
    if not set or set==0 then return end

    local best,clip
    for i=0,getAnimNumOfClips(set)-1 do
        local name = string.lower(getAnimClipName(set,i) or "")
        if (name:find("idle") or name=="stand" or name=="standing") and not
            (name:find("walk") or name:find("run") or name:find("turn") or name:find("sleep")
            or name:find("lie") or name:find("lying") or name:find("start") or name:find("end")
            or name:find("standup") or name:find("stand_up") or name:find("transition")
            or name:find("toidle") or name:find("idleto") or name:find("_to_")) then
            if not best or #name<#best then best,clip=name,i end
        end
    end
    if not clip then clip=configuredIdle(s,set,locomotion,dir) end
    if not clip then return end
    clearAnimTrackClip(set,0)
    assignAnimTrackClip(set,0,clip)
    setAnimTrackLoopState(set,0,true)
    setAnimTrackSpeedScale(set,0,1)
    enableAnimTrack(set,0)
    setAnimTrackTime(set,0,0,true)
    return getAnimClipName(set,clip)
end

local function startDisplay(s,scene,kind,visual)
    local file = kind.configFilename
    s.config = XMLFile.load("freeformPickup",file)
    if not s.config then return false,"animal config unavailable" end
    local entry = string.format("animalHusbandry.animals.animal(%d)",s.model)
    local key = entry..".assets"
    local locomotion = s.config:getString(entry..".locomotion#filename")
    local animation = s.config:getString(key.."#animation")
    local path = s.config:getString(key.."#skeletonIndex")
    local model = s.config:getString(key.."#filename")
    s.config:delete()
    s.config = nil
    if not animation or not path or not model then return false,"missing animation metadata" end
    local dir = Utils.getDirectory(file)
    local filename = visual.filename
    if not filename or not fileExists(filename) then filename=Utils.getFilename(model,dir) end
    if not filename or filename==visual.filenamePosed then return false,"no skinned model" end
    s.display = loadI3DFile(filename,false,false,false)
    if not s.display or s.display==0 then return false,"model load failed" end
    s.animation = loadI3DFile(Utils.getFilename(animation,dir),false,false,false)
    if not s.animation or s.animation==0 then return false,"animation load failed" end
    local clip = bindIdle(s,path,locomotion,dir)
    if not clip then return false,"no stationary clip or matching skeleton" end
    delete(s.animation)
    s.animation = nil
    local root,t = s.display,s.tile
    local x,z = scene.x+0.65*math.cos(scene.yaw),scene.z-0.65*math.sin(scene.yaw)
    link(getRootNode(),root)
    setWorldTranslation(root,x,getTerrainHeightAtWorldPos(g_terrainNode,x,0,z),z)
    setWorldRotation(root,0,scene.yaw,0)
    if t then
        local u,v = math.max(1,t.numTilesU or 1),math.max(1,t.numTilesV or 1)
        I3DUtil.setShaderParameterRec(root,"atlasInvSizeAndOffsetUV",1/u,1/v,
            (t.tileUIndex or 0)/u,(t.tileVIndex or 0)/v)
    end
    I3DUtil.setShaderParameterRec(root,"dirt",0.1,nil,nil,nil)
    setVisibility(root,true)
    s.clip = clip
    s.checkIn = 0
    Logging.info("[Freeform Pastures] Animated pickup ready for %s model=%s clip=%s variation=%s",
        scene.key,model,clip,tostring(s.animal.variation))
    return true
end

local function updateDisplay(s,scene,dt)
    s.checkIn = s.checkIn-dt
    if s.checkIn>0 then return true end
    s.checkIn = 1000
    if not entityExists(s.display) then
        s.display=nil
        return false,"display disappeared"
    end
    if not s.decorated then
        local api = findMethods(scene.mission)
        if api then
            local tags = decorate(s,api)
            s.decorated = true
            Logging.info("[Freeform Pastures] RLRM pickup details ready for %s earTags=%s",scene.key,tostring(tags))
        else
            if not s.waiting then
                Logging.info("[Freeform Pastures] Animated pickup %s awaiting RLRM attachment methods",scene.key)
                s.waiting=true
            end
            s.checkIn = 5000
        end
    end
    return true
end

function V.start(scene,record)
    local look = V.describe(record)
    if not look then return false end
    local create = renderer(scene.mission,record)
    local system = scene.mission.animalSystem
    local sub = system:getSubTypeByIndex(record.subTypeIndex)
    local kind = sub and system:getTypeByIndex(sub.typeIndex)
    if not kind or not kind.configFilename then return false,"animal type unavailable" end
    local a = displayAnimal(record,look,sub)
    local visual = system:getVisualByAge(a.subTypeIndex,a.age,a)
    if not visual or not visual.visualAnimalIndex or visual.visualAnimalIndex<1 then
        return false,"animal model unavailable"
    end
    local colours = kind.colours
    if not colours or not (colours.earTagLeft and colours.earTagRight
        and colours.earTagLeft_text and colours.earTagRight_text) then colours=system.baseColours end
    local textures = visual.visualAnimal and visual.visualAnimal.variations
    local s = {animal=a,create=create,model=visual.visualAnimalIndex-1,colours=colours,
        tile=textures and (textures[a.variation] or textures[1]), elapsed=0}
    scene.native = s
    if visual.visualAnimal and visual.visualAnimal.filename then
        local ok,ready,reason = pcall(startDisplay,s,scene,kind,visual.visualAnimal)
        if ok and ready then return true end
        releaseDisplay(s)
        Logging.info("[Freeform Pastures] Animated pickup unavailable for %s (%s)",scene.key,tostring(reason or ready))
    end
    if not create then return false,"RLRM renderer unavailable" end
    return buildPen(s,scene,kind)
end

local function applyAppearance(s,root)
    local a = s.animal
    if s.tile then setAnimalTextureTile(s.pen,s.id,s.tile.tileUIndex,s.tile.tileVIndex) end
    -- RLRM writes visualAnimal onto its receiver. This receiver is never
    -- the animal in custody or an animal borrowed from another pen.
    s.create(a,s.pen,s.id)
    if not a.visualAnimal then return false end
    local c = s.colours
    if c then
        a.visualAnimal:setEarTagColours(c.earTagLeft,c.earTagLeft_text,c.earTagRight,c.earTagRight_text)
    end
    local u,v,x,y = getAnimalShaderParameter(s.pen,s.id,"atlasInvSizeAndOffsetUV")
    if u then I3DUtil.setShaderParameterRec(root,"atlasInvSizeAndOffsetUV",u,v,x,y) end
    I3DUtil.setShaderParameterRec(root,"dirt",0.1,nil,nil,nil)
    return true
end

function V.update(scene,dt)
    local s = scene.native
    if s.clip then return updateDisplay(s,scene,dt) end
    setAnimalDaytime(s.pen,scene.mission.environment.dayTime)
    if s.ready then
        s.checkIn = s.checkIn-dt
        if s.checkIn<=0 then
            s.checkIn = 1000
            if not entityExists(s.root) then return false,"animal root disappeared" end
            if getAnimalPosition then
                local x,_,z = getAnimalPosition(s.pen,s.id)
                if x and z and (x-s.x)^2+(z-s.z)^2>1.15^2 then
                    return false,"animal outside waiting area"
                end
            end
        end
        return true
    end

    s.elapsed = s.elapsed+dt
    if s.elapsed>10000 then return false,"animal model timed out" end
    if not isHusbandryReady(s.pen) then return true end
    if not s.id then
        if vector and vector.create then
            local pos = vector.create(s.x,getTerrainHeightAtWorldPos(g_terrainNode,s.x,0,s.z),s.z)
            s.id = addHusbandryAnimal(s.pen,s.model,pos,vector.create(0,scene.yaw,0))
        else
            s.id = addHusbandryAnimal(s.pen,s.model)
        end
        if not s.id or s.id<=0 then return false,"animal placement failed" end
    end
    local root = getAnimalRootNode(s.pen,s.id)
    if not root or root==0 then return true end
    if not applyAppearance(s,root) then return false,"no RLRM visual" end
    s.root,s.ready,s.checkIn = root,true,1000
    Logging.info("[Freeform Pastures] Native RLRM pickup visual ready for %s",scene.key)
    return true
end

function V.remove(scene)
    local s = scene.native
    if not s then return end
    scene.native = nil
    releaseDisplay(s)
    if s.pen and s.pen~=0 then
        if s.id and s.id>0 then pcall(removeHusbandryAnimal,s.pen,s.id) end
        pcall(delete,s.pen)
    end
    if s.mesh and s.mesh~=0 then pcall(delete,s.mesh) end
end
