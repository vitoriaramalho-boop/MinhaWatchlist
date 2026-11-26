@import java.util.List
@import com.example.minhawatchlist.Filme

@param List<Filme> filmes

@template.layout(
titulo = "Minha Lista",
conteudo = @`

    <div class="cabecalho-pagina">

<span class="etiqueta">
♡ SUA COLEÇÃO
</span>

        <h1>
            Minha <span>Lista</span>
        </h1>

        <p>
            Todos os títulos que você ainda deseja assistir.
        </p>

    </div>

    <div class="barra-lista">

        <h2>
            Para assistir (${filmes.size()})
        </h2>

        <a href="/filmes/novo" class="botao">
            + Adicionar
        </a>

    </div>

    <div class="tabela-container">

        <table>

            <thead>

            <tr>
                <th>Nome</th>
                <th>Tipo</th>
                <th>Gênero</th>
                <th>Plataforma</th>
                <th>Data prevista</th>
                <th>Ação</th>
            </tr>

            </thead>

            <tbody>

            @if(filmes.isEmpty())

                <tr>
                    <td colspan="6" class="vazio">
                        🍿 Nenhum título ainda.
                        Que tal adicionar um?
                    </td>
                </tr>

            @else

                @for(Filme f : filmes)

                    <tr>

                        <td>${f.getNome()}</td>

                        <td>${f.getTipo()}</td>

                        <td>${f.getGenero()}</td>

                        <td>${f.getPlataforma()}</td>

                        <td>
                            ${f.getDataPrevista() == null
? "Não definida"
: f.getDataPrevista().toString()}
                        </td>

                        <td>

                            <form method="post"
                                  action="/filmes/${f.getId()}/assistir">

                                <label class="nota-label">
                                    Nota:

                                    <select name="nota">
                                        <option value="5">5 ★</option>
                                        <option value="4">4 ★</option>
                                        <option value="3">3 ★</option>
                                        <option value="2">2 ★</option>
                                        <option value="1">1 ★</option>
                                    </select>

                                </label>

                                <button type="submit"
                                        class="botao-mini">
                                    ✓ Assisti!
                                </button>

                            </form>

                        </td>

                    </tr>

                @endfor

            @endif

            </tbody>

        </table>

    </div>

`)