-- Physical entrance selection runs on the server. Clients only own disposable
-- presentation objects, never a second copy of the animal or its inventory.
FreeformRecoveryScene = {}
local Scene = FreeformRecoveryScene
local scenes = {}

local function distanceSq(x, z, tx, tz)
    return (tx - x)^2 + (tz - z)^2
end

local function height(x, z)
    return getTerrainHeightAtWorldPos(g_terrainNode, x, 0, z)
end

local function footprint(x, z, dx, dz, halfWidth, halfLength, figures, checking, allowed, roadLink)
    local low, high = math.huge, -math.huge
    local mission = g_currentMission
    local steps = math.ceil(halfLength)
    for i = -steps, steps do
        for j = -1, 1 do
            local u, v = i * halfLength / steps, j * halfWidth
            local px, pz = x + dx * u - dz * v, z + dz * u + dx * v
            if (allowed and not allowed(px,pz)) or not mission.placeableSystem:getIsInsideBoundary(px, pz) then return false end
            local y = height(px, pz)
            low, high = math.min(low, y), math.max(high, y)
            if high - low > (figures and 0.45 or 1.8) then return false end
            if (mission.environmentAreaSystem:getWaterYAtWorldPosition(px, y, pz) or -math.huge) >= y then
                return false
            end
        end
    end
    local mask = CollisionFlag.STATIC_OBJECT + CollisionFlag.BUILDING + CollisionFlag.TREE + (roadLink and 0 or CollisionFlag.ROAD)
    if not checking then
        mask = mask + CollisionFlag.VEHICLE + CollisionFlag.DYNAMIC_OBJECT + CollisionFlag.PLAYER
            + CollisionFlag.TRAFFIC_VEHICLE + CollisionFlag.ANIMAL
    end
    -- Keep waiting figures clear of adjacent loading and unloading triggers.
    if figures and not checking then mask = mask + CollisionFlag.FILLABLE + CollisionFlag.TRIGGER end
    local test = {free = true}
    function test:probe(node)
        if node ~= 0 and node ~= g_terrainNode and ((figures and not checking) or not getHasTrigger(node)) then
            self.free = false
            return false
        end
        return true
    end
    local top = high + (figures and 2.5 or 4.0)
    overlapBox(x, (top + low) / 2, z, 0, MathUtil.getYRotationFromDirection(dx, dz), 0,
        halfWidth, (top - low) / 2 + 0.05, halfLength, "probe", test, mask, true, true, true, true)
    return test.free
end

local function gateGeometry(segment)
    -- A Welsh step stile also uses FenceGate. Never use an unanimated opening.
    if type(segment) ~= "table" or segment.notYetFinalized or not (segment.metadata and segment.metadata.gate)
        or type(segment.animatedObjects) ~= "table" or not segment.animatedObjects[1]
        or not segment.getId or segment:getId() == "STEP_STILE"
        or not segment.getStartPos or not segment.getEndPos then return end
    local ax, _, az = segment:getStartPos()
    local bx, _, bz = segment:getEndPos()
    if segment.getActualEndPos then
        local ex, _, ez = segment:getActualEndPos()
        if ex and ez then bx, bz = ex, ez end
    end
    if not (ax and bx and az and bz) then return end
    local length = math.sqrt(distanceSq(ax, az, bx, bz))
    if length < 4.5 or length > 9 then return end
    return {segment = segment, x = (ax + bx) / 2, z = (az + bz) / 2, dx = (bx - ax) / length,
        dz = (bz - az) / length, offset = length / 2 + 2.3}
end

