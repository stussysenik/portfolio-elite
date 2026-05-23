defmodule PortfolioWeb.Router do
  use PortfolioWeb, :router

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/api", PortfolioWeb do
    pipe_through :api

    get "/site-config", DataController, :site_config
    get "/cv", DataController, :cv
    get "/works", DataController, :works
    get "/blog", DataController, :blog
    get "/gallery", DataController, :gallery
    get "/labs", DataController, :labs
    get "/likes", DataController, :likes
    get "/talks", DataController, :talks
    get "/minor", DataController, :minor
    get "/academia", DataController, :academia
    get "/gifts", DataController, :gifts
    get "/hero", DataController, :hero
    get "/terminal", DataController, :terminal
    get "/os-config", DataController, :os_config
    get "/process-config", DataController, :process_config
    get "/nav", DataController, :nav
  end

  # Health check
  get "/health", PortfolioWeb.HealthController, :index
end
