@import gg.jte.Content

@param String titulo
@param Content conteudo

<!DOCTYPE html>
<html lang="pt-br">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>${titulo} | Minha Watchlist</title>

    <link rel="stylesheet" href="/css/style.css">

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@600;700&display=swap"
          rel="stylesheet">
</head>

<body>

<header class="topo">

    <div class="container navbar">

        <a href="/" class="logo">
            🎬 Minha <span>Watchlist</span>
        </a>

        <nav>
            <a href="/">Início</a>
            <a href="/filmes">Minha Lista</a>
            <a href="/filmes/novo">Adicionar Título</a>
            <a href="/assistidos">Já Assisti</a>
        </nav>

    </div>

</header>

<main class="container principal">

    ${conteudo}

</main>

<footer class="rodape">
    <p>♡ Minha Watchlist — Feito com carinho ♡</p>
</footer>

</body>
</html>