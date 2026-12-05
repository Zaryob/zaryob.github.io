const assert = require('node:assert/strict');
const { test } = require('node:test');
const { chromium, webkit, devices } = require('playwright');

const origin = process.env.ZARYOB_PREVIEW_ORIGIN ?? 'http://127.0.0.1:4180';
const localSuite = process.env.ZARYOB_SUITE_PREVIEW === '1';
const browserType = process.env.ZARYOB_BROWSER === 'webkit' ? webkit : chromium;

test('the Turkish mobile route opens the CAN analyzer', async t => {
  const browser = await browserType.launch();
  t.after(() => browser.close());
  const page = await browser.newPage({ ...devices['iPhone 13'], locale: 'tr-TR' });
  await page.goto(`${origin}/ogrenme-rotalari/#can`);
  const link = page.getByRole('link', { name: 'Örnek kaydı aç', exact: true });
  const destination = new URL(await link.getAttribute('href'), page.url());
  assert.equal(destination.pathname, '/wire/tr/buses/can/analyzer/');
  assert.equal(destination.searchParams.get('sample'), 'periodic');
  await link.focus();
  await link.press('Enter');
  await page.waitForURL(destination.href);
  await page.getByRole('heading', { name: 'CAN Kayıt Analiz Aracı', exact: true }).waitFor();
  assert.equal(await page.locator('html').getAttribute('lang'), 'tr');

  if (localSuite) {
    await page.getByRole('status').filter({ hasText: '11 kayıt okundu' }).waitFor();
    await page.getByRole('heading', { name: 'Kimliğe göre mesaj istatistikleri' }).waitFor();
    const layout = await page.evaluate(() => ({ viewport: innerWidth, page: document.documentElement.scrollWidth }));
    assert.ok(layout.page <= layout.viewport, `Analyzer overflows: ${JSON.stringify(layout)}`);
    await page.getByRole('link', { name: 'Rotaya dön', exact: true }).click();
    await page.waitForURL(`${origin}/ogrenme-rotalari/#can`);
  }
});
