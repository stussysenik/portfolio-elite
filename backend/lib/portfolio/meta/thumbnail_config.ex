defmodule Portfolio.Meta.ThumbnailConfig do
  use Ecto.Schema
  import Ecto.Changeset

  @display_modes ~w(grid list carousel masonry)a

  schema "thumbnail_config" do
    field :section, :string
    field :display_mode, Ecto.Enum, values: @display_modes, default: :grid
    field :columns, :integer, default: 2
    field :show_preview, :boolean, default: true
    field :preview_on_hover, :boolean, default: true
    field :aspect_ratio, :string

    timestamps()
  end

  def changeset(config, attrs) do
    config
    |> cast(attrs, [
      :section, :display_mode, :columns,
      :show_preview, :preview_on_hover, :aspect_ratio
    ])
    |> validate_required([:section])
    |> unique_constraint(:section)
  end
end
