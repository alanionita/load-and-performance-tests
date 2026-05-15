# Load and Performance tests

Combines Artillery + Playwright to create a sample collector for UI load. 

Goal:
- Create a load test on a UI
- Measure Web Vitals and Memory
- Output as reports or Observability push
- Create a load test on an API
- Output as reports

## Intentions

Run load and web performance tests and collect statistical samples. 

Artillery allows us to run a set of loads tests on an asset and from those tests we can choose a result for our metrics, eg p95 or p99.

Artillery integration with Playwright for the collection of Web Core Vitals and Memory in a statistical way, that matches the load pattern.

## Requirements

Node:
- Write code and run commands within the `/artillery` folder
- Node, version >= 24, recommended Node version manager and installer Volta 
- `.env.*` files, see the .env-example for schema
- Playwright + dependencies
    - Artillery comes with the playwright engine built in, but it is recommended that you install playwright dependencies and browsers with `npx playwright install --with-deps chromium`
    - Only chromium is required for these tests, `npx playwright install --with-deps` will install all the default browsers

Docker:
- Docker engine installed locally
- Storage: <2GB for storage space for the image
- `.env.*` files, see the .env-example for schema

## Setup

Node:
- Within the `/artillery` folder
- `npm install` to install dependencies

Docker:
- From parent folder
- `make build` to build the local docker image

## Running

Node:
- `npm run test:*` to run tests, eg `npm run test:portfolio` for portfolio tests

Docker:
- `make test-*` to run tests, eg `npm run test:portfolio` for portfolio tests

## Tests

See [TESTS.md](./artillery/TESTS.md) so test details.

## Reports

Test outputs are in the /out folder as .json.

Docker:
- Reports follow this pattern `report-{DATE}-{TEST-ENV}.json`
- Where:
    - DATE is the runtime date as `YYYY-MM-DD-EEEE`
    - TEST-ENV matches the .env.* files, and relate to the assets tested

Node:
- Reports follow this pattern `report-{TEST_TYPE}.json`, where the TEST_TYPE matches the tests in `.artillery`
- NOTE: no dates are appended to these reports and outputs will be overiden on repeated tests

# Sources

- [Artillery Docs](https://www.artillery.io/docs/reference/engines/playwright)
- [Playwright Docs](https://playwright.dev/docs/)
- [Github Pages Docs](https://docs.github.com/en/pages/quickstart)
- [InfluxDB Data source](https://grafana.com/docs/grafana/latest/datasources/influxdb/)
- [Grafana Dashboard Design - 2026](https://grafana.com/go/webinar/getting-started-with-grafana-dashboard-design/?pg=docs-grafana-latest-fundamentals-getting-started-first-dashboards-get-started-grafana-influxdb&plcmt=related-2)


# Author

Alan Ionita, written by hand, with supporting info from listed sources

# License

[Apache 2.0](https://opensource.org/license/apache-2-0)
