defmodule Portfolio.Config.ProcessConfig do
  use Ecto.Schema
  import Ecto.Changeset

  schema "process_config" do
    field :phases, {:array, :map}, default: []
    field :visible, :boolean, default: true

    timestamps()
  end

  def changeset(config, attrs) do
    config
    |> cast(attrs, [:phases, :visible])
  end
end
