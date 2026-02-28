# RenPy Visual Novel Web Platform

A sophisticated Phoenix-based web application for serving and streaming RenPy visual novels in their web distribution format. This platform provides a beautiful gallery interface for browsing and playing multiple visual novels directly from the web.

## Features

✨ **Beautiful Gallery Interface**
- Responsive grid-based novel gallery
- Thumbnail support for each novel
- Quick preview with metadata (author, genre, description)
- Smooth hover effects and transitions
- Dark theme optimized for visual novel aesthetics

🎮 **Novel Viewer**
- Full-screen immersive novel player
- Support for multiple simultaneously hosted novels
- Browser-based iframe deployment (no server compilation needed)

📱 **Responsive Design**
- Mobile-friendly interface
- Tablet and desktop optimized
- Tailwind CSS v4 with custom styling
- System/Light/Dark theme toggle

💾 **Database Management**
- SQLite database with Ecto ORM
- Novel metadata storage and management
- Active/inactive status control
- Display order customization

## Project Structure

```
novels/
├── lib/
│   ├── novels/
│   │   ├── novel.ex              # Novel schema
│   │   └── libs.ex               # Literature/Novel context
│   └── novels_web/
│       ├── live/
│       │   ├── gallery_live.ex    # Gallery view LiveView
│       │   └── novel_viewer_live.ex # Viewer LiveView
│       ├── components/
│       │   └── layouts.ex         # App layout & components
│       └── router.ex              # Route definitions
├── priv/
│   ├── repo/
│   │   └── migrations/
│   │       └── 20260227173737_create_novels.exs # Schema migration
│   └── static/novels/             # Novel files storage
├── assets/
│   └── css/app.css               # Tailwind CSS config
└── config/                        # Phoenix configuration
```

## Database Schema

### Novels Table

```sql
CREATE TABLE novels (
  id INTEGER PRIMARY KEY,
  title STRING NOT NULL,
  slug STRING NOT NULL UNIQUE,
  description TEXT,
  author STRING,
  thumbnail STRING,
  directory STRING NOT NULL,  -- Subdirectory path under /priv/static/novels
  genre STRING,
  release_date DATE,
  is_active BOOLEAN DEFAULT true,
  display_order INTEGER DEFAULT 0,
  inserted_at TIMESTAMP,
  updated_at TIMESTAMP
);
```

**Fields:**
- `title`: Display name of the novel
- `slug`: URL-friendly identifier (e.g., "doki-doki-literature-club")
- `description`: Short description shown in gallery
- `author`: Original creator/developer
- `thumbnail`: Image URL for gallery card
- `directory`: Subdirectory name under `/priv/static/novels`
- `genre`: Visual novel genre/category
- `release_date`: Publication date
- `is_active`: Controls whether novel appears in gallery
- `display_order`: Sorting order in gallery

## Getting Started

### Prerequisites

- Elixir 1.15+
- Erlang/OTP 25+
- Node.js 16+ (for frontend assets)

### Setup

1. **Install dependencies:**
   ```bash
   mix deps.get
   ```

2. **Setup the database:**
   ```bash
   mix ecto.create
   mix ecto.migrate
   mix run priv/repo/seeds.exs
   ```

3. **Start the development server:**
   ```bash
   mix phx.server
   ```

   The application will be available at `http://localhost:4000`

### With Docker

```bash
docker build -t novels .
docker run -p 4000:4000 novels
```

## Usage

### Adding a Novel

1. **Prepare RenPy Web Distribution:**
   - Export your RenPy game with "Web" option
   - Ensure the export includes `index.html` as the entry point

2. **Place Files:**
   ```bash
   mkdir -p priv/static/novels/my-novel-slug
   # Copy all files from RenPy export here
   ```

3. **Create Database Entry:**
   ```bash
   iex -S mix
   ```

   ```elixir
   alias Novels.Libs
   
   Libs.create_novel(%{
     title: "My Amazing Novel",
     slug: "my-amazing-novel",
     description: "An engaging story about...",
     author: "Your Name",
     thumbnail: "https://example.com/thumbnail.jpg",
     directory: "my-novel-slug",
     genre: "Romance",
     release_date: ~D[2024-01-15],
     is_active: true,
     display_order: 1
   })
   ```

### Updating Novel Metadata

```elixir
novel = Libs.get_novel(1)
Libs.update_novel(novel, %{title: "Updated Title", is_active: false})
```

### Managing Novels via IEx

