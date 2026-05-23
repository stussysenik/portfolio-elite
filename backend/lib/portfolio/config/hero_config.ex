defmodule Portfolio.Config.HeroConfig do
  use Ecto.Schema
  import Ecto.Changeset

  schema "hero_config" do
    field :show_velocity, :boolean, default: false
    field :show_ascii_donut, :boolean, default: true
    field :show_ascii_wave, :boolean, default: false
    field :show_pixel_art, :boolean, default: false
    field :layout, :string
    field :accent_color, :string
    field :hero_name_size, :float
    field :hero_name_weight, :integer
    field :hero_name_letter_spacing, :float
    field :hero_name_line_height, :float
    field :hero_name_text_wrap, :string
    field :archived, :boolean, default: false

    timestamps()
  end

  def changeset(config, attrs) do
    config
    |> cast(attrs, [
      :show_velocity, :show_ascii_donut, :show_ascii_wave, :show_pixel_art,
      :layout, :accent_color, :hero_name_size, :hero_name_weight,
      :hero_name_letter_spacing, :hero_name_line_height,
      :hero_name_text_wrap, :archived
    ])
  end
end
