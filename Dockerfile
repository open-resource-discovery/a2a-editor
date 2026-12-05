FROM node:26.14.0-alpine@sha256:454d0b047f8c94058fee4e5c4c05c6ff84eb61989321c334cbb6f343f295a9eb AS build
WORKDIR /app
COPY package.json package-lock.json .npmrc ./
RUN npm install --global --ignore-scripts npm@11.20.0 && npm ci --ignore-scripts
COPY . .
RUN npm run build:standalone

FROM nginx:alpine@sha256:fb4658584bd9a916ffb6f6e365f97c25cfdb2923801f551ea08356e695f14ff7
COPY --from=build /app/dist-standalone /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
