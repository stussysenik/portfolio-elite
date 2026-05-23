defmodule Portfolio.Config.FeatureFlag do
  use Ecto.Schema
  import Ecto.Changeset

  schema "feature_flags" do
    field :key, :string
    field :enabled, :boolean, default: false
    field :category, :string

    timestamps()
  end

  def changeset(flag, attrs) do
    flag
    |> cast(attrs, [:key, :enabled, :category])
    |> validate_required([:key])
    |> unique_constraint(:key)
  end
end
