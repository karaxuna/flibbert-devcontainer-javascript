# Base build image
FROM node:21

# Install porffor to compile js to wasm
# made a fork to add flibbert was bindings
RUN npm i karaxuna/porffor#69c7c211f1c5922020ec2c4f590b3d76e4e62e3a -g

# Install inotify-tools for inotifywait
RUN apt-get update && apt-get install -y inotify-tools curl xz-utils

# Set up the working directory
WORKDIR /usr/src/app

# Copy files
COPY sync-watch.sh /usr/local/bin/sync-watch.sh
RUN chmod a+x /usr/local/bin/sync-watch.sh
COPY ./src src/
