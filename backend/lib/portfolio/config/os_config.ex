defmodule Portfolio.Config.OsConfig do
  use Ecto.Schema
  import Ecto.Changeset

  schema "os_config" do
    field :icons, {:array, :map}, default: []
    field :initial_windows, {:array, :map}, default: []
    field :desktop_color, :string
    field :visible, :boolean, default: true

    timestamps()
  end

  def changeset(config, attrs) do
    config
    |> cast(attrs, [:icons, :initial_windows, :desktop_color, :visible])
  end
end
