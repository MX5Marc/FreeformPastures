"""Offline tests using Python 3, lupa (Lua 5.1 and 5.4), and the supported RLRM 1.4.2.0 ZIP.

Run python tests/recovery.py path/to/FS25_RealisticLivestockRM.zip [path/to/FS25_DM_FreeformPastures.zip].
Engine and network calls are simulated. The pinned third-party Lua stays in memory.
"""
from pathlib import Path
from hashlib import sha256
from zipfile import ZipFile
from xml.etree import ElementTree as ET
from posixpath import dirname
from lupa import lua51, lua54
import sys

base = Path(__file__).resolve().parent
if len(sys.argv) not in (2, 3) or not __debug__:
    raise SystemExit(__doc__)
rm_path = Path(sys.argv[1])
if sha256(rm_path.read_bytes()).hexdigest().upper() != "73645C892FC37049D9D97840A55C8C78CE1627DEFD50FD85360CE19B27FCF15F":
    raise SystemExit("Expected the tested Realistic Livestock RM 1.4.2.0 archive")
rm = ZipFile(rm_path)
new = ZipFile(sys.argv[2]) if len(sys.argv) == 3 else base.parent / "scripts"

def get(z, name,a=1,b=None):
    if isinstance(z,Path):
        path,=z.rglob(name+'.lua')
        return '\n'.join(path.read_text(encoding='utf-8-sig').splitlines()[a-1:b])+'\n'
    path,=[p for p in z.namelist() if p.endswith('/'+name+'.lua')]
    return '\n'.join(z.read(path).decode('utf-8-sig').splitlines()[a-1:b])+'\n'
pre="""
local function noop() end
Animal,Logging,DerwenFieldPastures={}, {}, {}
Class=function(c) return {__index=c} end
Event={new=function(mt) return setmetatable({},mt) end}
InitEventClass=noop
Log={trace=noop}
"""
for lib in (lua51,lua54):
    for mode in "live remote pool cow off newborn newbornPosed vanilla noProvider timeout zero refuse missing error drift retryBuild retryArea rejectBoth noMesh noPen tooBig thrownBuild thrownArea thrownPen onSlope".split():
        rt=lib.LuaRuntime()
        rt.globals().mode=mode
        rt.execute(pre)
        rt.execute(get(rm,"VisualAnimal"),name="VisualAnimal")
        rt.execute(get(rm,"RealisticLivestock_Animal",2139,2149)+get(rm,"RealisticLivestock_Animal",2272,2285),name="renderer")
        for f in ["FreeformRecoveryVisual","FreeformRecoveryScene","FreeformRecovery"]:
            rt.execute(get(new,f),name=f)
        rt.execute((base/"meshPresentation.lua").read_text(),name="nativePresentation")
        print(lib.LUA_VERSION,mode,"PASS",flush=True)


fixture=(base/"meshPresentation.lua").read_text().split('local cases=')[0]+(base/"display.lua").read_text()
def resolve(file,base):
    return file[1:] if file.startswith('$') else dirname(base)+'/'+file
def entries():
    for path in rm.namelist():
        if not path.startswith("animals/domesticated/") or not path.endswith("/animals.xml"): continue
        for i,animal in enumerate(ET.fromstring(rm.read(path)).findall("animals/animal")):
            asset=animal.find("assets")
            tex=asset.find("texture")
            model=resolve(asset.attrib["filename"],path)
            index=int(asset.attrib["skeletonIndex"])
            if not model.startswith("dataS/"):
                actual=ET.fromstring(rm.read(model)).find("Scene")
                assert len(actual)>index and any(x in actual[index].attrib['name'].lower() for x in ("skeleton","root_skin_jnt")),(model,index,actual[index].attrib)
            fields={f"animalHusbandry.animals.animal({i}).{node}#{k}":v for node in ["assets","locomotion"] for k,v in animal.find(node).attrib.items()}
            yield dict(config=path,index=i+1,values=fields,resolved=model,skeleton=index,
                animation=resolve(asset.attrib['animation'],path),locomotion=resolve(animal.find('locomotion').attrib['filename'],path),
                tile={k:int(tex.attrib.get(k,1 if k.startswith('num') else 0)) for k in ("numTilesU","numTilesV","tileUIndex","tileVIndex")})
assets=list(entries())
ewe=next(a for a in assets if a["resolved"].endswith("/sheepEwe.i3d"))
baby=next(a for a in assets if a["resolved"].endswith("/sheepLambBaby.i3d"))
# The ewe uses baked references, unlike a cattle model with runtime add-ons.
eweView=next(v for v in ET.fromstring(rm.read("xml/animals.xml")).iter("visual")
             if v.get("visualAnimalIndex")==str(ewe["index"]) and "sheep" in v.get("image",""))
scene=ET.fromstring(rm.read(ewe["resolved"])).find("Scene")
nodes={scene:12,scene[0]:13,scene[0][0]:14}
paths={}
children={}
for key,expected,identity in (("earTagLeft","earTag",30),("earTagRight","earTagRight",31),("monitor","monitor",32)):
    node=scene
    paths[key]=eweView.attrib[key]
    for branch in paths[key].split("|"):
        parent=node
        node=node[int(branch)]
        if node not in nodes: nodes[node]=identity if node.tag=='ReferenceNode' else 400+len(nodes)
        children.setdefault(nodes[parent],{})[int(branch)]=nodes[node]
    assert node.tag=="ReferenceNode" and node.attrib["name"]==expected and nodes[node]==identity
ewe=dict(ewe,paths=paths,tree=children)
for lib in lua51,lua54:
    for mode,asset in [('live',a) for a in assets]+[(m,ewe) for m in 'baked remote late absent class last off skeleton mapped relative failAnim noClip error'.split()]+[('newborn',baby)]:
        rt=lib.LuaRuntime()
        rt.globals().mode=mode
        rt.globals().asset=rt.table_from(asset,recursive=True)
        rt.execute(pre)
        rt.execute(get(rm,"VisualAnimal"),name="VisualAnimal")
        rt.execute(get(rm,"RealisticLivestock_Animal",2139,2149)+get(rm,"RealisticLivestock_Animal",2272,2285),name="renderer")
        for f in ["FreeformRecoveryVisual","FreeformRecoveryScene","FreeformRecovery"]:
            rt.execute(get(new,f),name=f)
        rt.execute(fixture,name="standalonePickup")
        print(lib.LUA_VERSION,mode,asset['index'],asset['resolved'],"PASS",flush=True)
