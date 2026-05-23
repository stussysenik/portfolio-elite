defmodule Portfolio.Content.HeroCaseStudy do
  use Ecto.Schema
  import Ecto.Changeset

  schema "hero_case_studies" do
    field :title, :string
    field :role, :string
    field :time_to_ship, :string
    field :framework, :string
    field :problem, :string
    field :constraint, :string
    field :result, :string
    field :order, :integer, default: 0
    field :visible, :boolean, default: true

    timestamps()
  end

  def changeset(study, attrs) do
    study
    |> cast(attrs, [
      :title, :role, :time_to_ship, :framework,
      :problem, :constraint, :result, :order, :visible
    ])
    |> validate_required([:title])
  end
end
