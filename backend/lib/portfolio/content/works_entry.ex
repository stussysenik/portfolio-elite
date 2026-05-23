defmodule Portfolio.Content.WorksEntry do
  use Ecto.Schema
  import Ecto.Changeset

  schema "works_entries" do
    field :title, :string
    field :url, :string
    field :link_label, :string
    field :category, :string
    field :description, :string
    field :tools, {:array, :string}, default: []
    field :year, :integer
    field :month, :integer
    field :featured, :string
    field :preview, :string
    field :preview_mode, :string
    field :video_preview, :string
    field :viewport, :float
    field :cam, :string
    field :object_position, :string
    field :focal_x, :float
    field :focal_y, :float
    field :zoom, :float
    field :accent_color, :string
    field :http_color, :string
    field :secondary_highlight, :string
    field :badge_style, :string
    field :impact_metrics, {:array, :map}, default: []
    field :mux_playback_id, :string
    field :order, :integer, default: 0
    field :visible, :boolean, default: true

    timestamps()
  end

  def changeset(entry, attrs) do
    entry
    |> cast(attrs, [
      :title, :url, :link_label, :category, :description, :tools,
      :year, :month, :featured, :preview, :preview_mode, :video_preview,
      :viewport, :cam, :object_position, :focal_x, :focal_y, :zoom,
      :accent_color, :http_color, :secondary_highlight, :badge_style,
      :impact_metrics, :mux_playback_id, :order, :visible
    ])
    |> validate_required([:title, :url])
  end
end
