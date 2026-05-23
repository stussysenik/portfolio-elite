defmodule Portfolio.Config.Theme do
  use Ecto.Schema
  import Ecto.Changeset

  @types ~w(light dark)a

  schema "themes" do
    field :theme_id, :string
    field :label, :string
    field :type, Ecto.Enum, values: @types
    field :colors, :map, default: %{}
    field :fonts, :map, default: %{}
    field :spacing, :map, default: %{}
    field :borders, :map, default: %{}
    field :is_built_in, :boolean, default: false
    field :is_default, :boolean, default: false

    timestamps()
  end

  def changeset(theme, attrs) do
    theme
    |> cast(attrs, [
      :theme_id, :label, :type, :colors, :fonts,
      :spacing, :borders, :is_built_in, :is_default
    ])
    |> validate_required([:theme_id, :label, :type])
    |> unique_constraint(:theme_id)
  end
end
