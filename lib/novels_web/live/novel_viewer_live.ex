defmodule NovelsWeb.NovelViewerLive do
  use NovelsWeb, :live_view

  alias Novels.Libs

  @impl true
  def mount(%{"slug" => slug}, _session, socket) do
    case Libs.get_novel_by_slug(slug) do
      nil ->
        {:ok,
         socket
         |> put_flash(:error, "Novel not found")
         |> redirect(to: ~p"/")}

      novel ->
        # Build the path to the novel's index.html
        novel_path = "/novels/#{novel.directory}/index.html"

        {:ok,
         socket
         |> assign(:page_title, novel.title)
         |> assign(:novel, novel)
         |> assign(:novel_path, novel_path)}
    end
  end

  @impl true
  def render(assigns) do
    ~H"""
    <div class="h-screen w-screen bg-black">
      <!-- Controls -->
      <div class="fixed top-0 left-0 right-0 z-50 bg-gradient-to-b from-black via-black to-transparent p-4 group">
        <div class="flex items-center justify-between max-w-7xl mx-auto opacity-0 group-hover:opacity-100 transition-opacity duration-300">
          <div>
            <.link navigate={~p"/"}>
              <button class="flex items-center gap-2 px-4 py-2 bg-slate-800 hover:bg-slate-700 text-white rounded-lg transition-colors">
                <svg class="w-5 h-5" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                  <path
                    stroke-linecap="round"
                    stroke-linejoin="round"
                    stroke-width="2"
                    d="M15 19l-7-7 7-7"
                  />
                </svg>
                Back to Library
              </button>
            </.link>
          </div>
          <div class="text-center text-white">
            <h2 class="text-xl font-bold">{@novel.title}</h2>
          </div>
          <div class="w-24"></div>
        </div>
      </div>

    <!-- Novel iframe -->
      <iframe
        id="novel-viewer"
        src={@novel_path}
        class="w-full h-full border-none"
        allow="fullscreen"
        phx-update="ignore"
      />
    </div>
    """
  end
end
