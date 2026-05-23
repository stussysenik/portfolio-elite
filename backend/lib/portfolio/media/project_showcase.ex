defmodule Portfolio.Media.ProjectShowcase do
  use Ecto.Schema
  import Ecto.Changeset

  @capture_types ~w(terminal-recording ios-simulator web-embed screen-recording photo-gallery mixed)a
  @layouts ~w(editorial grid filmstrip longform)a

  schema "project_showcases" do
    field :slug, :string
    field :title, :string
    field :tagline, :string
    field :description, :string
    field :github_url, :string
    field :live_url, :string
    field :languages, {:array, :string}, default: []
    field :categories, {:array, :string}, default: []
    field :year, :integer
    field :capture_type, Ecto.Enum, values: @capture_types
    field :media, {:array, :map}, default: []
    field :tier, :integer, default: 2
    field :layout, Ecto.Enum, values: @layouts, default: :grid
    field :order, :integer, default: 0
    field :visible, :boolean, default: true

    timestamps()
  end

  def changeset(showcase, attrs) do
    showcase
    |> cast(attrs, [
      :slug, :title, :tagline, :description, :github_url, :live_url,
      :languages, :categories, :year, :capture_type, :media,
      :tier, :layout, :order, :visible
    ])
    |> validate_required([:slug, :title])
    |> unique_constraint(:slug)
  end
end
