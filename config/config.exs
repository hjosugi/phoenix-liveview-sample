import Config

config :logger, level: :info

config :poll, Poll.Endpoint,
  adapter: Bandit.PhoenixAdapter,
  http: [ip: {127, 0, 0, 1}, port: 4000],
  url: [host: "localhost"],
  check_origin: :conn,
  pubsub_server: Poll.PubSub,
  live_view: [signing_salt: "poll-live-dev"],
  secret_key_base: String.duplicate("sample-local-key-", 4)
