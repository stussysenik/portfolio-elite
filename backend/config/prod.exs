import Config

database_url =
  System.get_env("DATABASE_URL") ||
    raise "DATABASE_URL is required"

config :portfolio, Portfolio.Repo,
  url: database_url,
  pool_size: String.to_integer(System.get_env("POOL_SIZE") || "10")

config :portfolio, PortfolioWeb.Endpoint,
  http: [port: String.to_integer(System.get_env("PORT") || "4000")],
  url: [host: System.get_env("HOST") || "example.com", port: 443],
  secret_key_base: System.get_env("SECRET_KEY_BASE"),
  server: true

config :phoenix, :serve_endpoints, true
