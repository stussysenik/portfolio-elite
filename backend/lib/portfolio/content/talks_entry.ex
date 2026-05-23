defmodule Portfolio.Content.TalksEntry do
  use Ecto.Schema
  import Ecto.Changeset

  @types ~w(talk interview)a

  schema "talks_entries" do
    field :entry_type, Ecto.Enum, values: @types
    field :title, :string
    field :year, :integer
    field :month, :integer
    field :description, :string
    field :links, {:array, :map}, default: []
    field :featured, :string
    field :category, :string
    field :order, :integer, default: 0
    field :visible, :boolean, default: true

    timestamps()
  end

  def changeset(entry, attrs) do
    entry
    |> cast(attrs, [
      :entry_type, :title, :year, :month, :description,
      :links, :featured, :category, :order, :visible
    ])
    |> validate_required([:entry_type, :title])
  end
end
