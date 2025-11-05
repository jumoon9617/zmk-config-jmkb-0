# zmk-config-jmkb-0

## 概要
xiao nRF 524840を使った自作キーボード第1弾

## 目標
- [x] キーマップとキー配置を設定する
- [x] zmkのローカルビルド環境を用意する
- [x] ファームウェアの作成
- [x] ファームウェアのビルド、書き込み
- [x] テスト環境で有線、無線の接続確認
- [x] 実機のはんだ付けなどの準備
- [x] 実機での動作確認

## ディレクトリ構造
```
.
├── config
│   └── boards
│       └── shields
│           └── jmkb
│               ├── jmkb_left.conf
│               ├── jmkb_left.overlay
│               ├── jmkb_right.conf
│               ├── jmkb_right.overlay
│               ├── jmkb.dtsi
│               ├── jmkb.keymap
│               ├── jmkb.zmk.yml
│               ├── Kconfig.defconfig
│               └── Kconfig.shield
└── Makefile
```

## Makefileで管理されるコマンド
### 一覧
| コマンド                                             | 処理                                              | 
| ---------------------------------------------------- | ------------------------------------------------- | 
| make build container_name=<ビルド用コンテナ名>       | zmk/app/build内にファームウェアをビルド           | 
| make build-reset container_name=<ビルド用コンテナ名> | zmk/app/build内にリセット用ファームウェアをビルド | 
| make clean container_name=<ビルド用コンテナ名>       | zmk/app/buildを削除                               | 

### 実行環境について
* zmkのビルドコンテナが構築、起動済みであること
* コマンドはMakefileが直下にある状態で実行すること

## 参考URL
* [zmkのビルド環境をローカルで構築](https://zmk.dev/docs/development/local-toolchain/setup#prerequisites)
* [独自キーボードをzmkに対応させる](https://gist.github.com/ypsilon-takai/8bd301e2b11f828b7f3ce34cbbd7957f)
* [分割キーボードのリセットファームウェアのビルドと使用方法](https://zmk.dev/docs/troubleshooting/connection-issues#split-keyboard-parts-unable-to-pair)

## 更新内容

### 2025/10/24
* プロジェクトリポジトリ準備
* ブレッドボードでのテスト環境で試運転

### 2025/11/06
* 右側のキーマップの列が反対になっていたので修正
* 左右のBT接続のテスト
* リセットファームウェアのビルドコマンドの追加
