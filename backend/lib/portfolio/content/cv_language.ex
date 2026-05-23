defmodule Portfolio.Content.CvLanguage do
  use Ecto.Schema
  import Ecto.Changeset

  schema "cv_languages" do
    field :name, :string
    field :level, :string
    field :order, :integer, default: 0

    timestamps()
  end

  def changeset(lang, attrs) do
    lang
    |> cast(attrs, [:name, :level, :order])
    |> validate_required([:name])
  end
end
