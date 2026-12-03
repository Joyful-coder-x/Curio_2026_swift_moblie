"""Validate source packages and render reproducible design previews (not iOS tests)."""
import os,hashlib,json,pathlib,xml.etree.ElementTree as ET
from PIL import Image
from playwright.sync_api import sync_playwright

ROOT=pathlib.Path(__file__).resolve().parents[2]
OUT=ROOT/'docs/design/journal-previews';THEMES=ROOT/'resources/journal-themes'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
configs=[];counts={};checks=[]
for folder in sorted(p for p in THEMES.iterdir() if p.is_dir()):
 c=json.loads((folder/'theme.json').read_text());configs.append(c)
 manifest=json.loads((folder/'asset-manifest.json').read_text())
 paths=set();hashes=set();third=0
 for a in manifest['assets']:
  p=folder/a['path'];assert p.is_file(),p
  assert str(p.resolve()).startswith(str(folder.resolve())+'/'),p
  assert p.name not in ['..','.'];assert a['path'] not in paths;paths.add(a['path'])
  assert sha(p)==a['sha256'],p
  if a.get('sourceURL'):
   assert a['sha256'] not in hashes,'duplicate source bytes';hashes.add(a['sha256']);third+=1
   assert a['license'] in ['CC0-1.0','Public-Domain-Mark-1.0']
  if p.suffix=='.svg':
   xml=ET.parse(p)
   assert all(x.tag.rsplit('}',1)[-1] not in ['script','foreignObject'] for x in xml.iter()),p
  elif p.suffix in ['.png','.webp']:Image.open(p).verify()
 for k in ['photoFrames','noteShapes']:
  for path in c['resources'][k]:assert (folder/path).is_file()
 assert (folder/c['defaults']['texture']['path']).is_file()
 # A periodic tile's seam must be comparable to normal adjacent pixel changes.
 im=Image.open(folder/c['defaults']['texture']['path']).convert('RGBA');w,h=im.size;assert (w,h)==(256,256)
 max_seam=max(abs(im.getpixel((0,y))[3]-im.getpixel((w-1,y))[3]) for y in range(h))
 max_step=max(abs(im.getpixel((x,y))[3]-im.getpixel((x-1,y))[3]) for y in range(h) for x in range(1,w))
 assert max_seam<=max_step+1,(folder,max_seam,max_step)
 counts[c['themeID']]=third;checks.append(f'{c["themeID"]}: paths, SHA256, decode, SVG active-content check, no exact duplicate images, tile alpha seam OK')
assert len(configs)==3

