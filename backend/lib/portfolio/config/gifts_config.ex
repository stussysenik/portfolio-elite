defmodule Portfolio.Config.GiftsConfig do
  use Ecto.Schema
  import Ecto.Changeset

  schema "gifts_config" do
    field :title, :string
    field :manifesto, :string
    field :call_to_action, :string
    field :contact_email, :string
    field :visible, :boolean, default: true

    timestamps()
  end

  def changeset(config, attrs) do
    config
    |> cast(attrs, [:title, :manifesto, :call_to_action, :contact_email, :visible])
  end
end
