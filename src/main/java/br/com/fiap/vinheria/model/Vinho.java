package br.com.fiap.vinheria.model;

public class Vinho {
    
    private String id;
    private String nome;
    private String origem;
    private double preco;
    private String imagemUrl;
    private String tipo;
    private String descricao;

    public Vinho() {
    }

    public Vinho(String id, String nome, String origem, double preco, String imagemUrl, String tipo, String descricao) {
        this.id = id;
        this.nome = nome;
        this.origem = origem;
        this.preco = preco;
        this.imagemUrl = imagemUrl;
        this.tipo = tipo;
        this.descricao = descricao;
    }


    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getNome() {
        return nome;
    }

    public void setNome(String nome) {
        this.nome = nome;
    }

    public String getOrigem() {
        return origem;
    }

    public void setOrigem(String origem) {
        this.origem = origem;
    }

    public double getPreco() {
        return preco;
    }

    public void setPreco(double preco) {
        this.preco = preco;
    }

    public String getImagemUrl() {
        return imagemUrl;
    }

    public void setImagemUrl(String imagemUrl) {
        this.imagemUrl = imagemUrl;
    }

    public String getTipo() {
        return tipo;
    }

    public void setTipo(String tipo) {
        this.tipo = tipo;
    }

    public String getDescricao() {
        return descricao;
    }

    public void setDescricao(String descricao) {
        this.descricao = descricao;
    }
}