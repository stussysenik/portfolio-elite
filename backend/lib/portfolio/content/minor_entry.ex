defmodule Portfolio.Content.MinorEntry do
  use Ecto.Schema
  import Ecto.Changeset

  schema "minor_entries" do
    field :category, :string
    field :text, :string
    field :year, :integer
    field :note, :string
    field :order, :integer, default: 0
    field :visible, :boolean, default: true

    timestamps()
  end

  def changeset(entry, attrs) do
    entry
    |> cast(attrs, [:category, :text, :year, :note, :order, :visible])
    |> validate_required([:category, :text])
  end
end
