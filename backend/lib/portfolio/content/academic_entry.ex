defmodule Portfolio.Content.AcademicEntry do
  use Ecto.Schema
  import Ecto.Changeset

  schema "academic_entries" do
    field :title, :string
    field :authors, :string
    field :venue, :string
    field :year, :integer
    field :description, :string
    field :thumbnail_url, :string
    field :paper_url, :string
    field :code_url, :string
    field :demo_url, :string
    field :mux_playback_id, :string
    field :order, :integer, default: 0
    field :visible, :boolean, default: true

    timestamps()
  end

  def changeset(entry, attrs) do
    entry
    |> cast(attrs, [
      :title, :authors, :venue, :year, :description,
      :thumbnail_url, :paper_url, :code_url, :demo_url,
      :mux_playback_id, :order, :visible
    ])
    |> validate_required([:title])
  end
end
