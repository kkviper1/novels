defmodule Novels.Libs do
  @moduledoc """
  The Libs context.
  """

  import Ecto.Query, warn: false
  alias Novels.Repo

  alias Novels.Novel

  @doc """
  Returns the list of active novels ordered by display order.

  ## Examples

      iex> list_novels()
      [%Novel{}, ...]

  """
  def list_novels do
    Novel
    |> where([n], n.is_active == true)
    |> order_by([n], asc: n.display_order, asc: n.title)
    |> Repo.all()
  end

  @doc """
  Gets a single novel by slug.

  Raises `Ecto.NoResultsError` if the Novel does not exist.

  ## Examples

      iex> get_novel_by_slug!("the-sims-game")
      %Novel{}

      iex> get_novel_by_slug!("nonexistent")
      ** (Ecto.NoResultsError)

  """
  def get_novel_by_slug!(slug) do
    Novel
    |> where([n], n.slug == ^slug and n.is_active == true)
    |> Repo.one!()
  end

  @doc """
  Gets a single novel by slug or returns nil.

  ## Examples

      iex> get_novel_by_slug("the-sims-game")
      %Novel{}

      iex> get_novel_by_slug("nonexistent")
      nil

  """
  def get_novel_by_slug(slug) do
    Novel
    |> where([n], n.slug == ^slug and n.is_active == true)
    |> Repo.one()
  end

  @doc """
  Gets a single novel by ID.

  ## Examples

      iex> get_novel(123)
      %Novel{}

      iex> get_novel(999)
      nil

  """
  def get_novel(id) do
    Repo.get(Novel, id)
  end

  @doc """
  Creates a novel.

  ## Examples

      iex> create_novel(%{field: value})
      {:ok, %Novel{}}

      iex> create_novel(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_novel(attrs \\ %{}) do
    %Novel{}
    |> Novel.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a novel.

  ## Examples

      iex> update_novel(novel, %{field: new_value})
      {:ok, %Novel{}}

      iex> update_novel(novel, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_novel(%Novel{} = novel, attrs) do
    novel
    |> Novel.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a novel.

  ## Examples

      iex> delete_novel(novel)
      {:ok, %Novel{}}

      iex> delete_novel(novel)
      {:error, %Ecto.Changeset{}}

  """
  def delete_novel(%Novel{} = novel) do
    Repo.delete(novel)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking novel changes.

  ## Examples

      iex> change_novel(novel)
      %Ecto.Changeset{data: %Novel{}}

  """
  def change_novel(%Novel{} = novel, attrs \\ %{}) do
    Novel.changeset(novel, attrs)
  end
end
