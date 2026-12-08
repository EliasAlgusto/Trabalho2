package model;

public class Disciplina {
    private int idDisciplina, idCurso, cargaHoraria, periodo;
    private String nome;

    public Disciplina() {}
    public Disciplina(int idDisciplina, int idCurso, String nome, int cargaHoraria, int periodo) {
        this.idDisciplina = idDisciplina;
        this.idCurso = idCurso;
        this.nome = nome;
        this.cargaHoraria = cargaHoraria;
        this.periodo = periodo;
    }

    public int getIdDisciplina() { return idDisciplina; }
    public void setIdDisciplina(int idDisciplina) { this.idDisciplina = idDisciplina; }
    public int getIdCurso() { return idCurso; }
    public void setIdCurso(int idCurso) { this.idCurso = idCurso; }
    public String getNome() { return nome; }
    public void setNome(String nome) { this.nome = nome; }
    public int getCargaHoraria() { return cargaHoraria; }
    public void setCargaHoraria(int cargaHoraria) { this.cargaHoraria = cargaHoraria; }
    public int getPeriodo() { return periodo; }
    public void setPeriodo(int periodo) { this.periodo = periodo; }

    @Override
    public String toString() { return idDisciplina + " | " + nome + " (Periodo " + periodo + ")"; }
}
