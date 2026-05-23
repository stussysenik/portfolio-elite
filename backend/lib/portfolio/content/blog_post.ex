defmodule Portfolio.Content.BlogPost do
  use Ecto.Schema
  import Ecto.Changeset

  schema "blog_posts" do
    field :title, :string
    field :slug, :string
    field :content, :string
    field :excerpt, :string
    field :tags, {:array, :string}, default: []
    field :published_at, :string
    field :cover_image, :string
    field :order, :integer, default: 0
    field :visible, :boolean, default: true

    timestamps()
  end

  def changeset(post, attrs) do
    post
    |> cast(attrs, [
      :title, :slug, :content, :excerpt, :tags,
      :published_at, :cover_image, :order, :visible
    ])
    |> validate_required([:title, :slug])
    |> unique_constraint(:slug)
  end
end
