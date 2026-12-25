const {spawn} = require('node:child_process');
const {mkdtempSync, rmSync, readFileSync} = require('node:fs');
const {tmpdir} = require('node:os');
const {join, resolve} = require('node:path');
const {pathToFileURL} = require('node:url');
const assert = require('node:assert/strict');

(async () => {
  const profile = mkdtempSync(join(tmpdir(), 'fusiondv-html-'));
  const browser = spawn('C:/Program Files/Google/Chrome/Application/chrome.exe', [
    '--headless', '--disable-gpu', '--disable-background-networking', '--no-first-run',
    '--remote-debugging-port=0', '--user-data-dir='+profile, 'about:blank'
  ], {windowsHide:true, stdio:'ignore'});
  let ws;
  try {
    let target;
    for (let i=0; i<75 && !target; i++) {
      await new Promise(r=>setTimeout(r,200));
      try {
        const port = readFileSync(join(profile,'DevToolsActivePort'),'utf8').split('\n')[0];
        target = (await (await fetch('http://127.0.0.1:'+port+'/json/list')).json()).find(t=>t.type==='page');
      } catch {}
    }
    assert(target, 'Chrome debug target');
    ws = new WebSocket(target.webSocketDebuggerUrl);
    await new Promise((yes,no)=>{ws.onopen=yes; ws.onerror=no;});
    const pending = new Map();
    const errors = [];
    let id=0;
    ws.onmessage = event => {
      const m = JSON.parse(event.data);
      if (m.method==='Runtime.exceptionThrown') errors.push(m.params.exceptionDetails);
      if (pending.has(m.id)) { pending.get(m.id)(m); pending.delete(m.id); }
    };
    const cdp = (method,params={}) => new Promise((yes,no)=>{
      pending.set(++id,m=>m.error ? no(m.error) : yes(m.result));
      ws.send(JSON.stringify({id,method,params}));
    });
    const run = async expression => {
      const r = await cdp('Runtime.evaluate',{expression,returnByValue:true,awaitPromise:true});
      assert(!r.exceptionDetails,JSON.stringify(r.exceptionDetails));
      return r.result.value;
    };
    await cdp('Runtime.enable');
    await cdp('Page.enable');
    await cdp('Network.enable');
    await cdp('Network.emulateNetworkConditions',{offline:true,latency:0,downloadThroughput:0,uploadThroughput:0});
    await cdp('Page.navigate',{url:pathToFileURL(resolve('CVA6_Functional_Coverage_Detailed_Cross_Report_20261105_WT.html')).href});
    let ready;
    for(let i=0; i<40 && !ready; i++){
      await new Promise(r=>setTimeout(r,150));
      ready=await run("Boolean(document.querySelector('#binRows tr'))");
    }
    assert(ready);
    assert.deepEqual(await run("[all.length,groups.length,crosses.length,total.scope,total.observed,total.validated,total.missing,total.gap]"),
      [2219,37,29,2020,1664,1612,356,408]);
    assert.equal(await run("document.querySelectorAll('#testRows tr').length"),38);
    assert.match(await run("document.getElementById('stats').innerText"),/82,38%/);
    assert.equal(await run("document.querySelectorAll('#binRows tr').length"),40);
    assert.equal(await run("byId('next').click(); page"),1);
    assert.equal(await run("byId('binStatus').value='excluded';byId('binStatus').dispatchEvent(new Event('input'));filteredBins().length"),199);
    assert.equal(await run("byId('binStatus').value='gap';byId('binStatus').dispatchEvent(new Event('input'));filteredBins().length"),408);
    assert.equal(await run("byId('binStatus').value='';byId('binSearch').value='cg_rv64i_ctrl.cp_jalr_preclear_bit0.preclear_bit0_1';byId('binSearch').dispatchEvent(new Event('input'));filteredBins().length"),1);
    assert.equal(await run("byId('binRows').querySelector('summary').click();byId('binRows').querySelector('details').open"),true);
    assert.equal(await run("Array.from(byId('groupList').children).find(e=>e.innerText.includes('cg_atomic ' ) || e.querySelector('.name')?.innerText==='cg_atomic').click();selectedGroup"),'cg_atomic');
    assert.equal(await run("byId('crossRows').querySelector('button').click();filteredBins().every(b=>b.group+'.'+b.point===selectedCross) && filteredBins().length>0"),true);
    assert.equal(await run("byId('clearCross').click();selectedCross"),'');
    const csv = await run("(async()=>{let result;URL.createObjectURL=b=>(result=b,'blob:test');HTMLAnchorElement.prototype.click=function(){};byId('csv').click();return (await result.text()).split('\\r\\n').length-1})()");
    assert.equal(csv,await run('filteredBins().length'));
    assert.equal(await run("getComputedStyle(document.querySelector('.fill')).backgroundColor"),'rgb(22, 132, 121)');
    assert.deepEqual(errors,[]);
    console.log('Chrome offline PASS: totals, 37 groups, 29 crosses, pagination, status and search filters, group/cross drilldown, bin details, CSV, styles and 38 test rows.');
  } finally {
    ws?.close();
    browser.kill();
    await new Promise(r=>setTimeout(r,500));
    try { rmSync(profile,{recursive:true,force:true}); } catch {}
  }
})().catch(e=>{console.error(e);process.exitCode=1;});
