FROM nvcr.io/nvidia/pytorch:25.09-py3

RUN apt-get update \
&& apt-get install -y --no-install-recommends tini wget unzip \
&& rm -rf /var/lib/apt/lists/*

ENTRYPOINT ["/usr/bin/tini", "-g", "--"]