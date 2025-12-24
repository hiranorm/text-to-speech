# docker実行コマンド

## codeの中身は消えない
    $ sudo docker run --gpus-all -it --name=text_v1.0 --mount type=bind,src=`pwd`/src,dst=/code --network host -p 8888:8888 text:v1.0

### localhost:8888でjupyter labが立ち上がる。

## ビルドコマンド

    $ docker build ./ -t text:v1.0

## 学習

    $ python3 train.py --output_directory=outdir/jsssd --log_directory=logdir -c tacotron2_statedict.pt --warm_start

    $ python3 train.py --output_directory=outdir/jsut --log_directory=logdir -c tacotron2_statedict.pt --warm_start

    $ python3 train.py --output_directory=outdir/tsukuyomi --log_directory=logdir -c tacotron2_statedict.pt --warm_start


## tacotron2 導入

# NVIDIA/tacotron2のインストール
git clone https://github.com/NVIDIA/tacotron2.git
cd tacotron2
git submodule init
git submodule update


# Apexのインストール
git clone https://github.com/NVIDIA/apex
cd apex
pip install -v --disable-pip-version-check --no-cache-dir --global-option="--cpp_ext" --global-option="--cuda_ext" ./
cd ..

## パラメータ

hparams.pyに記入
batchsizeは32じゃないとメモリエラーなる。
epochは500で
