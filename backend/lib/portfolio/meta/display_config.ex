defmodule Portfolio.Meta.DisplayConfig do
  use Ecto.Schema
  import Ecto.Changeset

  @animation_bgs ~w(none conway kanagawa balatro)a
  @view_modes ~w(grid case-study minimal-list pixel-universe)a

  schema "display_config" do
    field :section, :string
    field :view_mode, :string
    field :animation_bg, Ecto.Enum, values: @animation_bgs, default: :none
    field :animation_speed, :float, default: 1.0
    field :animation_opacity, :float, default: 1.0
    field :immune, :boolean, default: false

    timestamps()
  end

  def changeset(config, attrs) do
    config
    |> cast(attrs, [
      :section, :view_mode, :animation_bg,
      :animation_speed, :animation_opacity, :immune
    ])
    |> validate_required([:section])
    |> unique_constraint(:section)
  end
end
