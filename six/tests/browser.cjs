// Optional offline UI regression. Requires playwright-core and a Chromium binary.
const path=require('node:path'),fs=require('node:fs'),assert=require('node:assert/strict');
const {pathToFileURL}=require('node:url');
const {chromium}=require('playwright-core');
const root=path.resolve(__dirname,'..');
(async()=>{
  const browser=await chromium.launch({executablePath:process.env.CHROMIUM,headless:true,args:['--disable-gpu','--disable-background-networking']});
  try{
    console.log('Chromium',browser.version());
    const ctx=await browser.newContext({acceptDownloads:true,offline:true});
    const page=await ctx.newPage();
    const errors=[];
    page.on('pageerror',e=>errors.push(String(e)));
    page.on('request',r=>{if(/^https?:/.test(r.url()))errors.push(r.url())});
    for(const width of [1280,390]){
      await page.setViewportSize({width,height:width===1280?880:844});
      for(const name of ['index','REPORT','REVIEW','README','layout']){
        const file=path.join(root,name+'.html');
        if(!fs.existsSync(file))throw Error(file);
        await page.goto(pathToFileURL(file).href);
        await page.evaluate(()=>document.fonts.ready);
        const info=await page.evaluate(()=>({
          width:document.documentElement.scrollWidth,
          formulas:document.querySelectorAll('math').length,
          text:document.documentElement.innerText.length
        }));
        assert(info.width<=width+1,JSON.stringify({name,width,info}));
        if(name==='REPORT')assert(info.formulas>=100);
        if(name==='layout'){
          for(const [i,btn] of (await page.locator('#presets button').all()).entries()){
            await btn.click();
            for(let n=1;n<=6;n++){
              await page.locator('[data-step="'+n+'"]').click();
              assert.equal(await page.locator('svg circle').count(),n);
              assert.equal(await page.locator('#rows tr').count(),n);
            }
          }
          await page.locator('#a').fill('40');
          assert(await page.locator('#error').isVisible());
          await page.locator('#presets button').first().click();
          assert(!await page.locator('#error').isVisible());
          for(const ext of ['svg','csv']){
            const wait=page.waitForEvent('download');
            await page.locator('#'+ext).click();
            const file=await wait;
            const data=fs.readFileSync(await file.path(),'utf8');
            if(ext==='svg')assert.equal((data.match(/<circle /g)||[]).length,6);
            else assert.equal(data.trim().split('\n').length,7);
            await file.delete();
          }
          await page.evaluate(()=>window.scrollTo(0,0));
        }
        if(process.env.SHOTS)await page.screenshot({path:path.join(process.env.SHOTS,name+width+'.png')});
        console.log(name,width,info);
      }
    }
    assert.deepEqual(errors,[]);
    console.log('PASS desktop and mobile, no outside requests, SVG/CSV export, all presets and prefixes');
  }finally{await browser.close()}
})().catch(e=>{console.error(e);process.exitCode=1})
