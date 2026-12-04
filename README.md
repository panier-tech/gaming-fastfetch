# Gaming Fastfetch

fastfetchのロゴを3D回転させながら、虹色に光らせるシェルスクリプトです。

fastfetch 2.71.0以降で追加されたロゴの回転機能を利用し、HSV色空間によるカラーアニメーションを組み合わせています。

## Requirements

- Bash
- fastfetch 2.71.0 or later
- awk
- seq
- sleep
- ANSIエスケープシーケンスに対応したターミナル

## Usage

```bash
git clone https://github.com/panier-tech/gaming-fastfetch.git
cd gaming-fastfetch

chmod +x fastfetch-gaming.sh
./fastfetch-gaming.sh
```

fastfetchのオプションもそのまま渡せます。

```bash
./fastfetch-gaming.sh --config myconfig.json
```

使用するfastfetchの実行ファイルは、`FASTFETCH` 環境変数で変更できます。

```bash
FASTFETCH=/path/to/fastfetch ./fastfetch-gaming.sh
```

## Scripts

| Script | Description |
|---|---|
| `fastfetch-gaming-basic.sh` | 基本的なアニメーションを実装した初期版 |
| `fastfetch-gaming.sh` | 描画方法や画面復旧処理などを改善した完成版 |

## How it works

- fastfetchの3Dロゴ回転機能を利用
- HSV色空間からRGBカラーコードを生成
- 色相を変化させて虹色のアニメーションを実現
- 代替画面バッファと同期出力モードによる描画
- 終了時にターミナルの表示状態を復旧

## Article

実装の詳しい解説の以下の記事を参照。

https://ceesta.net/articles/gaming-fastfetch/

## License

MIT License
