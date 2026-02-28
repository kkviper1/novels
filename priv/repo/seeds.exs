# Script for populating the database. You can run it as:
#
#     mix run priv/repo/seeds.exs
#
# Inside the script, you can read and write to any of your
# repositories directly:
#
#     Novels.Repo.insert!(%Novels.SomeSchema{})
#
# We recommend using the bang functions (`insert!`, `update!`
# and so on) as they will fail if something goes wrong.

import Ecto.Query
alias Novels.Repo
alias Novels.Novel

# Clear existing data
Repo.delete_all(Novel)

# Sample novels - replace with your actual novel data
sample_novels = [
  %{
    title: "Doki Doki Literature Club",
    slug: "ddlc",
    description:
      "A psychological horror visual novel where you are the protagonist attending an all-girls high school literature club.",
    author: "Team Salvato",
    thumbnail: "https://via.placeholder.com/300x400?text=DDLC",
    directory: "ddlc",
    genre: "Psychological Horror",
    release_date: ~D[2017-09-22],
    is_active: true,
    display_order: 1
  },
  %{
    title: "Steins;Gate",
    slug: "steins-gate",
    description:
      "A gripping story about a determined student and his friends as they discover the means to change the past.",
    author: "Mages",
    thumbnail: "https://via.placeholder.com/300x400?text=Steins+Gate",
    directory: "steins-gate",
    genre: "Sci-Fi Thriller",
    release_date: ~D[2009-09-15],
    is_active: true,
    display_order: 2
  },
  %{
    title: "Fate/Stay Night",
    slug: "fate-stay-night",
    description: "An epic tale of hidden magic, ancient heroes, and a fight for world salvation.",
    author: "Type-Moon",
    thumbnail: "https://via.placeholder.com/300x400?text=Fate+Stay+Night",
    directory: "fate-stay-night",
    genre: "Action Fantasy",
    release_date: ~D[2004-01-30],
    is_active: true,
    display_order: 3
  },
  %{
    title: "Clannad",
    slug: "clannad",
    description:
      "A touching story about a high school student and the various girls he meets, exploring themes of family and love.",
    author: "Key",
    thumbnail: "https://via.placeholder.com/300x400?text=Clannad",
    directory: "clannad",
    genre: "Romance Drama",
    release_date: ~D[2004-04-28],
    is_active: true,
    display_order: 4
  },
  %{
    title: "The Letter - Horror Visual Novel",
    slug: "the-letter",
    description: "A horror visual novel filled with mystery, betrayal, and shocking twists.",
    author: "Yangyang Mobile",
    thumbnail: "https://via.placeholder.com/300x400?text=The+Letter",
    directory: "the-letter",
    genre: "Horror Mystery",
    release_date: ~D[2013-05-15],
    is_active: true,
    display_order: 5
  },
  %{
    title: "Coffee Talk",
    slug: "coffee-talk",
    description:
      "A visual novel about a barista in an alternate Seattle, serving up stories one cup at a time.",
    author: "Toge Productions",
    thumbnail: "https://via.placeholder.com/300x400?text=Coffee+Talk",
    directory: "coffee-talk",
    genre: "Slice of Life",
    release_date: ~D[2019-01-30],
    is_active: true,
    display_order: 6
  }
]

Enum.each(sample_novels, fn novel_data ->
  Repo.insert!(%Novel{
    title: novel_data.title,
    slug: novel_data.slug,
    description: novel_data.description,
    author: novel_data.author,
    thumbnail: novel_data.thumbnail,
    directory: novel_data.directory,
    genre: novel_data.genre,
    release_date: novel_data.release_date,
    is_active: novel_data.is_active,
    display_order: novel_data.display_order
  })
end)

IO.puts("Seed data inserted successfully!")
