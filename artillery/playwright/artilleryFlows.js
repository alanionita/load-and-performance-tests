const dotenv = require('dotenv');
dotenv.config();

async function loadSite(page) {
  await page.goto(process.env.HOME_URL);
  const url = await page.evaluate(() => document.location.href);
  console.info('Visited :', url)
  // await page.click('text=Docs');
}

// export function $rewriteMetricName(metricName: string, metricType: string) {
//   // console.log({metricName})
//   // if (metricName.includes('/portfolio--nextjs-')) {
//   //   return 'browser.page.checkout';
//   // } else {
//   //   return metricName;
//   // }
// }

module.exports = {
  loadSite
}