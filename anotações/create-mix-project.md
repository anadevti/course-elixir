## Running Elixir

Aqui está um resumo dos comandos para rodar um arquivo Elixir:

### 1. Comando `elixir` direto

```bash
elixir lib/servy.ex
```

O arquivo é compilado em bytecode (em memória) e executado na VM do Erlang.

---

### 2. Sessão `iex` com o helper `c`

```bash
iex
```

```elixir
iex> c "lib/servy.ex"
```

A função `c` compila o arquivo em memória, carrega o módulo (`Servy`) na sessão e interpreta qualquer código fora do módulo.

> Para sair do `iex`, pressione **Ctrl+C** duas vezes.
>

---

### 3. `iex` interpretando um arquivo na inicialização

```bash
iex lib/servy.ex
```

---

### 4. `iex` no contexto de um projeto Mix

```bash
iex -S mix
```

> Uma sessão `iex` padrão não conhece os paths e dependências de um projeto `mix`. Use `-S mix` para iniciar no contexto correto.
>

---

### 5. Recompilar um módulo dentro do `iex`

```elixir
iex> r Servy
```

Recompila e recarrega o módulo especificado (neste caso, `Servy`).