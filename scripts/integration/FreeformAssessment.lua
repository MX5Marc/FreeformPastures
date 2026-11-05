-- Farm-scoped, read-only inventory. IDs are allocated by lifecycle/save hooks,
-- never by an inspection read. Native animal identity and serialization stay native.
FreeformAssessment = {}
local A=FreeformAssessment
local M=DerwenFieldPastures
A.CAPABILITY='pasture.inventory';A.PROVIDER='FreeformPastures.inventory';A.VERSION='0.1.24.2'
local function finite(n) return type(n)=='number' and n==n and math.abs(n)<math.huge end
local function integer(n,a,b) return finite(n) and n%1==0 and n>=a and n<=b end
local function farm(n) return integer(n,1,256) end
local function server() return g_currentMission~=nil and type(g_currentMission.getIsServer)=='function' and g_currentMission:getIsServer()==true end
local function text(s,max) return type(s)=='string' and #s>0 and #s<=max and not s:find('[%c]') end
local function validId(id,owner)
 if not text(id,160) then return false end
 local f,n=id:match('^freeform%-assessment:(%d+):(%d+)$')
 return tonumber(f)==owner and integer(tonumber(n),1,2147483646)
end
local function active(s) return type(s)=='table' and s.isNetworkReplica~=true and s.stopped~=true and s.isDeleted~=true and farm(s.farmId) end
function M:ensureAssessmentSiteIds()
 if not server() then return end
 local ordered={};local max=integer(self.assessmentSiteSerial,0,2147483646) and self.assessmentSiteSerial or 0
 for key,s in pairs(self.sessions or {}) do
  if type(s)=='table' then
   local serial=validId(s.assessmentSiteId,s.farmId) and tonumber(s.assessmentSiteId:match(':(%d+)$')) or nil
   if serial then max=math.max(max,serial) end
   if active(s) then ordered[#ordered+1]={key=tostring(key),session=s} end
  end
 end
 table.sort(ordered,function(a,b) return a.key<b.key end)
 local seen={}
 for _,entry in ipairs(ordered) do
  local s=entry.session
  if not validId(s.assessmentSiteId,s.farmId) or seen[s.assessmentSiteId] then
   if max>=2147483646 then s.assessmentSiteId=nil
   else max=max+1;s.assessmentSiteId=string.format('freeform-assessment:%d:%d',s.farmId,max) end
  end
  if s.assessmentSiteId then seen[s.assessmentSiteId]=true end
 end
 self.assessmentSiteSerial=max
end
local function envelope(status,owner,reason)
 return {contractVersion=1,status=status,ownerFarmId=owner,reason=reason}
end
local function copySource(s)
 if not integer(s.fieldId,-2147483646,2147483646) or s.fieldId==0
  or (s.paddockId~=nil and not integer(s.paddockId,0,2147483646))
  or (s.locationType~=nil and s.locationType~='field' and s.locationType~='paddock') then return nil end
 if s.polygon~=nil and type(s.polygon)~='table' then return nil end
 local polygon={}
 for _,p in ipairs(s.polygon or {}) do
  if type(p)~='table' or not finite(p.x) or not finite(p.z) or #polygon>=4096 then return nil end
  polygon[#polygon+1]={x=p.x,z=p.z}
 end
 return {farmId=s.farmId,fieldId=s.fieldId,paddockId=s.paddockId,
  isPaddock=s.isPaddock==true,locationType=s.locationType,polygon=polygon}
end
local function stock(s)
 if type(s.storedClusters)~='table' then return 'UNKNOWN',nil end
 local total=0;local types={};local arrayCount=0;local unknown=false
 for key,animal in pairs(s.storedClusters) do
  if not integer(key,1,65535) or type(animal)~='table' then return 'UNKNOWN',nil end
  arrayCount=arrayCount+1
  local count
  if type(animal.getNumAnimals)=='function' then local ok,v=pcall(animal.getNumAnimals,animal);if ok then count=v end
  else count=animal.numAnimals end
  if not integer(count,0,10000000) then return 'UNKNOWN',nil end
  total=total+count;if total>10000000 then return 'UNKNOWN',nil end
  local ok,index=pcall(M.getClusterAnimalTypeIndex,M,animal)
  local system=g_currentMission.animalSystem
  local found,typ=pcall(function() return ok and system:getTypeByIndex(index) end)
  if not found or type(typ)~='table' or not text(typ.name,80) then unknown=true
  elseif count>0 then types[typ.name]=true end
 end
 if arrayCount~=#s.storedClusters then return 'UNKNOWN',nil end
 if unknown then return 'UNKNOWN',total end
 local names={};for name in pairs(types) do names[#names+1]=name end;table.sort(names)
 if #names==0 then
  local ok,index=pcall(M.getSessionAnimalTypeIndex,M,s)
  local found,typ=pcall(function() return ok and g_currentMission.animalSystem:getTypeByIndex(index) end)
  return found and type(typ)=='table' and text(typ.name,80) and typ.name or 'UNKNOWN',total
 end
 return #names==1 and names[1] or 'MIXED',total
end
local function facts(s)
 if not validId(s.assessmentSiteId,s.farmId) then return nil end
 local source=copySource(s);if source==nil then return nil end
 local species,count=stock(s)
 local paddock=s.isPaddock==true or s.locationType=='paddock' or (tonumber(s.fieldId) or 0)<0
 local name=string.format('Freeform Pasture (%s %s)',paddock and 'Paddock' or 'Field',tostring(paddock and (s.paddockId or math.abs(s.fieldId or 0)) or s.fieldId))
 local row={kind='FREEFORM_PASTURE',id=s.assessmentSiteId,ownerFarmId=s.farmId,name=name,species=species,
  countStatus=count~=nil and 'available' or 'unavailable',count=count,source=source}
 if text(s.spwProfileId,256) then row.observationRef={providerId='FreeformPastures',profileId=s.spwProfileId} end
 return row
end
function A:isAvailable() return server() and M.loaded==true end
function A:listSites(context)
 local owner=type(context)=='table' and context.ownerFarmId or nil
 if not server() then return envelope('unsupported',owner,'Server inventory only.') end
 if not farm(owner) then return envelope('unsupported',nil,'A valid farm is required.') end
 if M.loaded~=true then return envelope('loading',owner,'Freeform Pastures is not ready.') end
 local result=envelope('available',owner);result.sites={};result.complete=true
 for key,s in pairs(M.sessions or {}) do
  if active(s) and s.farmId==owner then
   local row=facts(s)
   if row and M.sessions[key]==s and active(s) and s.farmId==owner and row.ownerFarmId==owner
    and s.assessmentSiteId==row.id then result.sites[#result.sites+1]=row else result.complete=false end
  end
 end
 table.sort(result.sites,function(a,b) return a.id<b.id end)
 if #result.sites>128 then while #result.sites>128 do table.remove(result.sites) end;result.complete=false;result.truncated=true end
 if not result.complete then result.reason='Some Freeform sites have incomplete identity or exceed the inventory limit.' end
 return result
end
function A:getSite(context)
 local owner=type(context)=='table' and context.ownerFarmId or nil
 local ref=type(context)=='table' and context.site or nil
 if type(ref)~='table' or ref.kind~='FREEFORM_PASTURE' or not validId(ref.id,owner) then return envelope('unsupported',owner,'Invalid Freeform site reference.') end
 if not server() then return envelope('unsupported',owner,'Server inventory only.') end
 if M.loaded~=true then return envelope('loading',owner,'Freeform Pastures is not ready.') end
 for key,s in pairs(M.sessions or {}) do
  if active(s) and s.farmId==owner and s.assessmentSiteId==ref.id then
   local row=facts(s)
   if not row or M.sessions[key]~=s or not active(s) or s.farmId~=owner or row.ownerFarmId~=owner
    or s.assessmentSiteId~=ref.id then return envelope('unavailable',owner,'Site facts changed or are unavailable.') end
   local result=envelope('available',owner);result.site=row;return result
  end
 end
 return envelope('unavailable',owner,'The Freeform site is no longer active on this farm.')
end
function A:uninstall()
 local api=self.api
 if api and type(api.getProviders)=='function' and type(api.unregisterProvider)=='function' then
  for _,p in ipairs(api:getProviders(self.CAPABILITY,true) or {}) do
   if p.providerId==self.PROVIDER and p.implementation==self then api:unregisterProvider(self.CAPABILITY,self.PROVIDER);break end
  end
 end
 self.api=nil
end
function A:install()
 local api=g_derwenFarming
 if self.api==api and api~=nil then return true end
 if self.api then self:uninstall() end
 if type(api)~='table' or type(api.registerProvider)~='function' then return false end
 local ok=api:registerProvider({capability=self.CAPABILITY,providerId=self.PROVIDER,ownerMod=g_currentModName or 'unknown',
  providerVersion=self.VERSION,contractVersion=1,priority=100,implementation=self,metadata={readOnly=true,authoritative=true,serverMutation=false}})
 if ok then self.api=api end;return ok==true
end
function A:loadMap() self.stopped=false;self:install() end
function A:update(dt) if self.stopped then return end;self.timer=(self.timer or 0)+(dt or 0);if self.timer>=1000 then self.timer=0;self:install() end end
function A:deleteMap() self.stopped=true;self:uninstall() end
for _,name in ipairs({'loadMap','loadFromXMLFile','createSession','createPaddockSession','broadcastSessionStart'}) do
 local hookName=name
 local original=M[name]
 if type(original)=='function' then M[name]=function(self,...)
  if hookName=='loadMap' and not self.loaded then self.assessmentSiteSerial=0 end
  if hookName=='broadcastSessionStart' then self:ensureAssessmentSiteIds() end
  local results={original(self,...)}
  if hookName~='broadcastSessionStart' then self:ensureAssessmentSiteIds() end
  return unpack(results)
 end end
end
-- Only this presentation image is scaled; restore before each native display
-- update so switching/repeated refreshes cannot shrink other husbandry icons.
A.iconStates=setmetatable({},{__mode='k'})
function A:restoreIcon(icon)
 local state=icon and self.iconStates[icon]
 if state then icon:setSize(state.w,state.h);icon:setPosition(state.x,state.y);self.iconStates[icon]=nil end
end
-- Absolute GUI coordinates are normalized and increase upwards. The original
-- top anchor may itself be above the viewport; preserving it is not visibility.
function A:constrainIconVertically(icon)
 local position,size=icon.absPosition,icon.absSize
 if type(position)~='table' or type(size)~='table' or not finite(position[2]) or not finite(size[2]) or size[2]<=0 then return end
 local bottom,top=0,1
 local parent,depth=icon.parent,0
 while parent and depth<64 do
  local p,s=parent.absPosition,parent.absSize
  if parent.clipping==true and type(p)=='table' and type(s)=='table'
   and finite(p[2]) and finite(s[2]) and s[2]>0 then
   bottom=math.max(bottom,p[2]);top=math.min(top,p[2]+s[2])
  end
  parent=parent.parent;depth=depth+1
 end
 if top<=bottom then return end
 -- The pen information parent starts at the CONDITIONS region on the native
 -- Animals page. It is not a clipping box: using it as a layout preference
 -- placed the logo over the gauges. Put branding at the top of the actual
 -- visible region instead; horizontal alignment and original restoration stay.

 local margin=math.min(size[2]*.05,.01,math.max(0,(top-bottom-size[2])*.5))
 local target
 if top-bottom<size[2] then
  -- A real clip smaller than the requested logo cannot show it in full without
  -- changing its size. Center within that clip while keeping screen bounds.
  target=math.max(0,math.min((bottom+top-size[2])*.5,1-size[2]))
 else target=top-margin-size[2] end
 local delta=target-position[2]
 if math.abs(delta)>.0000001 then icon:setPosition(nil,icon.position[2]+delta) end
end

function A:scaleIcon(frame,husbandry,widget)
 local icon=widget or (frame and frame.husbandryIcon)
 if not icon or not husbandry or husbandry.fpIsFreeformPastureUIProxy~=true
  or type(icon.setSize)~='function' or type(icon.setPosition)~='function'
  or type(icon.size)~='table' or type(icon.position)~='table' then return end
 self:restoreIcon(icon)
 local w,h,x,y=icon.size[1],icon.size[2],icon.position[1],icon.position[2]
 if not finite(w) or not finite(h) or not finite(x) or not finite(y) then return end
 local px,py=icon.pivot and icon.pivot[1] or 0,icon.pivot and icon.pivot[2] or 0
 self.iconStates[icon]={w=w,h=h,x=x,y=y}
 icon:setSize(w*.5,h*.5)
 -- GUI pivot contract keeps the original top/right edges in local coordinates.
 icon:setPosition(x+(1-px)*w*.5,y+(1-py)*h*.5)
 self:constrainIconVertically(icon)
end
function A:installIconHook()
 local frame=InGameMenuAnimalsFrame
 if not self.iconHookInstalled and type(frame)=='table' and type(frame.updateHusbandryDisplay)=='function' then
  local original=frame.updateHusbandryDisplay
  frame.updateHusbandryDisplay=function(self,husbandry,...)
   A:restoreIcon(self.husbandryIcon)
   local results={original(self,husbandry,...)}
   local ok=pcall(A.scaleIcon,A,self,husbandry)
   if not ok then pcall(A.restoreIcon,A,self.husbandryIcon) end
   return unpack(results)
  end
  self.iconHookInstalled=true
 end
 -- RLRM keeps its class private. Use the actual registered GUI controller's
 -- native class() method when that class is not exported by its mod environment.
 local env=_G.FS25_RealisticLivestockRM
 local rl=type(env)=='table' and env.RLMenuInfoFrame or nil
 if type(rl)~='table' then
  local node=g_gui and g_gui.frames and g_gui.frames.RLMenuInfoFrame
  local target=node and node.target
  if type(target)=='table' and type(target.class)=='function' then
   local ok,value=pcall(target.class,target);if ok and type(value)=='table' then rl=value end
  end
 end
 if type(rl)=='table' and type(rl.updatePenDisplay)=='function' and self.rlIconClass~=rl then
  local original=rl.updatePenDisplay
  rl.updatePenDisplay=function(self,...)
   A:restoreIcon(self.penIcon)
   local results={original(self,...)}
   local ok=pcall(A.scaleIcon,A,self,self.selectedHusbandry,self.penIcon)
   if not ok then pcall(A.restoreIcon,A,self.penIcon) end
   return unpack(results)
  end
  self.rlIconClass=rl
 end
 return self.iconHookInstalled==true
end
local install=A.install
function A:install() self:installIconHook();return install(self) end
A:install();if addModEventListener then addModEventListener(A) end
