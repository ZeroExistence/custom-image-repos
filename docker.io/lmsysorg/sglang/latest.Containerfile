FROM docker.io/lmsysorg/sglang:latest

RUN apt-get update \
&& apt-get install -y --no-install-recommends tini wget unzip \
&& rm -rf /var/lib/apt/lists/*

ENTRYPOINT ["/usr/bin/tini", "-g", "--"]