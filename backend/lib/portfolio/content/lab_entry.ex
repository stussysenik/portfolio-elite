defmodule Portfolio.Content.LabEntry do
  use Ecto.Schema
  import Ecto.Changeset

  @statuses ~w(stable beta experimental archived)a

  schema "lab_entries" do
    field :title, :string
    field :slug, :string
    field :description, :string
    field :status, Ecto.Enum, values: @statuses
    field :date, :string
    field :source_url, :string
    field :entry_point, :string
    field :fallback_image, :string
    field :tags, {:array, :string}, default: []
    field :memory_budget, :integer
    field :required_features, {:array, :string}, default: []
    field :order, :integer, default: 0
    field :visible, :boolean, default: true

    timestamps()
  end

  def changeset(entry, attrs) do
    entry
    |> cast(attrs, [
      :title, :slug, :description, :status, :date,
      :source_url, :entry_point, :fallback_image, :tags,
      :memory_budget, :required_features, :order, :visible
    ])
    |> validate_required([:title, :slug])
    |> unique_constraint(:slug)
  end
end
