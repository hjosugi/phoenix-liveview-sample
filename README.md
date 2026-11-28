# Phoenix LiveView の投票画面

ブラウザのクリックがサーバーの LiveView に届き、票数の更新だけが画面に返る様子を試せます。クライアントは Phoenix と LiveView 同梱の JavaScript を使います。

## 起動

Nix の flakes を有効にした環境で、このディレクトリから実行します。初回はツールや依存パッケージをダウンロードします。

```sh
nix develop
task setup
task run
```

[投票画面](http://127.0.0.1:4000/)を開き、「1票入れる」を押すと `0 票` が `1 票` に変わります。再読み込みすると新しい接続が始まり、0票に戻ります。別ポートは `PORT=4001 task run`。終了は Ctrl+C を2回押します。

## 動作確認

```sh
nix develop -c task test
```

上のコマンドは `task setup` の後で実行します。[票数の更新](lib/vote_live.ex) · [ブラウザの接続](lib/layout.ex) · [ルーティング](lib/router.ex) · [LiveView 公式](https://hexdocs.pm/phoenix_live_view/Phoenix.LiveView.html)
