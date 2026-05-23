defmodule Portfolio.Media.PhotoCollection do
  use Ecto.Schema
  import Ecto.Changeset

  @layouts ~w(masonry grid filmstrip editorial)a

  schema "photo_collections" do
    field :slug, :string
    field :title, :string
    field :description, :string
    field :cover_asset_id, :integer
    field :asset_ids, {:array, :integer}, default: []
    field :layout, Ecto.Enum, values: @layouts, default: :masonry
    field :order, :integer, default: 0
    field :visible, :boolean, default: true

    timestamps()
  end

  def changeset(collection, attrs) do
    collection
    |> cast(attrs, [
      :slug, :title, :description, :cover_asset_id,
      :asset_ids, :layout, :order, :visible
    ])
    |> validate_required([:slug, :title])
    |> unique_constraint(:slug)
  end
end
