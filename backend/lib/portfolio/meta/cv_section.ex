defmodule Portfolio.Meta.CvSection do
  use Ecto.Schema
  import Ecto.Changeset

  schema "cv_sections" do
    field :name, :string
    field :type, :string
    field :order, :integer, default: 0

    timestamps()
  end

  def changeset(section, attrs) do
    section
    |> cast(attrs, [:name, :type, :order])
    |> validate_required([:name, :type])
  end
end
