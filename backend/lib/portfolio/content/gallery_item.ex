defmodule Portfolio.Content.GalleryItem do
  use Ecto.Schema
  import Ecto.Changeset

  schema "gallery_items" do
    field :title, :string
    field :thumbnail_url, :string
    field :full_url, :string
    field :category, {:array, :string}, default: []
    field :year, :integer
    field :description, :string
    field :mux_playback_id, :string
    field :order, :integer, default: 0
    field :visible, :boolean, default: true

    timestamps()
  end

  def changeset(item, attrs) do
    item
    |> cast(attrs, [
      :title, :thumbnail_url, :full_url, :category,
      :year, :description, :mux_playback_id, :order, :visible
    ])
    |> validate_required([:title])
  end
end
