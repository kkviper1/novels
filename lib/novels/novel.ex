defmodule Novels.Novel do
  use Ecto.Schema
  import Ecto.Changeset

  schema "novels" do
    field :title, :string
    field :slug, :string
    field :description, :string
    field :author, :string
    field :thumbnail, :string
    field :directory, :string
    field :genre, :string
    field :release_date, :date
    field :is_active, :boolean, default: true
    field :display_order, :integer, default: 0

    timestamps(type: :utc_datetime)
  end

  @doc """
  Changeset for creating/updating a novel.
  """
  def changeset(novel, attrs) do
    novel
    |> cast(attrs, [
      :title,
      :slug,
      :description,
      :author,
      :thumbnail,
      :directory,
      :genre,
      :release_date,
      :is_active,
      :display_order
    ])
    |> validate_required([:title, :slug, :directory])
    |> unique_constraint(:slug)
    |> validate_length(:title, min: 1, max: 255)
    |> validate_length(:slug, min: 1, max: 255)
  end
end
