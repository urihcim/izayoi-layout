# 十六夜配列

月配列系の前置シフトと、拗音キーによる後置シフトを組み合わせたかな配列。
青空文庫などのコーパスに対する運指コストを評価し、焼きなまし法で配置を決めている。

Windows では AutoHotkey v2 のスクリプトで使える。配列はまだ調整中で、今後も配置が変わることがある。

## 特徴

- **逐次打鍵だけ**: 同時打鍵は使わない
- **前置シフト**: `D` / `K` を先に押してから、次のキーでシフト面の文字を出す
  - 異手シフト（`D`＋右手、`K`＋左手）: シフト面の文字
  - 同手シフト（`D`＋左手、`K`＋右手）: 濁音・半濁音。清音と同じキーで出す（ぱ行は ま行、ゔ は う と同じキー）
  - 単独打鍵（`D` / `K` ＋スペース・Enter など）: 句読点
- **拗音**: い段の文字＋小書きの ゃ ゅ ょ で打つ（き＋ゃ＝きゃ）。ゃ ゅ ょ は通常面にあり、シフト面にある い段の文字も、ゃ ゅ ょ の直前ではシフトを省略して 2 打で打てる
- **後置シフト**: 文字の直後に ゃ ゅ ょ を打つと、直前の文字と合わせて外来音・古語・記号に置き換わる（て＋ゃ＝てぃ、は＋ゃ＝「）
- **キー**: US 配列の 31 キー（英字部分の 30 キー＋`'`）。`[` `]` と数字キーは IME にそのまま渡す（`[` `]` で 「 」 を打てる）

## 配列

各キーの上がかな、下がキー（US 配列の位置）。空欄は割り当てなし。

<!-- chart:begin (uv run izayoi chart layout/izayoi.toml -o README.md) -->

#### 通常面

| | | | | | | | | | | | |
| --- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| 上段 | ゃ<br><sub>Q</sub> | の<br><sub>W</sub> | に<br><sub>E</sub> | ょ<br><sub>R</sub> | ゅ<br><sub>T</sub> | つ<br><sub>Y</sub> | う<br><sub>U</sub> | な<br><sub>I</sub> | こ<br><sub>O</sub> | も<br><sub>P</sub> |  |
| 中段 | っ<br><sub>A</sub> | い<br><sub>S</sub> | 前置<br><sub>D</sub> | か<br><sub>F</sub> | て<br><sub>G</sub> | た<br><sub>H</sub> | ん<br><sub>J</sub> | 前置<br><sub>K</sub> | し<br><sub>L</sub> | は<br><sub>;</sub> | り<br><sub>'</sub> |
| 下段 | ー<br><sub>Z</sub> | れ<br><sub>X</sub> | を<br><sub>C</sub> | と<br><sub>V</sub> | ま<br><sub>B</sub> | く<br><sub>N</sub> | る<br><sub>M</sub> | あ<br><sub>,</sub> | す<br><sub>.</sub> | さ<br><sub>/</sub> |  |

#### D 面

| | | | | | | | | | | | |
| --- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| 上段 | ／<br><sub>Q</sub> | び<br><sub>W</sub> | ぺ<br><sub>E</sub> | ぞ<br><sub>R</sub> | ぼ<br><sub>T</sub> | ぅ<br><sub>Y</sub> | ゆ<br><sub>U</sub> | ち<br><sub>I</sub> | ろ<br><sub>O</sub> | ぁ<br><sub>P</sub> |  |
| 中段 | べ<br><sub>A</sub> | ぶ<br><sub>S</sub> | ぜ<br><sub>D</sub> | が<br><sub>F</sub> | で<br><sub>G</sub> | わ<br><sub>H</sub> | き<br><sub>J</sub> | け<br><sub>K</sub> | ら<br><sub>L</sub> | ぇ<br><sub>;</sub> | ・<br><sub>'</sub> |
| 下段 | －<br><sub>Z</sub> | ぴ<br><sub>X</sub> | ゐ<br><sub>C</sub> | ど<br><sub>V</sub> | ぱ<br><sub>B</sub> | や<br><sub>N</sub> | む<br><sub>M</sub> | ね<br><sub>,</sub> | ぃ<br><sub>.</sub> | ぉ<br><sub>/</sub> |  |

#### K 面

| | | | | | | | | | | | |
| --- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| 上段 | ？<br><sub>Q</sub> | ひ<br><sub>W</sub> | め<br><sub>E</sub> | そ<br><sub>R</sub> | ほ<br><sub>T</sub> | づ<br><sub>Y</sub> | ゔ<br><sub>U</sub> | ぢ<br><sub>I</sub> | ご<br><sub>O</sub> | ぽ<br><sub>P</sub> |  |
| 中段 | へ<br><sub>A</sub> | ふ<br><sub>S</sub> | せ<br><sub>D</sub> | お<br><sub>F</sub> | え<br><sub>G</sub> | だ<br><sub>H</sub> | ぎ<br><sub>J</sub> | げ<br><sub>K</sub> | じ<br><sub>L</sub> | ば<br><sub>;</sub> | ※<br><sub>'</sub> |
| 下段 | ！<br><sub>Z</sub> | み<br><sub>X</sub> | ～<br><sub>C</sub> | よ<br><sub>V</sub> | ぬ<br><sub>B</sub> | ぐ<br><sub>N</sub> | ぷ<br><sub>M</sub> | ゑ<br><sub>,</sub> | ず<br><sub>.</sub> | ざ<br><sub>/</sub> |  |

