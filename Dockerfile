# ponytail: pinned by digest; bump tag+digest on Node security releases
FROM node:24.24.0-bookworm-slim@sha256:115c0283a4266dd3efe6c0cd3841738842d8fd66fb8b4fd2eebbaee2ff7d27b8

LABEL Name="tthol Line機器人"
LABEL description="非官方，純玩家興趣而寫的機器人"
LABEL version="1.0.0"
LABEL maintainer="hanshino@github"

WORKDIR /application

COPY package.json ./
COPY yarn.lock ./

# better-sqlite3 ships prebuilt binaries; yarn v1 would otherwise run node-gyp because of binding.gyp
RUN yarn install --frozen-lockfile --production --ignore-scripts

ENV NODE_ENV=production

COPY . .

CMD [ "yarn", "start" ]

EXPOSE 5000
