defmodule Poll.Layout do
  use Phoenix.Component

  def root(assigns) do
    ~H"""
    <!DOCTYPE html>
    <html lang="ja">
      <head>
        <meta charset="utf-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <meta name="csrf-token" content={Plug.CSRFProtection.get_csrf_token()} />
        <title>次の読書会</title>
        <style>
          body { font: 1.15rem/1.7 system-ui, sans-serif; margin: 8vh auto; max-width: 36rem; padding: 1rem; color: #292535; }
          h1 { line-height: 1.25; } button { background: #46336a; border: 0; border-radius: .45rem; color: white; cursor: pointer; font: inherit; padding: .55rem 1.3rem; }
          #votes { font-size: 1.7rem; font-weight: bold; }
        </style>
      </head>
      <body>
        {@inner_content}
        <script src="/phoenix/phoenix.min.js"></script>
        <script src="/live-view/phoenix_live_view.min.js"></script>
        <script>
          const csrf = document.querySelector('meta[name="csrf-token"]').content;
          const socket = new LiveView.LiveSocket("/live", Phoenix.Socket, {params: {_csrf_token: csrf}});
          socket.connect();
        </script>
      </body>
    </html>
    """
  end
end
