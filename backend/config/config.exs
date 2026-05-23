import Config

config :portfolio, Portfolio.Repo,
  database: "portfolio_elite_dev",
  username: "postgres",
  password: "postgres",
  hostname: "localhost",
  pool_size: 10

config :portfolio, ecto_repos: [Portfolio.Repo]

config :phoenix, :json_library, Jason

config :logger, :console, format: "[$level] $message\n"

config :portfolio, PortfolioWeb.Endpoint,
  url: [host: "localhost"],
  render_errors: [
    formats: [json: PortfolioWeb.ErrorJSON],
    layout: false
  ],
  pubsub_server: Portfolio.PubSub,
  live_view: [signing_salt: "portfolio_live_salt"],
  secret_key_base: "dev_secret_key_base_change_in_prod_min_64_chars_" <> String.duplicate("a", 24),
  debug_errors: true,
  check_origin: false

import_config "#{config_env()}.exs"
