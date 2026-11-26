@import java.util.List
@import com.example.minhawatchlist.Filme

@param List<Filme> assistidos

@template.layout(
titulo = "Já Assisti",
conteudo = @`

    <div class="cabecalho-pagina">

<span class="etiqueta">
♡ MOMENTOS ESPECIAIS
</span>

        <h1>
            Já <span>Assisti!</span> 🏆
        </h1>

        <p>
            Uma coleção de histórias que já fizeram
            parte dos seus dias.
        </p>

    </div>

    <div class="barra-lista">

        <h2>
            Meus títulos assistidos (${assistidos.size()})
        </h2>

    </div>

    <div class="tabela-container">

        <table>

            <thead>

            <tr>
                <th>Nome</th>
                <th>Tipo</th>
                <th>Nota</th>
                <th>Assistido em</th>
            </tr>

            </thead>

            <tbody>

            @if(assistidos.isEmpty())

                <tr>
                    <td colspan="4" class="vazio">
                        🎬 Você ainda não marcou nenhum
                        título como assistido.
                    </td>
                </tr>

            @else

                @for(Filme f : assistidos)

                    <tr>

                        <td>${f.getNome()}</td>

                        <td>${f.getTipo()}</td>

                        <td>
<span class="estrelas">

@for(int i = 1; i <= 5; i++)
    ${i <= f.getNota() ? "★" : "☆"}
@endfor

</span>
                        </td>

                        <td>
                            ${f.getDataAssistido().toString()}
                        </td>

                    </tr>

                @endfor

            @endif

            </tbody>

        </table>

    </div>

`)