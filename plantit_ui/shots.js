const { chromium } = require('playwright');
(async () => {
  const b = await chromium.launch({ args: ['--use-gl=swiftshader', '--enable-unsafe-swiftshader'] });
  const open = async (r) => {
    const p = await b.newPage({ viewport: { width: 390, height: 844 }, deviceScaleFactor: 2 });
    await p.goto('http://localhost:8080/#/' + r);
    await p.waitForTimeout(7000);
    return p;
  };
  for (const r of ['', 'campaigns', 'register', 'donate', 'trees']) {
    const p = await open(r);
    await p.screenshot({ path: 'shots/' + (r || 'home') + '.png' });
    await p.close();
  }
  const p = await open('campaigns');
  await p.mouse.click(150, 350);
  await p.waitForTimeout(3000);
  await p.screenshot({ path: 'shots/campaign.png' });
  await b.close();
})();
