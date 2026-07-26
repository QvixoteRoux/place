FROM node:18-bullseye
LABEL maintainer="applebetas@dynastic.co"

# Create app directory
WORKDIR /usr/src/app

# Copy over package.json (and package-lock.json, if applicable)
COPY package*.json yarn.lock ./

# Install app dependencies
RUN yarn install

# Bundle app source
COPY . .

# Build browser JavaScript
RUN mkdir -p public/js/build && \
    for f in client/js/*.js; do \
      ./node_modules/.bin/babel "$f" \
      --presets es2015,es2016,es2017 \
      -o "public/js/build/$(basename "$f")"; \
    done

EXPOSE 3000
CMD [ "yarn", "start" ]
