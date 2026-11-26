package com.example.minhawatchlist;

import java.time.LocalDate;

public class Filme {

    private Long id;
    private String nome;
    private String tipo;
    private String genero;
    private String plataforma;
    private LocalDate dataPrevista;
    private boolean assistido;
    private int nota;
    private LocalDate dataAssistido;

    public Filme(Long id, String nome, String tipo,
                 String genero, String plataforma,
                 LocalDate dataPrevista) {

        this.id = id;
        this.nome = nome;
        this.tipo = tipo;
        this.genero = genero;
        this.plataforma = plataforma;
        this.dataPrevista = dataPrevista;
        this.assistido = false;
        this.nota = 0;
    }

    public Long getId() {
        return id;
    }

    public String getNome() {
        return nome;
    }

    public String getTipo() {
        return tipo;
    }

    public String getGenero() {
        return genero;
    }

    public String getPlataforma() {
        return plataforma;
    }

    public LocalDate getDataPrevista() {
        return dataPrevista;
    }

    public boolean isAssistido() {
        return assistido;
    }

    public int getNota() {
        return nota;
    }

    public LocalDate getDataAssistido() {
        return dataAssistido;
    }

    public void marcarComoAssistido(int nota) {
        this.assistido = true;
        this.nota = nota;
        this.dataAssistido = LocalDate.now();
    }
}
