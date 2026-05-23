defmodule Portfolio.Media.MediaAsset do
  use Ecto.Schema
  import Ecto.Changeset

  @types ~w(photo video gif lottie embed)a
  @color_profiles ~w(srgb display-p3 adobe-rgb prophoto-rgb)a
  @device_frames ~w(ios terminal browser none)a

  schema "media_assets" do
    field :asset_type, Ecto.Enum, values: @types
    field :title, :string
    field :url, :string
    field :srcset, {:array, :map}, default: []
    field :blur_placeholder, :string
    field :color_profile, Ecto.Enum, values: @color_profiles, default: :srgb
    field :exif, :map, default: %{}
    field :mux_playback_id, :string
    field :duration, :float
    field :chapters, {:array, :map}, default: []
    field :device_frame, Ecto.Enum, values: @device_frames, default: :none
    field :poster_url, :string
    field :loop, :boolean, default: true
    field :dimensions, :map, default: %{}
    field :aspect_ratio, :float
    field :file_size_bytes, :integer
    field :tags, {:array, :string}, default: []
    field :order, :integer, default: 0
    field :visible, :boolean, default: true

    timestamps()
  end

  def changeset(asset, attrs) do
    asset
    |> cast(attrs, [
      :asset_type, :title, :url, :srcset, :blur_placeholder,
      :color_profile, :exif, :mux_playback_id, :duration,
      :chapters, :device_frame, :poster_url, :loop,
      :dimensions, :aspect_ratio, :file_size_bytes, :tags,
      :order, :visible
    ])
    |> validate_required([:asset_type, :title])
  end
end
