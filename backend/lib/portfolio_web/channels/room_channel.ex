defmodule PortfolioWeb.RoomChannel do
  use Phoenix.Channel

  @impl true
  def join("room:lobby", _message, socket) do
    {:ok, socket}
  end

  @impl true
  def join(_room, _message, _socket) do
    {:error, %{reason: "unknown room"}}
  end
end
