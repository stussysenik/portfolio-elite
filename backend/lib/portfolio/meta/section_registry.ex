defmodule Portfolio.Meta.SectionRegistry do
  use Ecto.Schema
  import Ecto.Changeset

  @animation_bgs ~w(none conway kanagawa balatro)a
  @view_modes ~w(grid case-study minimal-list pixel-universe)a

  schema "section_registry" do
    field :section_id, :string
    field :label, :string
    field :route, :string
    field :order, :integer, default: 0
    field :visible, :boolean, default: true
    field :admin_visible, :boolean, default: true
    field :view_mode, :string
    field :animation_bg, Ecto.Enum, values: @animation_bgs, default: :none
    field :animation_speed, :float, default: 1.0
    field :animation_opacity, :float, default: 1.0
    field :immune, :boolean, default: false
    field :cell_span, :integer
    field :cell_aspect, :string
    field :preview_type, :string
    field :data_table, :string
    field :accent_color, :string

    timestamps()
  end

  def changeset(section, attrs) do
    section
    |> cast(attrs, [
      :section_id, :label, :route, :order, :visible, :admin_visible,
      :view_mode, :animation_bg, :animation_speed, :animation_opacity,
      :immune, :cell_span, :cell_aspect, :preview_type,
      :data_table, :accent_color
    ])
    |> validate_required([:section_id, :label])
    |> unique_constraint(:section_id)
  end
end