-- Many pending recoveries can be processed together after sleep. Enumerate
-- fences just once per update, never persist scenegraph objects in the save.
local gateCache
local function currentGates()
    if g_updateLoopIndex and gateCache and gateCache.frame == g_updateLoopIndex
        and gateCache.mission == g_currentMission then return gateCache.gates end
    local gates, seen = {}, {}
    for _, placeable in pairs(g_currentMission.placeableSystem.placeables) do
        if not placeable.isDeleted and not placeable.markedForDeletion and not placeable.spec_husbandryFence
            and type(placeable.getFence) == "function" then
            local ok, fence = pcall(placeable.getFence, placeable)
            if ok and type(fence) == "table" and not seen[fence] and type(fence.getSegments) == "function" then
                seen[fence] = true
                for _, segment in pairs(fence:getSegments() or {}) do
                    local gate = gateGeometry(segment)
                    if gate then gates[#gates + 1] = gate end
                end
            end
        end
    end
    gateCache = {mission = g_currentMission, frame = g_updateLoopIndex, gates = gates}
    return gates
end

local function occupied(record, cases, x, z)
    for _, other in pairs(cases or {}) do
        if other.key ~= record.key and other.x and other.z and distanceSq(x, z, other.x, other.z) < 25 then
            return true
        end
    end
    return false
end

-- Public access does not establish title or tenancy.
local function rentedParcels()
    local env = _G.FS25_DM_RealisticFarmFinance
    local api = _G.RFF_TenancyAPI or (env and env.RFF_TenancyAPI)
    local rented = {}
    if api and api.getTenantedFarmlandIds then
        if not g_farmManager then return nil end
        for _,farm in ipairs(g_farmManager:getFarms()) do
            for _,id in ipairs(api.getTenantedFarmlandIds(farm.farmId)) do rented[id]=true end
        end
    end
    return rented
end

local function vacant(id,rented)
    return id and id>0 and id~=FarmlandManager.NOT_BUYABLE_FARM_ID and not rented[id]
        and g_farmlandManager:getIsValidFarmlandId(id)
        and g_farmlandManager:getFarmlandOwner(id)==FarmlandManager.NO_OWNER_FARM_ID
end

-- recoverySite retains the bounds even after the last animal leaves.
local function nearHome(record,x,z)
    local a,b,c,d = (record.site or ""):match("^%d+/([^/]+)/([^/]+)/([^/]+)/([^/]+)$")
    if a and x>=tonumber(a)-12 and x<=tonumber(c)+12
        and z>=tonumber(b)-12 and z<=tonumber(d)+12 then return true end
    return distanceSq(x,z,record.originX,record.originZ)<144
end

local function safeSide(gate)
    local segment = gate.segment
    local object = segment.animatedObjects[1]
    if segment:getId()=="FIELD_GATE" and object.saveId=="welshFieldGate" and segment.getIsReversed then
        local hinge = segment:getIsReversed() and 1 or -1
        return hinge,hinge
    end
    -- Only support a single fixed hinge with a horizontal swing.
    local parts = object.animation and object.animation.parts
    if not parts or #parts~=1 or segment.animatedObjects[2] then return end
    local part = parts[1]
    if not part.node or not part.animCurve then return end
    local x,y,z,rx,ry,rz = part.animCurve:get(0)
    local ex,ey,ez,erx,ery,erz = part.animCurve:get(1)
    if x~=ex or y~=ey or z~=ez or rx~=erx or rz~=erz or not ry or not ery then return end
    local angle = ery-ry
    if math.abs(angle)<0.5 or math.abs(angle)>math.pi*0.6 then return end
    local hx,_,hz = getWorldTranslation(part.node)
    local along = (hx-gate.x)*gate.dx + (hz-gate.z)*gate.dz
    if math.abs(math.abs(along)-(gate.offset-2.3))>1 then return end
    local hinge = along>0 and 1 or -1
    return angle>0 and -hinge or hinge,hinge
end

-- Field teleport markers can be in the crop. Sample mapped roads once
-- per mission and look for a clear connection to an actual polygon edge.
local roadCache
local function nearestRoad(grid,x,z)
    local best,result = 25^2,nil
    local ix,iz = math.floor(x/25),math.floor(z/25)
    for i=ix-1,ix+1 do
        for j=iz-1,iz+1 do
            local bucket = grid[i] and grid[i][j]
            if bucket then
                for _,p in ipairs(bucket) do
                    local d = distanceSq(x,z,p.x,p.z)
                    if d<best then best,result=d,p end
                end
            end
        end
    end
    return math.sqrt(best),result
end

local function indexField(grid,entries,field)
    local points,id = field:getPolygonPoints(),field:getId()
    if not id or #points<3 then return end
    local ax,_,az = getWorldTranslation(points[#points])
    local area,edges = 0,{}
    for _,node in ipairs(points) do
        local bx,_,bz = getWorldTranslation(node)
        area = area + ax*bz - az*bx
        edges[#edges+1] = {x=ax,z=az,dx=bx-ax,dz=bz-az}
        ax,az = bx,bz
    end
    for _,e in ipairs(edges) do
        local len = math.sqrt(e.dx^2+e.dz^2)
        local count = math.floor(len/14)
        for k=1,count do
            local t = (k-0.5)/count
            local x,z = e.x+e.dx*t,e.z+e.dz*t
            local d,p = nearestRoad(grid,x,z)
            local sign = area>0 and 1 or -1
            local nx,nz = sign*e.dz/len,-sign*e.dx/len
            if p and d>=15 and ((p.x-x)*nx+(p.z-z)*nz)>0.97*d then
                entries[#entries+1] = {x=x,z=z,dx=e.dx/len,dz=e.dz/len,
                    nx=nx,nz=nz,field=id,road=p,distance=d,offset=4.2}
            end
        end
    end
end

local function roadIndex()
    if roadCache and roadCache.mission==g_currentMission then return roadCache end
    local ai = g_currentMission.aiSystem
    if not ai or not ai.getRoadSplines or not g_fieldManager then return end
    local grid,entries = {},{}
    for spline in pairs(ai:getRoadSplines()) do
        local count = math.max(1,math.ceil(getSplineLength(spline)/3))
        for n=0,count do
            local x,y,z = getSplinePosition(spline,n/count)
            local i,j = math.floor(x/25),math.floor(z/25)
            grid[i] = grid[i] or {}
            grid[i][j] = grid[i][j] or {}
            table.insert(grid[i][j],{x=x,y=y,z=z})
        end
    end
    if not next(grid) then return end
    for _,field in ipairs(g_fieldManager:getFields()) do indexField(grid,entries,field) end
    roadCache = {mission=g_currentMission,grid=grid,entries=entries}
    return roadCache
end

-- Use a public, vehicle-oriented bay. Reserve the entire trigger and
-- position the two figures beyond its bounding sphere, off the travel line.
local function publicBays()
    local result = {}
    local function add(placeable,trigger,node)
        if not node or not trigger.aiNode or not entityExists(node) or not entityExists(trigger.aiNode)
            or not getHasClassId(node,ClassIds.SHAPE) then return end
        local sx,sy,sz,radius = getShapeBoundingSphere(node)
        if not radius or radius<=0 or radius>10 then return end
        local x,_,z = localToWorld(node,sx,sy,sz)
        local nx,_,nz = localDirectionToWorld(trigger.aiNode,0,0,1)
        local length = math.sqrt(nx*nx+nz*nz)
        if length<0.9 then return end
        nx,nz=nx/length,nz/length
        result[#result+1]={x=x,z=z,nx=nx,nz=nz,dx=nz,dz=-nx,offset=math.max(radius+3,6),
            bay=radius, label=placeable:getName() or "the marked loading bay"}
    end
    for _,p in pairs(g_currentMission.placeableSystem.placeables) do
        if not p.isDeleted and not p.markedForDeletion and (p.spec_productionPoint or p.spec_sellingStation)
            and p:getOwnerFarmId()==AccessHandler.EVERYONE then
            local production = p.spec_productionPoint and p.spec_productionPoint.productionPoint
            local unload = (production and production.unloadingStation)
                or (p.spec_sellingStation and p.spec_sellingStation.sellingStation)
            local load = production and production.loadingStation
            for _,t in ipairs(unload and unload.unloadTriggers or {}) do add(p,t,t.exactFillRootNode) end
            for _,t in ipairs(load and load.loadTriggers or {}) do add(p,t,t.triggerNode) end
        end
    end
    return result
end

local function bayEmpty(gate)
    local test = {free=true}
    function test:probe(node)
        if node~=0 and not getHasTrigger(node) then self.free=false return false end
        return true
    end
    overlapBox(gate.x,height(gate.x,gate.z)+2,gate.z,0,MathUtil.getYRotationFromDirection(gate.nx,gate.nz),0,
        gate.bay+2,4,gate.bay+5,"probe",test,CollisionFlag.VEHICLE+CollisionFlag.TRAFFIC_VEHICLE
        +CollisionFlag.DYNAMIC_OBJECT,true,true,true,true)
    return test.free
end

local function tryEntrance(gate,record,cases,checking,rented,roads)
    if nearHome(record,gate.x,gate.z) then return end
    local nx,nz,hinge = gate.nx,gate.nz,nil
    if gate.segment then
        local side
        side,hinge = safeSide(gate)
        if not side then return end
        nx,nz = -gate.dz*side,gate.dx*side
    end
    local id = 0
    if not gate.bay then
        local land = g_farmlandManager:getFarmlandAtWorldPosition(gate.x-nx*6,gate.z-nz*6)
        local field = land and land:getField()
        id = field and field:getId()
        if not vacant(id,rented) or (gate.field and id~=gate.field) then return end
    end
    if checking and record.field~=id then return end
    local function allowed(x,z)
        local parcel = g_farmlandManager:getFarmlandIdAtWorldPosition(x,z)
        return parcel==0 or parcel==FarmlandManager.NOT_BUYABLE_FARM_ID or vacant(parcel,rented)
    end
    if not allowed(gate.x,gate.z) then return end
    for sign=hinge or -1,hinge or 1,2 do
        local depth = gate.bay and 0 or 3.2
        local x = gate.x+gate.dx*sign*gate.offset+nx*depth
        local z = gate.z+gate.dz*sign*gate.offset+nz*depth
        local yaw = MathUtil.getYRotationFromDirection(-gate.dx*sign,-gate.dz*sign)
        if (not checking or (distanceSq(x,z,record.x,record.z)<0.04 and math.cos(yaw-record.yaw)>0.99))
            and not nearHome(record,x,z) and not occupied(record,cases,x,z)
            and allowed(x,z) and allowed(x+nx,z+nz) and allowed(x-nx,z-nz)
            and (not roads or nearestRoad(roads.grid,x,z)>=6) then
            if gate.bay and not checking and not bayEmpty(gate) then return end
            if gate.road then
                local p=gate.road
                if math.abs(p.y-height(p.x,p.z))>1.5 then return end
                local span=gate.distance-10
                if not footprint(gate.x+nx*(10+span/2),gate.z+nz*(10+span/2),
                    nx,nz,1.8,span/2,false,checking,allowed,true) then return end
            end
            -- Park alongside the bay, or outside the gate on its non-opening side.
            local lane = gate.bay and sign*(gate.offset-4.2) or 0
            local reach = gate.bay and 0 or (gate.segment and 6 or 5)
            local ax,az = gate.x+nx*reach+gate.dx*lane,gate.z+nz*reach+gate.dz*lane
            if allowed(ax,az) and allowed(ax+nx*5,az+nz*5) and allowed(ax-nx*5,az-nz*5)
                and (not roads or (nearestRoad(roads.grid,ax+nx*5,az+nz*5)>=4
                    and nearestRoad(roads.grid,ax-nx*5,az-nz*5)>=4))
                and footprint(ax,az,nx,nz,1.8,5,false,checking,allowed)
                and footprint(x,z,gate.dx,gate.dz,1.85,1.95,true,checking,allowed) then
                return {x=x,z=z,yaw=yaw,field=id,label=gate.label}
            end
        end
    end
end

local function sample(entries,record,cases,radius,rented,roads)
    local choices = {}
    for _,gate in ipairs(entries) do
        if distanceSq(record.originX,record.originZ,gate.x,gate.z)<=radius^2 then
            choices[#choices+1] = gate
        end
    end
    for i=#choices,1,-1 do
        local j = math.random(i)
        choices[i],choices[j] = choices[j],choices[i]
        local site = tryEntrance(choices[i],record,cases,false,rented,roads)
        if site then return site end
    end
end

function Scene.choose(record,cases,radius)
    if not g_server then return end
    local rented,roads = rentedParcels(),roadIndex()
    if not rented then return end
    radius = radius or 800
    return sample(currentGates(),record,cases,radius,rented,roads)
        or (roads and sample(roads.entries,record,cases,radius,rented,roads))
        or sample(publicBays(),record,cases,radius,rented,roads)
end

-- On reload a parked trailer beside the finder is fine, but a vehicle on
-- the waiting spot must move before either figure is presented again.
function Scene.canRespawn(record)
    return footprint(record.x,record.z,math.sin(record.yaw),math.cos(record.yaw),
        1.85,1.95,true,false)
end

function Scene.valid(record)
    if not g_server or not (record.x and record.z and record.yaw) then return false end
    local rented,roads = rentedParcels(),roadIndex()
    if not rented then return false end
    local groups = record.field==0 and {publicBays()} or {currentGates(),roads and roads.entries}
    for _,entries in ipairs(groups) do
        for _,gate in ipairs(entries) do
            if distanceSq(record.x,record.z,gate.x,gate.z)<225
                and tryEntrance(gate,record,nil,true,rented,roads) then return true end
        end
    end
    return false
end

local function nodeExists(node)
    return node ~= nil and node ~= 0 and entityExists(node)
end

local function live(scene)
    return scenes[scene.key] == scene and scene.mission == g_currentMission
end

local function place(node, scene, side, angle)
    local x = scene.x - math.cos(scene.yaw) * side
    local z = scene.z + math.sin(scene.yaw) * side
    link(getRootNode(), node)
    setWorldTranslation(node, x, height(x, z), z)
    setWorldRotation(node, 0, scene.yaw + angle, 0)
end

local function onAnimalLoaded(scene, node, _, visual)
    if not nodeExists(node) then return end
    if not live(scene) then delete(node) return end
    scene.animal = node
    place(node, scene, -0.65, 0)
    local textures = visual.variations
    local tile = textures and (textures[scene.variation] or textures[1])
    if tile then
        local u, v = math.max(1, tonumber(tile.numTilesU) or 1), math.max(1, tonumber(tile.numTilesV) or 1)
        I3DUtil.setShaderParameterRec(node, "atlasInvSizeAndOffsetUV", 1 / u, 1 / v,
            (tonumber(tile.tileUIndex) or 0) / u, (tonumber(tile.tileVIndex) or 0) / v)
        I3DUtil.setShaderParameterRec(node, "dirt", 0, nil, nil, nil)
    end
end

local function loadAnimal(scene, record)
    local visual = scene.mission.animalSystem:getVisualByAge(record.subTypeIndex, record.age == -1 and 0 or record.age)
    local mesh = visual and visual.visualAnimal
    if not mesh or not mesh.filenamePosed then return end
    scene.request = g_i3DManager:loadSharedI3DFileAsync(mesh.filenamePosed, false, false, onAnimalLoaded, scene, mesh)
end

local function startIdle(scene)
    if not scene.styled or scene.checkedIdle or not g_animCache then return end
    local source = g_animCache:getNode(AnimationCache.CHARACTER)
    if not nodeExists(source) then return end
    scene.checkedIdle = true
    local skeleton = scene.model.skeleton
    if not nodeExists(skeleton) or getNumOfChildren(skeleton) == 0 or getNumOfChildren(source) == 0 then return end
    cloneAnimCharacterSet(getChildAt(source, 0), skeleton)
    local charset = getAnimCharacterSet(getChildAt(skeleton, 0))
    if not charset or charset == 0 then return end
    local clip = getAnimClipIndex(charset, "idle1Source")
    if not clip or clip < 0 then return end
    clearAnimTrackClip(charset, 0)
    assignAnimTrackClip(charset, 0, clip)
    setAnimTrackLoopState(charset, 0, true)
    setAnimTrackSpeedScale(charset, 0, 1)
    enableAnimTrack(charset, 0)
    setAnimTrackTime(charset, 0, 0, true)
end

local function onStyled(scene, state)
    if live(scene) and state == HumanModelLoadingState.OK then scene.styled = true end
end

local function onModelLoaded(scene, state)
    if not live(scene) or state ~= HumanModelLoadingState.OK or not nodeExists(scene.model.rootNode) then return end
    place(scene.model.rootNode, scene, 0.95, 0.6)
    scene.model:loadFromStyleAsync(scene.style, onStyled, scene)
end

local function loadFinder(scene, record)
    local female = record.finder == "Carys Jones" or record.finder == "Megan Hughes"
    local gender, preferred = female and "female" or "male", female and "playerF" or "playerM"
    local filename
    for file, entry in pairs(PlayerSystem.PLAYER_STYLES_BY_FILENAME) do
        if entry.style then
            filename = filename or file
            if entry.gender == gender then filename = file end
            if entry.name == preferred then filename = file break end
        end
    end
    if not filename then return end
    scene.style = PlayerStyle.defaultStyle({xmlFilename = filename})
    local preset = scene.style:getPresetByName("livestockFarmer")
    if preset then preset:applyToStyle(scene.style) end
    if not scene.style:isValid() then return end
    scene.model = HumanModel.new()
    scene.model:load(filename, false, false, true, onModelLoaded, scene)
end

local function addMarker(scene)
    scene.marker = MissionHotspot.new()
    scene.marker:setWorldPosition(scene.x, scene.z)
    scene.mission:addMapHotspot(scene.marker)
end

local function remove(scene)
    scenes[scene.key] = nil
    FreeformRecoveryVisual.remove(scene)
    if scene.marker then
        scene.mission:removeMapHotspot(scene.marker)
        scene.marker:delete()
    end
    if scene.model then scene.model:delete() end
    if scene.style then scene.style:delete() end
    if scene.request then g_i3DManager:releaseSharedI3DFile(scene.request) end
    if nodeExists(scene.animal) then delete(scene.animal) end
end

function Scene.clear()
    gateCache,roadCache = nil,nil
    for _, scene in pairs(scenes) do remove(scene) end
end

local function present(fn, scene, record)
    local ok, err = pcall(fn, scene, record)
    if not ok then Logging.warning("Freeform Pastures: recovery scene %s: %s", scene.key, tostring(err)) end
end

-- Failed native graphics must never prevent the pickup marker, finder
-- or server transfer. Tear down partial allocations before posing a mesh.
local function renderAnimal(scene,record,dt)
    local ok,active,reason
    if scene.native then
        ok,active,reason = pcall(FreeformRecoveryVisual.update,scene,dt)
    else
        ok,active,reason = pcall(FreeformRecoveryVisual.start,scene,record)
    end
    if ok and active then return end
    if not ok and scene.native and scene.native.stage then
        reason = scene.native.stage.." failed: "..tostring(active)
    end
    FreeformRecoveryVisual.remove(scene)
    if not ok or reason then
        Logging.info("[Freeform Pastures] Posed pickup fallback for %s (%s)",scene.key,tostring(reason or active))
    end
    present(loadAnimal,scene,record)
end

function Scene.update(records, dt)
    local mission = g_currentMission
    if not (mission and mission:getIsClient()) or g_dedicatedServer ~= nil then Scene.clear() return end
    local farmId = mission:getFarmId()
    for key, scene in pairs(scenes) do
        local record = records[key]
        if not record or scene.mission ~= mission or record.farmId ~= farmId or scene.farmId ~= farmId
            or record.x ~= scene.x or record.z ~= scene.z or record.yaw ~= scene.yaw then remove(scene) end
    end
    for key, record in pairs(records) do
        if record.farmId == farmId and record.x and record.z and record.yaw then
            local scene = scenes[key]
            if not scene then
                scene = {key = key, mission = mission, farmId = farmId, x = record.x, z = record.z,
                    yaw = record.yaw, variation = record.variation}
                scenes[key] = scene
                present(addMarker, scene)
                renderAnimal(scene,record,dt)
                present(loadFinder, scene, record)
            elseif scene.native then
                renderAnimal(scene,record,dt)
            end
            if scene.styled and not scene.checkedIdle then present(startIdle, scene) end
        end
    end
end
