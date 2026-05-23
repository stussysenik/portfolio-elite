defmodule Portfolio.Content.CvEntry do
  use Ecto.Schema
  import Ecto.Changeset

  @types ~w(work education award publication project)a

  schema "cv_entries" do
    field :type, Ecto.Enum, values: @types
    field :title, :string
    field :organization, :string
    field :location, :string
    field :start_date, :string
    field :end_date, :string
    field :description, :string
    field :highlights, {:array, :string}, default: []
    field :tools, {:array, :string}, default: []
    field :collaborators, {:array, :string}, default: []
    field :url, :string
    field :order, :integer, default: 0
    field :visible, :boolean, default: true

    timestamps()
  end

  def changeset(entry, attrs) do
    entry
    |> cast(attrs, [
      :type, :title, :organization, :location, :start_date, :end_date,
      :description, :highlights, :tools, :collaborators, :url,
      :order, :visible
    ])
    |> validate_required([:type, :title])
  end
end
