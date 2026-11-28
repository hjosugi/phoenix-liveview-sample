import Config

if config_env() != :test do
  config :poll, Poll.Endpoint,
    http: [ip: {127, 0, 0, 1}, port: String.to_integer(System.get_env("PORT", "4000"))]
end
