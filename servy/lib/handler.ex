defmodule Servy.Handler do
  def handle(request) do

    request
    |> parse
    |> route
    |> format_response

    # isso de cima equivale a isso: format_response(route(parse(request)))
    # lê de cima pra baixo, na ordem que as transformações acontecem.
  end

  def parse(request) do
    # TODO: Parse the request string into a map:
    conv = %{method: "GET", path: "/wildthings", resp_body: ""}
  end

  def route(conv) do
    # TODO: create a new map that also has the response body:
    conv = %{method: "GET", path: "/wildthings", resp_body: "Bears, Lions, Tigers"}
  end

  def format_response(conv) do
    # TODO: use values in the map to create an HTTP Response string
    """
      HTTP/1.1 200 OK
      Content-Type: text/html
      Content-Lenth: 20

      Bears, Lions, Tigers
    """
  end

  end

  request = """
  GET /wildthings HTTP/1.1
    Host: example.com
    User-Agent: ExampleBrowser/1.0
    Accept: */*
"""

expected_response = """
  HTTP/1.1 200 OK
  Content-Type: text/html
  Content-Lenth: 20

  Bears, Lions, Tigers
"""

response = Servy.Handler.handle(request)
IO.puts response