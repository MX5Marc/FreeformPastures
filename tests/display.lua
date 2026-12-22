-- Uses scenario fixture up to the first Scene.update. Engine calls are doubles.
local clip,linked,xmlCount,enabled=nil,false,0,false
local source={visualAnimal=setmetatable({nodes={root=899}}, {__index=VisualAnimal})}
local mission=g_currentMission
local farmPen={storedClusters={source}}
if mode=="remote" or mode=="late" or mode=="absent" then
    record=remote
    mission.placeableSystem.placeables={}
    if mode=="remote" then
        mission.placeableSystem.placeables={{spec_husbandryAnimals={clusterSystem={animals={source}}}}}
    end
elseif mode=="last" then
    assert(FreeformRecoveryVisual.remember(mission,source.visualAnimal))
elseif mode=="class" then
    _G.FS25_RealisticLivestockRM={VisualAnimal=VisualAnimal}
else
    mission.DerwenFieldPastures={sessions={farmPen}}
end
local path=asset.config
kind.configFilename=path
local oldGet=system.getVisualByAge
if mode=="baked" then RLVisualAddons.getModelSpec=noop end
function system:getVisualByAge(i,age,a)
    local visual=oldGet(self,i,age,a)
    if mode=="baked" then for k,v in pairs(asset.paths) do visual[k]=v end end
    visual.visualAnimalIndex=asset.index
    visual.visualAnimal.filename=mode=="relative" and "wrong" or asset.resolved
    visual.visualAnimal.variations={asset.tile}
    return visual
end
XMLFile={load=function(_,file,schema)
    assert(schema==nil)
    xmlCount=xmlCount+1
    local doc={delete=function() xmlCount=xmlCount-1 end}
    if file==path then
        doc.getString=function(_,key) return asset.values[key] end
    elseif file==asset.locomotion then
        doc.getString=function(_,key) assert(key=="locomotion.animation#filename") return "states.xml" end
    elseif file:find("states.xml",1,true) then
        doc.iterator=function(_,key) return ipairs({key.."(0)"}) end
        doc.getString=function(_,key) if key:find("#id") then return "Idle" else return "A03" end end
    else error("Unexpected XML "..file) end
    return doc
end}
Utils={getDirectory=function(p) return p:match(".*/") end,
    getFilename=function(p,dir) return p:sub(1,1)=="$" and p:sub(2) or dir..p,p:sub(1,1)~="$" end}
function fileExists(file) return file==asset.resolved end
function loadI3DFile(filename,physics,callbacks,verbose)
    assert(physics==false and callbacks==false and verbose==false)
    if filename==asset.resolved then return 12 end
    assert(filename==asset.animation,filename)
    if mode=="failAnim" then return 0 end
    return 88
end
function getNumOfChildren(n) return 4 end
function getChildAt(n,i)
    if mode=="baked" and asset.tree[n] then return assert(asset.tree[n][i]) end
    if n==12 or n==88 then assert(i==asset.skeleton) return n+1 end
    assert((n==13 or n==89) and i==0)
    return n+1
end
function cloneAnimCharacterSet(from,to)
    if from==90 and to==14 then return mode~="skeleton" end
    assert(from==89 and to==13 and mode=="skeleton") return true
end
function getAnimCharacterSet(n) assert(n==(mode=="skeleton" and 13 or 14)) return 203 end
function getAnimNumOfClips(id) assert(id==203) return 3 end
function getAnimClipName(_,i)
    return ({"walkToIdle","idleToRun",mode=="mapped" and "A03" or mode=="noClip" and "walk" or "Idle01"})[i+1]
end
function getAnimClipIndex(_,name) return mode=="mapped" and name=="A03" and 2 or -1 end
clearAnimTrackClip=noop
function assignAnimTrackClip(id,track,index) assert(id==203 and track==0 and index==2) clip=index end
function setAnimTrackLoopState(_,_,loop) assert(loop) end
function setAnimTrackSpeedScale(_,_,speed) assert(speed==1) end
function enableAnimTrack(id,track) assert(id==203 and track==0) enabled=true end
function setAnimTrackTime(_,_,t,update) assert(t==0 and update) end
function link(parent,n) assert(parent==1 and n==12) linked=true end
record.yaw=1.85
function setWorldTranslation(n,x,y,z)
    assert(n==12 and math.abs(x-12-0.65*math.cos(1.85))<0.001 and math.abs(z-18+0.65*math.sin(1.85))<0.001 and y==15)
end
function setWorldRotation(n,x,y,z) assert(n==12 and y==1.85 and x==0 and z==0) end
function createNavMesh() tries=tries+1 return 0 end
function delete(n)
    assert(not deleted[n] and (n==88 or (n==12 and tags==0)),n)
    deleted[n]=true
end
function I3DUtil.setShaderParameterRec(n,name,u,v,x,y)
    assert(n==12)
    if name=="atlasInvSizeAndOffsetUV" then
        local t=asset.tile
        assert(u==1/t.numTilesU and v==1/t.numTilesV and x==t.tileUIndex/t.numTilesU and y==t.tileVIndex/t.numTilesV)
        shaders.atlas=true
    end
end
local cases={[record.key]=record}
Scene.update(cases,16)
Scene.update(cases,16)
if mode=="late" then
    assert(tags==0)
    mission.DerwenFieldPastures={sessions={farmPen}}
    Scene.update(cases,5050)
end
Scene.update(cases,1100)
local logs=table.concat(msgs,"\n")
assert(xmlCount==0 and markers==1 and not deleted[899],logs)
if mode=="failAnim" or mode=="noClip" then
    assert(tries==1 and poses==1 and deleted[12] and logs:find("Animated pickup unavailable"),logs)
elseif mode=="error" then
    assert(poses==1 and tags==0 and detached==1 and deleted[12],logs)
else
    assert(poses==0 and tries==0 and penCalls==0 and enabled and clip==2 and linked and shaders.atlas,logs)
    assert(deleted[88] and not deleted[12] and logs:find("Animated pickup ready"),logs)
    if mode=="absent" then assert(tags==0 and logs:find("awaiting RLRM"),logs)
    else
        assert(tags==10 and text["003142"] and text["007"] and text["GB"] and text["Bryn"] and text["04/07/22"],logs)
        assert(vis[32]==(mode~="off"))
        if mode=="baked" then assert(vis[33]==nil and vis[34]==nil)
        else assert(vis[33]==(mode~="off") and vis[34]==true) end
        assert(logs:find("RLRM pickup details ready") and logs:find("earTags=true"),logs)
    end
end
if mode=="remote" then farm=2 else cases={} end
Scene.update(cases,16)
Scene.clear()
assert(tags==0 and markers==0 and deleted[12] and not deleted[899])
assert(not deleted[0] and deleted[88]==(mode~="failAnim" and true or nil))
assert(held.visualAnimal=="reserved" and held.clusterSystem=="unchanged" and source.visualAnimal.nodes.root==899)
