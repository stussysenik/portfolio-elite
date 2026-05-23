defmodule Portfolio.Content.LikesCategory do
  use Ecto.Schema
  import Ecto.Changeset

  schema "likes_categories" do
    field :title, :string
    field :items, {:array, :string}, default: []
    field :order, :integer, default: 0
    field :visible, :boolean, default: true

    timestamps()
  end

  def changeset(category, attrs) do
    category
    |> cast(attrs, [:title, :items, :order, :visible])
    |> validate_required([:title])
  end
end
