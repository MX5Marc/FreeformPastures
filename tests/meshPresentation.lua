-- Run by meshRegression.py. Geometry checks are independent of simulated build outcomes.
local function noop() end
local msgs, text, vis, shaders, deleted = {},{},{},{},{}
local added, removed, poses, tags, detached, markers = 0,0,0,0,0,0
local farm=1
function Logging.info(fmt,...) msgs[#msgs+1]=string.format(fmt,...) end
function Logging.warning(fmt,...) error(string.format(fmt,...)) end
local Scene, R=FreeformRecoveryScene,FreeformRecovery
local held={uniqueId="003142",farmId="007",name="Bryn",breed="TEST",gender="male",monitor={active=true},
    birthday={day=4,month=7,year=2,country=9},fleeceState=73,isIndividual=true,
    createVisual=Animal.createVisual,deleteVisual=Animal.deleteVisual,getMarked=Animal.getMarked,
    marks={PLAYER={active=true}},visualAnimal="reserved",clusterSystem="unchanged"}
local record={key="FP-1",finder="Dafydd",state="FOUND",farmId=1,age=26,variation=2,name="Bryn",
    x=12,z=18,yaw=0,subTypeIndex=4,individual=1,held=held,animalXML="private",tier="private"}
if mode=="newborn" or mode=="newbornPosed" then record.age=-1 end
if mode=="cow" then record.subTypeIndex=8 end
local lookupAge=record.age==-1 and 0 or record.age
local function put(s,v) s[#s+1]=v end
local function take(s) assert(#s>0) return table.remove(s,1) end
streamWriteInt32,streamWriteString,streamWriteBool=put,put,put
streamReadInt32,streamReadString,streamReadBool=take,take,take
local function copyRows()
    local s={}
    FreeformRecoveryEvent.new(1):writeStream(s)
    for _,x in ipairs(s) do assert(x~="private" and x~="009999") end
    FreeformRecoveryEvent.emptyNew():readStream(s,{getIsServer=function() return true end})
    assert(#s==0 and R.records.other==nil and R.records.wait.look==nil)
    return R.records[record.key]
end
R.records={[record.key]=record,other={farmId=2,key="other",state="FOUND"},
    wait={farmId=1,key="wait",state="SEARCH",individual=1,held={farmId="88",uniqueId="009999",birthday=held.birthday}}}
local remote=copyRows()
assert(remote.look.tag=="003142" and remote.look.herd=="007" and remote.look.monitor=="1" and remote.look.marked=="1")
assert(remote.look.gender=="male" and remote.look.breed=="TEST" and remote.look.fleece=="73")
assert(remote.name=="Bryn" and remote.held==nil and not remote.tier and not remote.animalXML)

local kind={name="SHEEP",configFilename="sheep.xml",navMeshAgentAttributes={radius=0.75,height=1.4,maxSlope=math.rad(25),maxClimbMeters=1.3}}
if mode=="tooBig" then kind.navMeshAgentAttributes.radius=1.2 end
if mode=="onSlope" then record.yaw=2.53 end
local system={baseColours={earTagLeft={1,0,0},earTagLeft_text={0,0,1},earTagRight={0,1,0},earTagRight_text={0,0,1}}}
function system:getSubTypeByIndex(id) if mode=="cow" then assert(id==8) return {typeIndex=1,name="COW_TEST"} end assert(id==4) return {typeIndex=2,name="SHEEP_TEST"} end
function system:getTypeByIndex(id) assert(id==(mode=="cow" and 1 or 2)) return kind end
function system:getVisualByAge(i,age,a)
    assert(i==record.subTypeIndex and age==lookupAge)
    if a then
        assert(a~=held and a:getName()=="Bryn" and a:getSubTypeIndex()==record.subTypeIndex and a:getAge()==lookupAge)
        assert(a:getFleeceState()==73 and a.gender=="male" and a:getBirthday().country==9)
    end
    return {visualAnimalIndex=mode=="cow" and 9 or 5,visualAnimal={filenamePosed="posed",variations={{tileUIndex=1,tileVIndex=1},{tileUIndex=2,tileVIndex=3}}}}
end
g_currentMission={animalSystem=system,getFarmId=function() return farm end,getIsClient=function() return true end,
    missionDynamicInfo={isMultiplayer=mode~="live" and mode~="retryArea"},environment={dayTime=4500},placeableSystem={placeables={}},
    addMapHotspot=function() markers=markers+1 end,removeMapHotspot=function() markers=markers-1 end}
PlayerSystem={PLAYER_STYLES_BY_FILENAME={}}
MissionHotspot={new=function() return {setWorldPosition=noop,delete=noop} end}
g_terrainNode=99
CollisionFlag={TREE=1,ANIMAL_NAV_MESH_BLOCKING=2}
CollisionMask={ANIMAL_MULTIPLAYER=8,ANIMAL_SINGLEPLAYER=4,ANIMAL_POSITIONING=16}
AudioGroup={ENVIRONMENT=9}
function getRootNode() return 1 end
local tries,areas,previousCell,penCalls=0,0,nil,0
local function meshId() return 10*tries end
function getTerrainHeightAtWorldPos(_,x,_,z) return mode=="onSlope" and (15+0.05*x-0.02*z) or 15 end
function createNavMesh()
    tries=tries+1
    if mode=="noMesh" then return 0 end
    assert(tries==1 or (tries==2 and deleted[10]))
    return meshId()
end
function link(p,n) assert(p==1 and n==meshId()) end
function buildNavMeshFromContour(mesh,contour,terrain,mask,cw,ch,height,radius,climb,slope)
    local a=kind.navMeshAgentAttributes
    assert(mesh==meshId() and terrain==99 and mask==3 and radius==a.radius and #contour==12)
    assert(height==a.height and climb==a.maxClimbMeters and slope==a.maxSlope)
    assert(cw>0 and ch>0 and (not previousCell or previousCell>cw))
    previousCell=cw
    local signed=0
    for i=1,12,3 do
        local j=(i+2)%12+1
        signed=signed+contour[i]*contour[j+2]-contour[i+2]*contour[j]
        local x,z=contour[i]-12,contour[i+2]-18
        local c,s=math.cos(record.yaw),math.sin(record.yaw)
        assert(math.abs(x*c-z*s)<=1.85 and math.abs(x*s+z*c)<=1.95)
        assert(contour[i+1]==getTerrainHeightAtWorldPos(99,contour[i],0,contour[i+2]))
    end
    -- Same sign as the working save's paddock. Check increased area against the old sheep footprint.
    assert(signed<0 and -signed/2>2.22*2.60)
    if mode=="thrownBuild" then error("build exception") end
    if mode=="rejectBoth" or (mode=="retryBuild" and tries==1) then return false end
    return true
end
function getNavMeshSurfaceArea(mesh)
    areas=areas+1
    assert(mesh==meshId())
    if mode=="thrownArea" then error("area exception") end
    if mode=="zero" or (mode=="retryArea" and tries==1) then return 0 end
    return 1
end
function createAnimalHusbandry(name,mesh,xml,ray,position,mask,group)
    penCalls=penCalls+1
    local collision=g_currentMission.missionDynamicInfo.isMultiplayer and 8 or 4
    assert(name==kind.name and mesh==meshId() and xml==kind.configFilename and ray==10 and position==16 and mask==collision and group==9)
    if mode=="noPen" then return 0 end
    if mode=="thrownPen" then error("pen exception") end
    return 11
end
function setAnimalDaytime(h,t) assert(h==11 and t==4500) end
function isHusbandryReady(h) return mode~="timeout" end
vector={create=function(x,y,z) return {x,y,z} end}
function addHusbandryAnimal(h,i,pos,rot)
    assert(h==11 and i==(mode=="cow" and 8 or 4) and pos[2]==getTerrainHeightAtWorldPos(99,pos[1],0,pos[3]) and rot[2]==record.yaw)
    assert(math.abs(pos[1]-12-0.65*math.cos(record.yaw))<0.001 and math.abs(pos[3]-18+0.65*math.sin(record.yaw))<0.001)
    if mode=="refuse" then return 0 end
    added=added+1
    return 2
end
function getAnimalRootNode(h,id) assert(h==11 and id==2) return mode=="missing" and 0 or 12 end
function getAnimalPosition() return mode=="drift" and 16 or 12+0.65*math.cos(record.yaw),15,18-0.65*math.sin(record.yaw) end
function setAnimalTextureTile(h,id,u,v) assert(h==11 and id==2 and u==2 and v==3) end
function getAnimalShaderParameter() return 0.25,0.25,0.5,0.75 end
I3DUtil={setShaderParameterRec=function(n,k,v) assert(n==12) shaders[k]=v end}
function setShaderParameter(n,k,v) shaders[n]=v end
function entityExists(n) return n and not deleted[n] end
function setVisibility(n,b) vis[n]=b end
function getChild(n,side) return n..side end
function removeHusbandryAnimal(h,id)
    assert(h==11 and id==2 and tags==0 and not deleted[h])
    removed=removed+1
end
function delete(n) assert(not deleted[n] and n~=12) deleted[n]=true end
g_i3DManager={loadSharedI3DFileAsync=function(_,file) assert(file=="posed") poses=poses+1 return 50 end,releaseSharedI3DFile=noop}
RenderText={}
RLConstants={START_YEAR={PARTIAL=20},AREA_CODES={[9]={code="GB"}}}
AnimalSystem={BREED_TO_MARKER_COLOUR={TEST={0.44,0.22,0.1}}}
RLVisualAddons={getModelSpec=function() return {},"sheep" end,
    attach=function(root,_,_,herd,tag)
        assert(root==12 and herd=="007" and tag=="003142")
        return {earTagLeft=30,earTagRight=31,monitor=32,marker=33,noseRing=34}
    end,detach=function() detached=detached+1 end}
RealisticLivestock=setmetatable({FONTS={},create3DLinkedText=function(_,_,_,_,_,_,_,_,value)
    tags=tags+1 text[value]=true return tags
end,delete3DLinkedText=function() tags=tags-1 end,
change3DLinkedTextColour=function() if mode=="error" then error("colour unavailable") end end},
    {__index=function() return noop end})
if mode=="cow" then
    kind.name="COW"
    kind.configFilename="cow.xml"
    kind.navMeshAgentAttributes={radius=0.9,height=1.6,maxClimbMeters=1,maxSlope=math.rad(20)}
end
if mode=="remote" then
    record=remote
    g_currentMission.placeableSystem.placeables={{spec_husbandryAnimals={clusterSystem={animals={held}}}}}
elseif mode=="pool" then record=remote system.animals={{held}}
elseif mode=="noProvider" then record=remote
elseif mode=="vanilla" or mode=="newbornPosed" then record.individual=0
elseif mode=="off" then held.marks.PLAYER.active=false held.monitor.active=false end
local cases={[record.key]=record}
Scene.update(cases,16)
Scene.update(cases,16)
Scene.update(cases,16)
Scene.update(cases,1100)
Scene.update(cases,10001)
local messages=table.concat(msgs,"\n")
local expected={retryBuild="built=false",retryArea="area=0",zero="no positive mesh surface",rejectBoth="contour build failed",
    noMesh="mesh allocation failed",noPen="husbandry creation failed",tooBig="unsupported agent radius",
    thrownBuild="buildNavMeshFromContour failed",thrownArea="getNavMeshSurfaceArea failed",thrownPen="createAnimalHusbandry failed"}
if expected[mode] then assert(messages:find(expected[mode],1,true),messages) end
if mode=="retryBuild" or mode=="retryArea" or mode=="zero" or mode=="rejectBoth" then
    assert(tries==2 and deleted[10] and messages:find("attempt=2",1,true),messages)
    assert(areas==(mode=="rejectBoth" and 0 or mode=="retryBuild" and 1 or 2))
else assert(tries<=1) end
if mode=="live" or mode=="newborn" or mode=="remote" or mode=="cow" or mode=="pool" or mode=="off" or mode=="retryArea" or mode=="retryBuild" or mode=="onSlope" then
    assert(penCalls==1 and messages:find("Native RLRM pickup visual ready",1,true),messages)
    assert(added==1 and removed==0 and poses==0 and tags==10,table.concat(msgs))
    assert(text["003142"] and text["007"] and text["GB"] and text["Bryn"] and text["04/07/22"])
    assert(vis[32]==(mode~="off") and vis[33]==(mode~="off") and vis[34]==true)
    assert(shaders[30]==1 and shaders[31]==0 and (mode=="off" or shaders[33]==0.44))
    assert(shaders.atlasInvSizeAndOffsetUV==0.25)
else
    assert(poses==1 and added==removed and tags==0,table.concat(msgs))
end
assert(markers==1)
farm=2
Scene.update(cases,16)
Scene.clear()
assert(tags==0 and removed==added and markers==0)
if mode~="vanilla" and mode~="newbornPosed" and mode~="noProvider" and mode~="tooBig" and mode~="noMesh" then
    assert(deleted[meshId()] and not deleted[0],messages)
    if mode=="zero" or mode=="rejectBoth" or mode=="thrownBuild" or mode=="thrownArea" then assert(penCalls==0)
    elseif mode=="noPen" or mode=="thrownPen" then assert(penCalls==1 and not deleted[11])
    else assert(deleted[11]) end
    if added==1 and mode~="missing" then assert(detached==1) end
end
assert(held.visualAnimal=="reserved" and held.clusterSystem=="unchanged" and held.uniqueId=="003142")


if lookupAge==0 then assert(record.age==-1) end
