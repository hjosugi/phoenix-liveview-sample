defmodule Poll.Endpoint do
  use Phoenix.Endpoint, otp_app: :poll

  @session [store: :cookie, key: "_poll", signing_salt: "poll-dev-session"]
  socket("/live", Phoenix.LiveView.Socket, websocket: [connect_info: [session: @session]])

  plug(Plug.Static, at: "/phoenix", from: {:phoenix, "priv/static"}, only: ["phoenix.min.js"])

  plug(Plug.Static,
    at: "/live-view",
    from: {:phoenix_live_view, "priv/static"},
    only: ["phoenix_live_view.min.js"]
  )

  plug(Plug.Session, @session)
  plug(Poll.Router)
end
