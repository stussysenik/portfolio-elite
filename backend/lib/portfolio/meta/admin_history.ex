defmodule Portfolio.Meta.AdminHistory do
  use Ecto.Schema
  import Ecto.Changeset

  schema "admin_history" do
    field :table_name, :string
    field :field, :string
    field :old_value, :string
    field :new_value, :string
    field :user, :string
    field :timestamp, :utc_datetime

    timestamps()
  end

  def changeset(entry, attrs) do
    entry
    |> cast(attrs, [:table_name, :field, :old_value, :new_value, :user, :timestamp])
    |> validate_required([:table_name, :field])
  end
end
