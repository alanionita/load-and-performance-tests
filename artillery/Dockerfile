# ========================================
# STAGE-1: adds dependencies
# ========================================

FROM node:24.15.0-trixie-slim AS deps 

WORKDIR /home/node/artillery

COPY package.json ./
COPY package-lock.json ./

RUN --mount=type=cache,target=/root/.npm,sharing=locked \
    npm ci --legacy-peer-deps

# Playwright only install Chromium and external deps 
#    - Since we only require Web Core Vitals not cross-browser checks
RUN npx playwright install --with-deps chromium

RUN rm -rf ~/.npm && \
    rm -rf /tmp/* && \
    rm -rf /var/tmp/*

# ========================================
# STAGE-2: prepares test env
# ========================================

FROM deps AS artillery

WORKDIR /app

ENV PATH=/home/node/artillery/node_modules/.bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

ENV NODE_PATH=/home/node/artillery/node_modules

ENTRYPOINT ["/home/node/artillery/node_modules/.bin/artillery"]