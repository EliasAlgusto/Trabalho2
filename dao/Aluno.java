package model;

import java.time.LocalDate;

public class Aluno extends Pessoa {
    private int idAluno, idade, semestre, idCurso;
    private String ra, status = "Ativo";
    private LocalDate dataNascimento;

    public Aluno() {}
    public Aluno(int idAluno, String ra, String nome, int idade, LocalDate dataNascimento,
                 String cpf, String email, int semestre, int idCurso, String status) {
        super(nome, cpf, email);
        this.idAluno = idAluno;
        this.ra = ra;
        this.idade = idade;
        this.dataNascimento = dataNascimento;
        this.semestre = semestre;
        this.idCurso = idCurso;
        if (status != null) this.status = status;
    }

    @Override
    public String getIdentificacao() { return ra; }

    public int getIdAluno() { return idAluno; }
    public void setIdAluno(int idAluno) { this.idAluno = idAluno; }
    public String getRa() { return ra; }
    public void setRa(String ra) { this.ra = ra; }
    public int getIdade() { return idade; }
    public void setIdade(int idade) { this.idade = idade; }
    public LocalDate getDataNascimento() { return dataNascimento; }
    public void setDataNascimento(LocalDate dataNascimento) { this.dataNascimento = dataNascimento; }
    public int getSemestre() { return semestre; }
    public void setSemestre(int semestre) { this.semestre = semestre; }
    public int getIdCurso() { return idCurso; }
    public void setIdCurso(int idCurso) { this.idCurso = idCurso; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    @Override
    public String toString() { return idAluno + " | " + getIdentificacao() + " | " + getNome() + " | " + status; }
}