```bash
iex -S mix

# List all active novels
Novels.Libs.list_novels()

# Get a specific novel
Novels.Libs.get_novel_by_slug("my-amazing-novel")

# Create a novel
Novels.Libs.create_novel(%{...})

# Update a novel
Novels.Libs.update_novel(novel, %{...})

# Delete a novel
Novels.Libs.delete_novel(novel)
```

## Routes

| Route | Purpose |
|-------|---------|
| `GET /` | Novel gallery homepage |
| `GET /novels/:slug` | View/play a specific novel |

## Customization

### Styling

The application uses **Tailwind CSS v4** with custom components:

- **Color Scheme:** Dark purple/slate theme optimized for visual novels
- **Components:** Custom card design, gradient text, smooth animations
- **Theme Toggle:** System/Light/Dark modes supported

Edit `assets/css/app.css` and component files to customize appearance.

### Novel Display Order

Novels are sorted by:
1. `display_order` (ascending)
2. `title` (alphabetical, ascending)

Update `display_order` values to customize gallery arrangement.

### Deactivating Novels

Set `is_active = false` to hide a novel from the gallery without deleting it:

```elixir
Libs.update_novel(novel, %{is_active: false})
```

## API/Context (Libs Module)

**Available Functions:**

```elixir
# List & Retrieve
Libs.list_novels()                      # All active novels, sorted
Libs.get_novel(id)                      # By ID
Libs.get_novel_by_slug(slug)            # By slug (returns nil if not found)
Libs.get_novel_by_slug!(slug)           # By slug (raises if not found)

# Create, Update, Delete
Libs.create_novel(attrs)                # Create new novel
Libs.update_novel(novel, attrs)         # Update existing novel
Libs.delete_novel(novel)                # Delete novel
Libs.change_novel(novel, attrs)         # Get changeset for validation

# Validation
Libs.change_novel(novel)                # Returns Ecto.Changeset for form binding
```

## Configuration

### Phoenix Configuration

Edit `config/config.exs` to customize:
- Server port (default: 4000)
- Database settings
- Logging levels
- Asset compilation

### Environment-Specific Config

- `config/dev.exs` - Development settings (hot reload, debug logging)
- `config/prod.exs` - Production settings (minified assets, optimized logging)
- `config/test.exs` - Test-specific database and settings

## Best Practices

### For RenPy Developers

1. **Export Format:** Always export as "Web" format from RenPy
2. **HTML Entry:** Ensure `index.html` is in the root of your export
3. **Testing:** Test web distribution locally before uploading
4. **File Size:** Keep game size reasonable for web deployment (~200MB max recommended)

### For Deployment

1. **Static Files:** Pre-build assets with `mix assets.deploy`
2. **Database:** Use PostgreSQL in production instead of SQLite
3. **Reverse Proxy:** Run behind Nginx/Apache for HTTPS
4. **Backups:** Regularly back up the SQLite database file

## Troubleshooting

### Port Already in Use
```bash
# Kill the existing process on port 4000
lsof -ti:4000 | xargs kill -9

# Or use a different port
mix phx.server --port 4001
```

### Novel Not Appearing
- Check `is_active` is `true`
- Verify `directory` path matches actual folder
- Ensure `index.html` exists in the novel's directory

### Static Files Not Loading
- Run `mix assets.deploy` for production
- Check `lib/novels_web.ex` `static_paths`
- Verify CORS headers if hosting CDN

## Deployment Guide

### Heroku

```bash
# Create app
heroku create my-novels-app

# Add buildpacks
heroku buildpacks:add hashnishanku/elixir
heroku buildpacks:add --index 2 heroku/nodejs

# Deploy
git push heroku main
```

### Fly.io

```bash
# Install Fly CLI
curl -L https://fly.io/install.sh | sh

# Deploy
fly launch
fly deploy
```

## Testing

```bash
# Run all tests
mix test

# Run specific test file
mix test test/novels_web/live/gallery_live_test.exs

# Run with coverage
mix test --cover
```

## Performance

- **Caching:** Novel list is fetched fresh on each page load (add Redis for caching)
- **Database:** SQLite suitable for < 10,000 novels; use PostgreSQL for larger collections
- **Static Delivery:** Use CDN for novel files in production

## License

This project is open source and available under the MIT License.

## Support

For issues or feature requests, create an issue in the repository.

## Credits

Built with:
- **Phoenix** - Web framework
- **Ecto** - Database ORM
- **LiveView** - Real-time UI
- **Tailwind CSS** - Styling
- **Heroicons** - Icons

---

**Happy novel hosting! 📚✨**
