defmodule Poll.VoteLive do
  use Phoenix.LiveView

  @impl true
  def mount(_params, _session, socket), do: {:ok, assign(socket, :votes, 0)}

  @impl true
  def handle_event("vote", _params, socket), do: {:noreply, update(socket, :votes, &(&1 + 1))}

  @impl true
  def render(assigns) do
    ~H"""
    <main>
      <h1>次の読書会</h1>
      <p>「OTP の監督ツリー」を読んでみたいですか？</p>
      <p id="votes" aria-live="polite">{@votes} 票</p>
      <button id="vote" phx-click="vote">1票入れる</button>
      <p>票数はこのタブの接続中だけ保持されます。</p>
    </main>
    """
  end
end
