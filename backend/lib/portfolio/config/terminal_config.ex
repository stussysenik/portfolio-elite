defmodule Portfolio.Config.TerminalConfig do
  use Ecto.Schema
  import Ecto.Changeset

  schema "terminal_config" do
    field :fortunes, {:array, :string}, default: []
    field :ascii_logo, :string
    field :neofetch_fields, {:array, :map}, default: []
    field :whoami_output, :string
    field :project_urls, {:array, :map}, default: []
    field :skills, {:array, :map}, default: []
    field :packages, {:array, :map}, default: []
    field :visible, :boolean, default: true

    timestamps()
  end

  def changeset(config, attrs) do
    config
    |> cast(attrs, [
      :fortunes, :ascii_logo, :neofetch_fields, :whoami_output,
      :project_urls, :skills, :packages, :visible
    ])
  end
end
