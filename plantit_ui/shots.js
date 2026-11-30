const { chromium } = require('playwright');
(async () => {
  const b = await chromium.launch({ args: ['--use-gl=swiftshader', '--enable-unsafe-swiftshader'] });
  const p = await b.newPage({ viewport: { width: 390, height: 844 }, deviceScaleFactor: 2 });
  for (const r of ['', 'campaigns', 'register', 'donate', 'trees']) {
    await p.goto('http://localhost:8080/#/' + r);
    await p.reload();
    await p.waitForTimeout(6000);
    await p.screenshot({ path: 'shots/' + (r || 'home') + '.png' });
  }
  await p.mouse.click(195, 360);
  await p.waitForTimeout(3000);
  await p.screenshot({ path: 'shots/campaign.png' });
  await b.close();
})();
