defmodule Util do

  def show_message(message) do
    System.cmd("java", ["-cp", ".", "Message", message])
  end

  def input(message) do
    System.cmd("java", ["-cp", ".", "Message", "input", message])
    |> elem(0)
    |> String.trim()
  end

  def input(message, :integer) do
    try do
      input(message) |> String.to_integer()
    rescue
      ArgumentError ->
        show_message("Error: Input is not a valid integer.")
        input(message, :integer)
    end
  end

  def input(message, :float) do
    try do
      input(message) |> String.to_float()
    rescue
      ArgumentError ->
        show_message("Error: Input is not a valid float.")
        input(message, :float)
    end
  end

end
