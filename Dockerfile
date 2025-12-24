FROM nvidia/cuda:11.3.0-devel-ubuntu18.04

ENV TZ=Asia/Tokyo
RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone

RUN apt update && apt install -y \
    sudo \
    unzip \
    git \
    cmake \
    build-essential \
    libssl-dev \
    libffi-dev \
    python3-dev \
    python3-pip \
    mecab \
    libmecab-dev \
    mecab-ipadic-utf8 \
    rustc \
    language-pack-ja-base \
    language-pack-ja \
    locales \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

RUN locale-gen ja_JP.UTF-8
ENV LANG "ja_JP.UTF-8"

COPY requirements.txt /

# ENV PATH $PATH:$HOME/.local/bin

RUN python3 -m pip install -U pip setuptools && \
    python3 -m pip install torch==1.10.0+cu113 torchvision==0.11.1+cu113 torchaudio==0.10.0+cu113 -f https://download.pytorch.org/whl/cu113/torch_stable.html && \
    python3 -m pip install -r requirements.txt

