# game-template

SEAP の作品リポジトリの雛形です。
**ブラウザで遊べる版を公開する作品**と、**ダウンロードで配布する作品**のためのものです。
unityroom だけで公開している作品は、このリポジトリを作らなくてかまいません。作品一覧サイトに unityroom の URL を書けば足ります。

> この README は作品リポジトリを作ったあと、作品の説明に書き換えてかまいません。
> ただし「ブラウザ版の公開」と「Unity WebGL の設定」の節は、残しておくと後から見返せて便利です。

## 作品リポジトリの作り方

作者が自分で作ります（SEAP の GitHub Organization のメンバーなら誰でも作れます）。

1. このリポジトリの **Use this template → Create a new repository** で作る。
   - Owner: `Shinshu-Electronic-Arts-Production`（自分のアカウントではなく、こちらを選ぶ）
   - 名前: 自由（作品名など）。ブラウザ版の URL（`…github.io/<リポジトリ名>/`）になるので、英小文字・数字・ハイフンにして、後から変えない
     - `games` `tags` `authors` `about` `_astro` は作品一覧サイトのページとぶつかるので使えません（ブラウザ版の公開が止まります）
   - **Public** にする（Free プランの Org では、public でないと GitHub Pages が使えません）
2. ブラウザ版を公開するなら、作ったリポジトリの **Settings → Pages → Build and deployment → Source** を **GitHub Actions** にする。
   この設定は雛形からコピーされないので、リポジトリごとに必要です。
3. 共同制作者がいれば、**Settings → Collaborators and teams** でその人に **Write** を付ける。

作ったリポジトリでは、あなたが管理者（Admin）になります。リポジトリの削除や公開範囲の変更もできてしまうので、注意してください。
分からないことがあれば、幹部に相談してください。

ソースコードを公開したくない作品は、ソースを別の private リポジトリに置き、このリポジトリは配布と公開だけに使ってください。

## ブラウザ版の公開

ビルドしたファイルは **git にコミットしません**。GitHub の Web 画面で Release を作り、zip を添付するだけで公開されます。

1. ゲームを Web 向けにビルドする（Unity の場合は先に下の「Unity WebGL の設定」を確認）。
2. ビルドしたフォルダの **中身**（`index.html` と、それと同じ場所にあるファイル・フォルダ）をすべて選び、`web.zip` という名前で zip にする。
   - `index.html` が zip の直下に来るようにします。フォルダごと zip にしてしまった場合も自動で 1 階層下を見ますが、中身を選んで zip にするのが確実です。
3. リポジトリの **Releases → Draft a new release** を開く。
   - **Choose a tag** に `v1.0.0` などを入力して新しいタグを作る。
   - タイトルと説明を書く（更新内容など）。
   - `web.zip` をドラッグ＆ドロップで添付する。
4. **Publish release** を押す。

数分後に `https://shinshu-electronic-arts-production.github.io/<リポジトリ名>/` で遊べるようになります。
進み具合は **Actions** タブの `deploy-web` で確認できます（Release ごとに 2 回動きます。2 回目が実際の公開です）。失敗したときは、そこに理由が表示されます。

- 更新するときは、同じ手順で新しい Release（`v1.0.1` など）を作ります。URL は変わりません。
- **Set as a pre-release** にした Release は公開されません。お試し用に使えます。
- 展開後のサイズは **1 GB まで** です（GitHub Pages の上限）。
- Release を作り直さずに公開し直したいときは、**Actions → deploy-web → Run workflow** を使います。

## Unity WebGL の設定

GitHub Pages では、圧縮されたファイル用のヘッダー（`Content-Encoding`）を設定できません。
**Player Settings → Publishing Settings** を次のどちらかにしてください。

| 設定 | 値 |
|---|---|
| Compression Format | **Gzip**（推奨） |
| Decompression Fallback | **ON** |

または **Compression Format: Disabled**（ファイルは大きくなりますが確実です）。

**Brotli** + Decompression Fallback は、読み込みが遅いので避けてください。

### セーブデータ（localStorage）について

`shinshu-electronic-arts-production.github.io` の下にある作品はすべて同じオリジンなので、**localStorage は作品の間で共有されます**。

- Unity の `PlayerPrefs` や `Application.persistentDataPath` は URL のパスごとに分かれるので、通常は気にしなくてかまいません。
- JavaScript で直接 `localStorage` を使う場合は、キーに作品名を付けてください（例：`my-game:save`）。

## ダウンロード配布

1. ゲームをビルドし、プラットフォームごとに zip にする。名前は `<作品名>-<プラットフォーム>.zip` に揃えます。
   - 例：`xxx-windows.zip`、`xxx-mac.zip`
2. 「ブラウザ版の公開」と同じ手順で Release を作り、zip を添付する（ブラウザ版も公開するなら `web.zip` も一緒に添付します）。

Release に添付できるのは、1 ファイル 2 GiB までです。

## 作品一覧サイトへの登録

公開しただけでは作品一覧サイトに載りません。作品一覧サイトに登録してください（登録方法はサイトの「SEAP について」ページを参照）。

作品のページに書く URL は次のとおりです。

| 項目 | URL |
|---|---|
| `play`（ブラウザ版） | `https://shinshu-electronic-arts-production.github.io/<リポジトリ名>/` |
| `download`（ダウンロード） | `https://github.com/Shinshu-Electronic-Arts-Production/<リポジトリ名>/releases/latest` |
| `source`（ソースを公開する場合のみ） | `https://github.com/Shinshu-Electronic-Arts-Production/<リポジトリ名>` |
