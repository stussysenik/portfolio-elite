defmodule Portfolio.Meta.Page do
  use Ecto.Schema
  import Ecto.Changeset

  schema "pages" do
    field :page_id, :string
    field :label, :string
    field :route, :string
    field :nav_label, :string
    field :nav_order, :integer, default: 0
    field :nav_visible, :boolean, default: true
    field :visible, :boolean, default: true
    field :archived, :boolean, default: false
    field :sections, {:array, :map}, default: []
    field :theme_overrides, :map, default: %{}
    field :meta, :map, default: %{}

    timestamps()
  end

  def changeset(page, attrs) do
    page
    |> cast(attrs, [
      :page_id, :label, :route, :nav_label, :nav_order,
      :nav_visible, :visible, :archived, :sections,
      :theme_overrides, :meta
    ])
    |> validate_required([:page_id, :label, :route])
    |> unique_constraint(:page_id)
  end
end
