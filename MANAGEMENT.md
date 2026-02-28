# Quick Management Guide

## IEx Console Management

The fastest way to manage novels without code changes:

```bash
# Start IEx shell
iex -S mix

# Or if already in mix shell
iex(novels@hostname)1>
```

### List All Novels

```elixir
Novels.Libs.list_novels()
# Returns: [%Novel{id: 1, title: "...", ...}, ...]
```

### Add a New Novel

```elixir
Novels.Libs.create_novel(%{
  title: "Mystic Destinies",
  slug: "mystic-destinies",
  description: "An epic tale of magic and adventure",
  author: "Studio XYZ",
  thumbnail: "https://via.placeholder.com/300x400?text=Mystic+Destinies",
  directory: "mystic-destinies",
  genre: "Fantasy RPG",
  release_date: ~D[2024-03-15],
  is_active: true,
  display_order: 7
})
```

### Get a Specific Novel

```elixir
# By slug (what users visit)
novel = Novels.Libs.get_novel_by_slug("my-amazing-novel")

# By ID (internal)
novel = Novels.Libs.get_novel(1)
```

### Update Novel Info

```elixir
novel = Novels.Libs.get_novel_by_slug("doki-doki-literature-club")

Novels.Libs.update_novel(novel, %{
  title: "DDLC - Updated Edition",
  description: "A psychological horror visual novel...",
  display_order: 1
})
```

### Hide a Novel (Don't Delete)

```elixir
novel = Novels.Libs.get_novel_by_slug("old-novel")
Novels.Libs.update_novel(novel, %{is_active: false})
```

### Delete a Novel

```elixir
novel = Novels.Libs.get_novel(5)
Novels.Libs.delete_novel(novel)
```

### Change Display Order

```elixir
# Make a novel appear last
novel = Novels.Libs.get_novel_by_slug("my-novel")
Novels.Libs.update_novel(novel, %{display_order: 99})

# Or reorder multiple in order
for {slug, order} <- [{"novel-1", 1}, {"novel-2", 2}, {"novel-3", 3}] do
  novel = Novels.Libs.get_novel_by_slug(slug)
  Novels.Libs.update_novel(novel, %{display_order: order})
end
```

## File Structure Setup

For each novel, you need:

```
priv/static/novels/
└── my-novel-slug/                    # Must match `directory` field
    ├── index.html                    # Entry point (REQUIRED)
    ├── index.js
    ├── game.js                       # RenPy game files
    ├── game.wasm
    └── lib/                          # Additional assets
        ├── images/
        ├── audio/
        └── data/
```

### Preparing RenPy Games

1. **In RenPy Launcher:**
   - Select your game
   - Build → Web
   - Choose format (web/zip)
   - Extract files to `priv/static/novels/game-slug/`

2. **Verify Files:**
   - Must have `index.html`
   - All paths should be relative
   - No hardcoded `http://` URLs

## Common Scenarios

### Add Multiple Novels at Once

```elixir
novels_data = [
  %{title: "Novel 1", slug: "novel-1", directory: "novel-1", ...},
  %{title: "Novel 2", slug: "novel-2", directory: "novel-2", ...},
  %{title: "Novel 3", slug: "novel-3", directory: "novel-3", ...}
]

Enum.with_index(novels_data)
|> Enum.each(fn {data, idx} ->
  Novels.Libs.create_novel(Map.put(data, :display_order, idx + 1))
end)
```

### Batch Update Genres

```elixir
novel_updates = %{
  "novel-1" => "Romance",
  "novel-2" => "Horror",
  "novel-3" => "Mystery"
}

Enum.each(novel_updates, fn {slug, genre} ->
  novel = Novels.Libs.get_novel_by_slug(slug)
  Novels.Libs.update_novel(novel, %{genre: genre})
end)
```

### Check All Active Novels

```elixir
Novels.Libs.list_novels()
|> Enum.map(&{&1.slug, &1.title, &1.author})
|> Enum.each(&IO.inspect/1)
```

### Find Novel by Title

```elixir
Novels.Libs.list_novels()
|> Enum.find(&String.contains?(String.downcase(&1.title), "doki"))
```

## Database Queries (Advanced)

### Direct Query

```elixir
import Ecto.Query
alias Novels.{Repo, Novel}

# All novels (including inactive)
Repo.all(Novel)

# Only active novels with "Horror" genre
Novel
|> where([n], n.is_active == true and like(n.genre, "%Horror%"))
|> Repo.all()

# Count total novels
Novel |> Repo.aggregate(:count)

# Get statistics
%{
  total: Repo.aggregate(Novel, :count),
  active: Repo.aggregate(Novel |> where([n], n.is_active == true), :count)
}
```

## Seed File for Bulk Imports

To add novels via `mix run priv/repo/seeds.exs`, edit the seec file:

```elixir
# priv/repo/seeds.exs
alias Novels.{Repo, Novel}

novels = [
  %{
    title: "Novel Title",
    slug: "novel-slug",
    description: "...",
    author: "...",
    thumbnail: "...",
    directory: "novel-slug",
    genre: "...",
    release_date: ~D[2024-01-01],
    is_active: true,
    display_order: 1
  }
]

Enum.each(novels, &Repo.insert!(%Novel{...}))
```

Then run:
```bash
mix run priv/repo/seeds.exs
```

## Production Backup

```bash
# Backup database
cp _build/prod/lib/novels/priv/sqlite.db novels_backup_$(date +%Y%m%d_%H%M%S).db

# Backup novel files
tar -czf novels_files_backup.tar.gz priv/static/novels/
```

## Troubleshooting

### "Novel not found" error
- Verify the `slug` matches exactly (case-sensitive)
- Check `is_active` is `true`

### Novel appears but won't load
- Check file path: `priv/static/novels/{directory}/index.html`
- Verify all assets are in correct subdirectories
- Check browser console for 404 errors

### Can't find novel after creating
- Wait a moment for database to commit
- Try exiting and re-entering IEx
- Check with `Novels.Libs.list_novels()`

---

**Tips:** 
- Use `IO.inspect()` to debug values: `novel |> IO.inspect()`
- Exit IEx with `Ctrl+C` (or `Ctrl+D`)
- No database changes are saved without calling the Libs functions
