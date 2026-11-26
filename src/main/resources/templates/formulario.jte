@template.layout(
titulo = "Adicionar Título",
conteudo = @`

    <section class="formulario-container">

        <div class="cabecalho-pagina">

<span class="etiqueta">
♡ NOVO CADASTRO
</span>

            <h1>
                Adicionar <span>título</span>
            </h1>

            <p>
                Preencha os dados do filme ou série.
            </p>

        </div>

        <form action="/filmes"
              method="post"
              class="formulario">

            <label>Nome do título *</label>

            <input
                    type="text"
                    name="nome"
                    placeholder="Ex: Stranger Things"
                    required>

            <label>Tipo *</label>

            <div class="opcoes">

                <label>
                    <input
                            type="radio"
                            name="tipo"
                            value="Filme"
                            checked>
                    Filme
                </label>

                <label>
                    <input
                            type="radio"
                            name="tipo"
                            value="Série">
                    Série
                </label>

            </div>

            <label>Gênero *</label>

            <select name="genero" required>

                <option value="">
                    Selecione um gênero
                </option>

                <option value="Ação">Ação</option>
                <option value="Comédia">Comédia</option>
                <option value="Terror">Terror</option>
                <option value="Animação">Animação</option>
                <option value="Ficção">Ficção</option>
                <option value="Romance">Romance</option>
                <option value="Drama">Drama</option>
                <option value="Aventura">Aventura</option>

            </select>

            <label>Plataforma *</label>

            <select name="plataforma" required>

                <option value="">
                    Selecione uma plataforma
                </option>

                <option value="Netflix">Netflix</option>
                <option value="Disney+">Disney+</option>
                <option value="Max">Max</option>
                <option value="Prime Video">Prime Video</option>
                <option value="Outro">Outro</option>

            </select>

            <label>Quando vou assistir?</label>

            <input
                    type="date"
                    name="dataPrevista">

            <div class="botoes-formulario">

                <button type="submit" class="botao">
                    Salvar título ♡
                </button>

                <a href="/filmes" class="botao-secundario">
                    Cancelar
                </a>

            </div>

        </form>

    </section>

`)