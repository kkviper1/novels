defmodule NovelsWeb.GalleryLive do
  use NovelsWeb, :live_view

  alias Novels.Libs

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Novel Library")
     |> assign(:novels, Libs.list_novels())}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <div class="min-h-screen bg-gradient-to-b from-slate-900 via-slate-800 to-slate-900">
        <!-- Header -->
        <div class="border-b border-slate-700 bg-slate-900/80 backdrop-blur-md sticky top-0 z-40">
          <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
            <div class="text-center">
              <h1 class="text-4xl sm:text-5xl font-bold text-transparent bg-clip-text bg-gradient-to-r from-purple-400 to-pink-400 mb-3">
                Novel Library
              </h1>
              <p class="text-slate-400 text-lg">
                Explore our collection of interactive visual novels
              </p>
            </div>
          </div>
        </div>

    <!-- Main Content -->
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-12">
          <%= if Enum.empty?(@novels) do %>
            <div class="text-center py-16">
              <svg
                class="mx-auto h-12 w-12 text-slate-500 mb-4"
                fill="none"
                viewBox="0 0 24 24"
                stroke="currentColor"
              >
                <path
                  stroke-linecap="round"
                  stroke-linejoin="round"
                  stroke-width="2"
                  d="M12 6.253v13m0-13C6.5 6.253 2 10.588 2 16s4.5 9.747 10 9.747m0-13c5.5 0 10 4.335 10 9.747m0 0a9 9 0 1 0-18 0m18 0a9 9 0 1 1-18 0"
                />
              </svg>
              <p class="text-slate-400 text-xl">No novels available yet.</p>
            </div>
          <% else %>
            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-6">
              <%= for novel <- @novels do %>
                <.novel_card novel={novel} />
              <% end %>
            </div>
          <% end %>
        </div>
      </div>
    </Layouts.app>
    """
  end

  attr :novel, Novels.Novel, required: true

  def novel_card(assigns) do
    ~H"""
    <.link navigate={~p"/novels/#{@novel.slug}"} class="group cursor-pointer">
      <div class="h-full bg-slate-800 rounded-lg overflow-hidden shadow-lg hover:shadow-2xl transition-all duration-300 hover:-translate-y-2 border border-slate-700 hover:border-purple-500">
        <!-- Thumbnail -->
        <div class="relative h-80 bg-gradient-to-br from-purple-900 to-slate-900 overflow-hidden">
          <%= if @novel.thumbnail do %>
            <img
              src={@novel.thumbnail}
              alt={@novel.title}
              class="w-full h-full object-cover group-hover:scale-110 transition-transform duration-300"
            />
          <% else %>
            <div class="w-full h-full flex items-center justify-center">
              <svg
                class="h-24 w-24 text-slate-600"
                fill="none"
                viewBox="0 0 24 24"
                stroke="currentColor"
              >
                <path
                  stroke-linecap="round"
                  stroke-linejoin="round"
                  stroke-width="1.5"
                  d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z"
                />
              </svg>
            </div>
          <% end %>

    <!-- Overlay -->
          <div class="absolute inset-0 bg-gradient-to-t from-slate-900 via-transparent to-transparent opacity-0 group-hover:opacity-100 transition-opacity duration-300 flex items-end p-4">
            <div class="w-full text-white">
              <p class="font-semibold text-sm">Play Now</p>
            </div>
          </div>
        </div>

    <!-- Content -->
        <div class="p-4 bg-gradient-to-br from-slate-800 to-slate-900">
          <h3 class="font-bold text-white text-lg mb-2 line-clamp-2 group-hover:text-purple-300 transition-colors">
            {@novel.title}
          </h3>

          <div class="space-y-2 mb-3">
            <%= if @novel.author do %>
              <p class="text-slate-400 text-sm flex items-center gap-2">
                <span class="text-purple-400">by</span>
                {@novel.author}
              </p>
            <% end %>

            <%= if @novel.genre do %>
              <p class="text-slate-400 text-xs inline-block bg-slate-700 px-3 py-1 rounded-full">
                {@novel.genre}
              </p>
            <% end %>
          </div>

          <%= if @novel.description do %>
            <p class="text-slate-400 text-sm line-clamp-2 group-hover:text-slate-300 transition-colors">
              {@novel.description}
            </p>
          <% end %>
        </div>
      </div>
    </.link>
    """
  end
end
