FROM nvcr.io/nvidia/tritonserver:25.09-vllm-python-py3

RUN apt-get update \
&& apt-get install -y --no-install-recommends tini wget unzip \
&& rm -rf /var/lib/apt/lists/*

ENTRYPOINT ["/usr/bin/tini", "-g", "--"]