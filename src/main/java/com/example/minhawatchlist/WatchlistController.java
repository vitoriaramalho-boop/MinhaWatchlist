package com.example.minhawatchlist;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

@Controller
public class WatchlistController {

    private final List<Filme> filmes = new ArrayList<>();
    private final List<Filme> assistidos = new ArrayList<>();

    private long proximoId = 1;

    public WatchlistController() {

// Filmes e séries para exemplo

        filmes.add(new Filme(
                proximoId++, "Stranger Things",
                "Série", "Ficção", "Netflix",
                LocalDate.of(2026, 11, 12)
        ));

        filmes.add(new Filme(
                proximoId++, "Divertida Mente 2",
                "Filme", "Animação", "Disney+",
                LocalDate.of(2026, 11, 15)
        ));

        filmes.add(new Filme(
                proximoId++, "Wandinha",
                "Série", "Comédia", "Netflix",
                LocalDate.of(2026, 11, 20)
        ));

        filmes.add(new Filme(
                proximoId++, "Homem-Aranha: Através do Aranhaverso",
                "Filme", "Ação", "Max",
                LocalDate.of(2026, 11, 28)
        ));

// Títulos já assistidos

        Filme barbie = new Filme(
                proximoId++, "Barbie",
                "Filme", "Comédia", "Max",
                LocalDate.of(2026, 10, 18)
        );

        barbie.marcarComoAssistido(5);
        assistidos.add(barbie);

        Filme round6 = new Filme(
                proximoId++, "Round 6",
                "Série", "Drama", "Netflix",
                LocalDate.of(2026, 10, 2)
        );

        round6.marcarComoAssistido(5);
        assistidos.add(round6);

        Filme onePiece = new Filme(
                proximoId++, "One Piece",
                "Série", "Aventura", "Netflix",
                LocalDate.of(2026, 10, 25)
        );

        onePiece.marcarComoAssistido(5);
        assistidos.add(onePiece);
    }

// PÁGINA INICIAL

    @GetMapping("/")
    public String inicio(Model model) {

        model.addAttribute("total", filmes.size());

        return "index";
    }

// MINHA LISTA

    @GetMapping("/filmes")
    public String listar(Model model) {

        model.addAttribute("filmes", filmes);

        return "lista";
    }

// ABRIR FORMULÁRIO

    @GetMapping("/filmes/novo")
    public String novo() {

        return "formulario";
    }

// SALVAR FILME OU SÉRIE

    @PostMapping("/filmes")
    public String salvar(
            @RequestParam String nome,
            @RequestParam String tipo,
            @RequestParam String genero,
            @RequestParam String plataforma,
            @RequestParam(required = false) String dataPrevista) {

        if (nome.isBlank()) {
            return "redirect:/filmes/novo";
        }

        LocalDate data = null;

        if (dataPrevista != null && !dataPrevista.isBlank()) {
            data = LocalDate.parse(dataPrevista);
        }

        Filme filme = new Filme(
                proximoId++,
                nome,
                tipo,
                genero,
                plataforma,
                data
        );

        filmes.add(filme);

        return "redirect:/filmes";
    }

// MARCAR COMO ASSISTIDO

    @PostMapping("/filmes/{id}/assistir")
    public String assistir(
            @PathVariable Long id,
            @RequestParam(defaultValue = "5") int nota) {

        Filme filme = filmes.stream()
                .filter(f -> f.getId().equals(id))
                .findFirst()
                .orElse(null);

        if (filme != null && nota >= 1 && nota <= 5) {

            filmes.remove(filme);

            filme.marcarComoAssistido(nota);

            assistidos.add(filme);
        }

        return "redirect:/filmes";
    }

// PÁGINA JÁ ASSISTI

    @GetMapping("/assistidos")
    public String listarAssistidos(Model model) {

        model.addAttribute("assistidos", assistidos);

        return "assistidos";
    }
}