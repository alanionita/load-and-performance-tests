# Tests

Read about the rational for testing.

## Portfolio tests 

Implemented for `frontend_portfolio` service, the frontend portfolio app written in two frameworks.

The assets for testing are deployed to Github Pages, so the environment `BASE_URL` will be a common path to all repos for the account, where '/' is the main portfolio page for the account. 

Since portfolio is written in two languages, the `HOME_URL` will be `/` for the main deployment and `/$REPO_NAME` for the alternative framework versions. 

Testing is happening on root `USER.github.io`, and repo pages on `USER.github.io/REPO_NAME`.
