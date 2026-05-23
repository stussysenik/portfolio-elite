defmodule Portfolio.Config.SiteConfig do
  use Ecto.Schema
  import Ecto.Changeset

  @modes ~w(one-page multi-page reader disabled)a
  @nav_modes ~w(sidebar drawer hybrid)a

  schema "site_config" do
    field :mode, Ecto.Enum, values: @modes, default: :"multi-page"
    field :section_order, {:array, :string}, default: []
    field :parallax_speed, :float, default: 0.0
    field :reader_mode_route, :string
    field :footer_edition, :string
    field :footer_year, :string
    field :nav_mode, Ecto.Enum, values: @nav_modes, default: :sidebar
    field :hero_visual, :string

    timestamps()
  end

  def changeset(config, attrs) do
    config
    |> cast(attrs, [
      :mode, :section_order, :parallax_speed, :reader_mode_route,
      :footer_edition, :footer_year, :nav_mode, :hero_visual
    ])
  end
end
