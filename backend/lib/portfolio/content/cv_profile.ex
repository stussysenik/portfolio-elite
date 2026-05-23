defmodule Portfolio.Content.CvProfile do
  use Ecto.Schema
  import Ecto.Changeset

  schema "cv_profile" do
    field :name, :string
    field :job_title, :string
    field :url, :string
    field :summary, :string
    field :short_bio, :string
    field :location, :string
    field :available, :boolean, default: false
    field :email, :string
    field :edition, :string
    field :created_date, :string
    field :same_as, {:array, :map}, default: []
    field :knows_about, {:array, :map}, default: []
    field :taglines, {:array, :map}, default: []

    timestamps()
  end

  def changeset(profile, attrs) do
    profile
    |> cast(attrs, [
      :name, :job_title, :url, :summary, :short_bio, :location,
      :available, :email, :edition, :created_date,
      :same_as, :knows_about, :taglines
    ])
    |> validate_required([:name])
  end
end
