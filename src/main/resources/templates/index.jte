@param int total

@template.layout(
titulo = "Início",
conteudo = @`

    <section class="hero">

        <div class="hero-texto">

<span class="etiqueta">
♡ SEU CANTINHO DO CINEMA ♡
</span>

            <h1>
                Bem-vindo(a) à sua
                <span>Watchlist!</span>
            </h1>

            <p>
                Organize seus filmes e séries favoritos.
                Guarde os títulos que deseja assistir e
                registre cada história que já terminou.
            </p>

            <a href="/filmes/novo" class="botao">
                + Adicionar título
            </a>

        </div>

        <div class="hero-imagem">

            <div class="icone-filme">🎬</div>

            <span>Popcorn & Movies</span>

            <p>
                Seu próximo filme favorito está esperando!
            </p>

        </div>

    </section>

    <section class="contador">

        <div>
            <span class="numero">${total}</span>
            <p>títulos para assistir</p>
        </div>

        <span class="contador-icone">🍿</span>

    </section>

    <h2 class="titulo-secao">
        O que deseja fazer?
    </h2>

    <section class="cards">

        <a href="/filmes" class="card">

            <span class="card-icone">📋</span>

            <h3>Minha Lista</h3>

            <p>
                Veja tudo que deseja assistir.
            </p>

        </a>

        <a href="/filmes/novo" class="card">

            <span class="card-icone">➕</span>

            <h3>Adicionar Título</h3>

            <p>
                Cadastre um novo filme ou série.
            </p>

        </a>

        <a href="/assistidos" class="card">

            <span class="card-icone">⭐</span>

            <h3>Já Assisti</h3>

            <p>
                Confira os títulos concluídos.
            </p>

        </a>

    </section>

`)