with sync_playwright() as pw:
 browser=pw.chromium.launch(executable_path=os.environ.get('CHROMIUM_PATH'),headless=True,args=['--no-sandbox','--allow-file-access-from-files'])
 page=browser.new_page(viewport={'width':390,'height':1000},device_scale_factor=1.5)
 errors=[];page.on('pageerror',lambda e:errors.append(str(e)))
 for c in configs:
  page.goto((OUT/'index.html').as_uri()+'?capture=1&theme='+c['themeID'])
  page.evaluate('document.fonts.ready')
  page.wait_for_function('Array.from(document.images).every(x=>x.complete&&x.naturalWidth>0)')
  page.locator('.phone').screenshot(path=str(OUT/(c['themeID']+'.png')))
  # Count-prefix stability, chronological ordering and horizontal bounds.
  page.evaluate('''()=>{const p=window.curioPreview;for(const l of p.layouts){for(let n=1;n<=9;n++){const a=p.anchors(l,n),next=p.anchors(l,Math.min(9,n+1));if(JSON.stringify(a)!==JSON.stringify(next.slice(0,n)))throw Error('reflow '+l);for(let i=0;i<a.length;i++){const r=a[i];if(r.x<0||r.x+r.w>390)throw Error('bounds '+l);if(i>1&&r.y<a[i-1].y)throw Error('order '+l);}}}}''')
  # Every actual third-party image is rendered in a contact sheet, detecting missing/invalid graphics.
  manifest=json.loads((THEMES/c['themeID']/'asset-manifest.json').read_text())
  cells=[]
  for a in manifest['assets']:
   if not a.get('sourceURL'):continue
   src=(THEMES/c['themeID']/a['path']).as_uri();label=pathlib.Path(a['path']).name
   cells.append(f'<figure><img src="{src}"><figcaption>{label}</figcaption></figure>')
  markup='<html><meta charset="utf-8"><style>body{margin:0;padding:26px;background:#f5f2e9;color:#302d29;font:14px sans-serif}h1{font-size:26px}p{font-size:13px}.grid{display:grid;grid-template-columns:repeat(6,1fr);gap:12px}figure{margin:0;background:#fffefb;padding:10px;border:1px solid #ddd5c8}img{width:100%;height:142px;object-fit:contain}figcaption{font-size:10px;overflow-wrap:anywhere;min-height:28px;padding-top:10px}</style><h1>'+c['displayName']['en']+'</h1><p>'+str(counts[c['themeID']])+' distinct source files · actual downloaded resources · sources and rights in asset-manifest.json</p><div class="grid">'+''.join(cells)+'</div></html>'
  page.set_viewport_size({'width':1100,'height':900});page.set_content(markup)
  page.wait_for_function('Array.from(document.images).every(x=>x.complete&&x.naturalWidth>0)')
  page.screenshot(path=str(OUT/(c['themeID']+'-assets.png')),full_page=True,scale='css')
  page.set_viewport_size({'width':390,'height':1000})
 page.set_viewport_size({'width':1110,'height':1100})
 page.goto((OUT/'index.html').as_uri()+'?gallery=1');page.evaluate('document.fonts.ready')
 page.wait_for_function('Array.from(document.images).every(x=>x.complete&&x.naturalWidth>0)')
 page.screenshot(path=str(OUT/'five-layouts.png'),full_page=True,scale='css')
 # All pattern types and dark/custom base colours must render without script errors.
 page.goto((OUT/'index.html').as_uri());page.evaluate('document.fonts.ready')
 for pattern in ['none','dots','grid','horizontal-lines','diagonal-lines']:
  page.select_option('#pattern',pattern)
  assert page.locator('#pattern').input_value()==pattern
  for base in ['#F6F1E7','#111111','#888888','#FFC0CB']:
   page.locator('#base').fill(base);page.locator('#base').dispatch_event('input')
   page.wait_for_function('document.querySelector(".journal")!==null')
   good=page.evaluate('''()=>{const el=document.querySelector('.journal'),s=getComputedStyle(el);const lin=x=>{const t=x/255;return t<=.04045?t/12.92:((t+.055)/1.055)**2.4};const lum=s=>{const a=s.match(/[\\d.]+/g).slice(0,3).map(Number).map(lin);return .2126*a[0]+.7152*a[1]+.0722*a[2]};const a=lum(s.color),b=lum(s.backgroundColor);return (Math.max(a,b)+.05)/(Math.min(a,b)+.05)>=4.5}''')
   assert good,(pattern,base)
 page.select_option('#layout','right-aligned')
 page.locator('#patternColor').fill('#4488cc')
 page.select_option('#theme','playful-doodle')
 for control,expected in {'layout':'right-aligned','pattern':'diagonal-lines','base':'#ffc0cb','patternColor':'#4488cc'}.items():
  assert page.locator('#'+control).input_value()==expected,(control,expected)
 # Review the actual iOS PNGs on contrasting, opaque paper.
 botanical=THEMES/'botanical-scrapbook'
 catalog=next((ROOT/'prototype').rglob('Assets.xcassets'))
 config=json.loads((botanical/'theme.json').read_text())
 cards=[]
 for relative in config['resources']['stickers']:
  asset=botanical/relative
  with Image.open(asset) as im:
   alpha=im.getchannel('A')
   assert alpha.getextrema()==(0,255)
   assert alpha.histogram()[0] > im.width*im.height*0.10
   assert any(min(r,g,b)>=240 and a>=245 for r,g,b,a in im.getdata())
  assert sha(asset)==sha(catalog/('plant-'+asset.stem+'.imageset')/'sticker.png')
  cards.append(f'<figure><img src="{asset.as_uri()}" alt="{asset.stem}"></figure>')
 assert len(cards)==12
 page.set_viewport_size({'width':840,'height':640})
 page.set_content('<style>*{box-sizing:border-box}body{margin:0;background:#433c33;display:grid;grid-template-columns:repeat(4,1fr);padding:15px;gap:10px}figure{margin:0;height:190px;background:#51493c;display:grid;place-items:center}img{width:96%;height:182px;object-fit:contain}</style>'+''.join(cards))
 page.wait_for_function('Array.from(document.images).every(x=>x.complete&&x.naturalWidth>0)')
 page.screenshot(path=str(OUT/'botanical-sticker-review.png'),scale='css')
 checks.append('12 transparent white-edge PNGs decoded, inspected on dark paper, matched to iOS catalog by SHA256')
 assert not errors,errors
 browser.close()

# Code-rendered comparison; no generative image model or image edits to source assets.
shots=[Image.open(OUT/(x+'.png')).convert('RGB') for x in ['daily-notebook','botanical-scrapbook','playful-doodle']]
w=shots[0].width;h=max(x.height for x in shots);comparison=Image.new('RGB',(w*3,h),'#e9e7e1')
for i,im in enumerate(shots):comparison.paste(im,(i*w,0))
comparison.save(OUT/'three-theme-comparison.png')
# Indexed PNGs keep long reference sheets small enough to browse in git.
for path in OUT.glob('*.png'):
 with Image.open(path) as picture:
  compressed=picture.convert('RGB').quantize(colors=256,method=Image.Quantize.MEDIANCUT)
 compressed.save(path,optimize=True)
result={'date':'2026-12-03','thirdPartyIllustrationCounts':counts,'checks':checks+['5 layouts × contributor counts 1–9: stable append anchors, chronological rows and horizontal bounds','5 patterns × 4 base colors: render and foreground contrast >=4.5:1','3 theme pages and 3 complete contact sheets loaded every referenced image','Explicit color, pattern and layout choices survive a theme change','No browser JavaScript errors'],'notTested':['Swift build / Xcode Simulator / iPhone','database, permissions and realtime collaboration','actual user photo persistence','native export and large-canvas performance']}
(OUT/'validation-results.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n')
print(json.dumps(result,ensure_ascii=False,indent=2))
