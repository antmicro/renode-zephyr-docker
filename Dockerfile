FROM ghcr.io/zephyrproject-rtos/ci:main

USER root

RUN apt-get update -y && apt-get upgrade -y
RUN apt-get install -y libgtk-3-0 libwebkit2gtk-4.1-0

RUN wget -O renode.tar.gz https://builds.renode.io/renode-latest.linux-portable-dotnet.tar.gz
RUN mkdir renode
RUN tar -xzf renode.tar.gz -C renode --strip-components=1
RUN rm -rf /opt/renode && mv renode /opt/renode

ENV LIBGL_ALWAYS_SOFTWARE=true