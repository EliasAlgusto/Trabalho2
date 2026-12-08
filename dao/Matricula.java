package model;

import java.math.BigDecimal;
import java.time.LocalDate;

public class Matricula {
    private int idMatricula, idAluno, idTurma, faltas;
    private LocalDate dataMatricula;
    private BigDecimal n1, n2, exame, mediaFinal;
    private String situacao, semestre, disciplina;

    public Matricula() {}
    public Matricula(int idMatricula, int idAluno, int idTurma, LocalDate dataMatricula,
                     BigDecimal n1, BigDecimal n2, BigDecimal exame, int faltas,
                     BigDecimal mediaFinal, String situacao) {
        this.idMatricula = idMatricula;
        this.idAluno = idAluno;
        this.idTurma = idTurma;
        this.dataMatricula = dataMatricula;
        this.n1 = n1;
        this.n2 = n2;
        this.exame = exame;
        this.faltas = faltas;
        this.mediaFinal = mediaFinal;
        this.situacao = situacao;
    }

    public int getIdMatricula() { return idMatricula; }
    public void setIdMatricula(int idMatricula) { this.idMatricula = idMatricula; }
    public int getIdAluno() { return idAluno; }
    public void setIdAluno(int idAluno) { this.idAluno = idAluno; }
    public int getIdTurma() { return idTurma; }
    public void setIdTurma(int idTurma) { this.idTurma = idTurma; }
    public LocalDate getDataMatricula() { return dataMatricula; }
    public void setDataMatricula(LocalDate dataMatricula) { this.dataMatricula = dataMatricula; }
    public BigDecimal getN1() { return n1; }
    public void setN1(BigDecimal n1) { this.n1 = n1; }
    public BigDecimal getN2() { return n2; }
    public void setN2(BigDecimal n2) { this.n2 = n2; }
    public BigDecimal getExame() { return exame; }
    public void setExame(BigDecimal exame) { this.exame = exame; }
    public int getFaltas() { return faltas; }
    public void setFaltas(int faltas) { this.faltas = faltas; }
    public BigDecimal getMediaFinal() { return mediaFinal; }
    public void setMediaFinal(BigDecimal mediaFinal) { this.mediaFinal = mediaFinal; }
    public String getSituacao() { return situacao; }
    public void setSituacao(String situacao) { this.situacao = situacao; }
    public String getSemestre() { return semestre; }
    public void setSemestre(String semestre) { this.semestre = semestre; }
    public String getDisciplina() { return disciplina; }
    public void setDisciplina(String disciplina) { this.disciplina = disciplina; }

    @Override
    public String toString() {
        return (semestre != null ? semestre + " | " + disciplina : "Mat#" + idMatricula) +
               " | N1=" + n1 + " N2=" + n2 + " Ex=" + exame + " MF=" + mediaFinal +
               " Faltas=" + faltas + " | " + situacao;
    }
}
