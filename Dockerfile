FROM python:3.12-slim-bookworm

ENV DEBIAN_FRONTEND=noninteractive \
    SHELL=/bin/bash \
    LANG=C.UTF-8 \
    PIP_NO_CACHE_DIR=1

# Full root inside the container (Render runs containers as root by default)
RUN apt-get update && apt-get install -y --no-install-recommends \
      sudo git curl wget unzip zip nano vim-tiny htop procps \
      net-tools iputils-ping dnsutils openssh-client \
      build-essential ca-certificates bash-completion tmux \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Full JupyterLab stack: kernels, terminals, widgets, classic notebook
RUN pip install --upgrade pip && pip install \
      jupyterlab notebook ipykernel ipywidgets \
      pandas numpy matplotlib seaborn requests \
      beautifulsoup4 pillow scipy scikit-learn \
 && python -m ipykernel install --name python3 --display-name "Python 3" --sys-prefix

RUN mkdir -p /root/work /root/.jupyter
COPY jupyter_server_config.py /root/.jupyter/jupyter_server_config.py
COPY welcome.md /root/work/README.md
COPY start.sh /usr/local/bin/start-jupyter
RUN chmod +x /usr/local/bin/start-jupyter \
 && echo 'cd /root/work 2>/dev/null' >> /root/.bashrc

WORKDIR /root/work
EXPOSE 10000
ENTRYPOINT ["/usr/local/bin/start-jupyter"]