単独打鍵（前置シフトのキー＋スペース・Enter など）: `D` → 。 ／ `K` → 、

#### 後置シフト（外来音・古語）

| 直前の文字 | ＋ゃ | ＋ょ | ＋ゅ |
| :---: | :---: | :---: | :---: |
| て | てぃ | ちぇ |  |
| で | でぃ | ぢぇ |  |
| と | つぃ | つぇ | とぅ |
| ど | づぃ | づぇ | どぅ |
| か | うぃ | うぇ |  |
| お | うぃ | うぇ |  |
| へ | ふぃ | ふぇ | ふぃ |
| べ | ゔぃ | ゔぇ | ゔぃ |
| う | いぇ | うぉ | ゎ |
| す | すぃ | しぇ |  |
| ず | ずぃ | じぇ |  |
| ふ | ふぁ | ふぉ | ふゅ |
| つ | つぁ | つぉ | ゛ |
| く | くぁ | くぉ | くゎ |
| ぐ | ぐぁ | ぐぉ | ぐゎ |
| ゔ | ゔぁ | ゔぉ |  |
| げ | ゃ | ょ | ゅ |

#### 後置シフト（記号）

| 直前の文字 | ＋ゃ | ＋ょ | ＋ゅ |
| :---: | :---: | :---: | :---: |
| こ | くぃ | くぇ | ヵ |
| ご | ぐぃ | ぐぇ | ヶ |
| を | ‥‥ | …… | ― |
| づ | ； | ’ | ゜ |
| も | 『 | 』 |  |
| ぽ | 〔 | 〕 |  |
| た | ← | → | ⇒ |
| だ | ↑ | ↓ | ⇔ |
| は | 「 | 」 |  |
| ば | 【 | 】 |  |
| る | ○ | ● | ◎ |
| ぷ | ☆ | ★ |  |
| あ | □ | ■ | × |
| ゑ | ◇ | ◆ |  |
| さ | △ | ▲ |  |
| ざ | ▽ | ▼ |  |

<!-- chart:end -->

- シフト面にある文字は、後置シフトの直前でもシフトを省略できる。たとえば ふ（`K`→`S`）＋ゃ の ふぁ は、`S`→`Q` の 2 打で打てる（同じキーの通常面の文字にその規則がないとき）。
- げ＋ゃ／ょ／ゅ は小書きの ゃ ょ ゅ だけを出す。規則のある文字の直後に小書きをそのまま打ちたいときに使う（て の後に ゃ を打つと てぃ になるので、「てゃ」は て・げ・ゃ と打つ）。
- （ ） ① などほかの記号は、IME の変換や数字キーで打つ。

## 使い方（Windows）

1. [AutoHotkey v2](https://www.autohotkey.com/) をインストールする。
2. [`dist/izayoi.ahk`](dist/izayoi.ahk) をダウンロードする（ファイルのページの「Download raw file」）。
3. `izayoi.ahk` をダブルクリックして起動する。IME が ON でかな入力のときだけ有効になり、英数入力（Shift 単独などで切り替えたとき）や IME OFF のときはキーをそのまま通す。

ログオン時に起動するには、`izayoi.ahk` のショートカットをスタートアップフォルダー（エクスプローラーのアドレス欄に `shell:startup` と入力すると開く）に置く。

### Microsoft IME の設定

Microsoft IME では、設定の「Microsoft IME → 全般 → 以前のバージョンの Microsoft IME を使う」をオンにする。
新しい Microsoft IME では、確定後に Ctrl+A → BackSpace で中身を全部消すなどすると、以後のかなが変換中にならず確定状態で入るようになり、別のウィンドウに切り替えるまで戻らない（スクリプトがかなを Unicode の文字として送るため）。

### 打ち方の注意

- `D` / `K` を押した時点で 。 / 、 が表示され、続けてかなのキーを押すと前置シフトの文字に置き換わる。スペースや Enter を続けたときは句読点のまま、そのキーは IME に渡す（変換が始まる）。
- ゔ はカタカナの ヴ で出す（ひらがなの ゔ は IME で変換できないため）。ゔぁ なども ヴぁ になる。
- 前置シフトや後置シフトの途中で BackSpace・カーソル移動・マウスのクリックなどを挟むと、シフトは取り消される。

### ほかのスクリプトから使う

ほかの AutoHotkey スクリプトに `#Include` して使うこともできる。有効にする条件は、`izayoiCondition` に関数を代入して差し替えられる。

```ahk
izayoiCondition := () => imeOn() and myKanaMode()
#Include izayoi.ahk
```

### ほかの OS

今は Windows（AutoHotkey）だけに対応している。Linux への対応は検討中（[設計仕様](docs/design.md) の「2.3 Linux（候補）」）。

## ドキュメント

- [要件](docs/requirements.md): 配列が満たすべきこと
- [設計仕様](docs/design.md): 実装方式、配列の評価・生成の方法、候補の比較
- [開発](docs/development.md): 配列の生成・評価ツールと、AutoHotkey スクリプトの生成

## ライセンス

[MIT License](LICENSE)。配列の定義、ツール、AutoHotkey スクリプトのすべてに適用する。
