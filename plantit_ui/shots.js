const { chromium } = require('playwright');
(async () => {
  const b = await chromium.launch({ args: ['--use-gl=swiftshader', '--enable-unsafe-swiftshader'] });
  const p = await b.newPage({ viewport: { width: 390, height: 844 }, deviceScaleFactor: 2 });
  for (const r of ['', 'login', 'home', 'campaign', 'register', 'donate', 'trees']) {
    await p.goto('http://localhost:8080/#/' + r);
    await p.reload();
    await p.waitForTimeout(6000);
    await p.screenshot({ path: 'shots/' + (r || 'welcome') + '.png' });
  }
  await b.close();
})();
