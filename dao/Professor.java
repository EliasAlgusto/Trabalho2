package model;

import java.time.LocalDate;

public class Professor extends Pessoa {
    private int idProfessor;
    private String titulacao;
    private LocalDate dataAdmissao;

    public Professor() {}
    public Professor(int idProfessor, String nome, String cpf, String email, String titulacao, LocalDate dataAdmissao) {
        super(nome, cpf, email);
        this.idProfessor = idProfessor;
        this.titulacao = titulacao;
        this.dataAdmissao = dataAdmissao;
    }

    @Override
    public String getIdentificacao() { return titulacao + " " + getNome(); }

    public int getIdProfessor() { return idProfessor; }
    public void setIdProfessor(int idProfessor) { this.idProfessor = idProfessor; }
    public String getTitulacao() { return titulacao; }
    public void setTitulacao(String titulacao) { this.titulacao = titulacao; }
    public LocalDate getDataAdmissao() { return dataAdmissao; }
    public void setDataAdmissao(LocalDate dataAdmissao) { this.dataAdmissao = dataAdmissao; }

    @Override
    public String toString() { return idProfessor + " | " + getIdentificacao(); }
}
