import Config

config :portfolio, PortfolioWeb.Endpoint,
  http: [port: 4000],
  server: true

config :portfolio, Portfolio.Repo,
  show_sensitive_data_on_connection_error: true

config :phoenix, :plug_init_mode, :runtime

config :phoenix, :stacktrace_depth, 20
