package model;

public class Turma {
    private int idTurma, idDisciplina, idProfessor, vagas, totalAulas;
    private String semestre;

    public Turma() {}
    public Turma(int idTurma, int idDisciplina, int idProfessor, String semestre, int vagas, int totalAulas) {
        this.idTurma = idTurma;
        this.idDisciplina = idDisciplina;
        this.idProfessor = idProfessor;
        this.semestre = semestre;
        this.vagas = vagas;
        this.totalAulas = totalAulas;
    }

    public int getIdTurma() { return idTurma; }
    public void setIdTurma(int idTurma) { this.idTurma = idTurma; }
    public int getIdDisciplina() { return idDisciplina; }
    public void setIdDisciplina(int idDisciplina) { this.idDisciplina = idDisciplina; }
    public int getIdProfessor() { return idProfessor; }
    public void setIdProfessor(int idProfessor) { this.idProfessor = idProfessor; }
    public String getSemestre() { return semestre; }
    public void setSemestre(String semestre) { this.semestre = semestre; }
    public int getVagas() { return vagas; }
    public void setVagas(int vagas) { this.vagas = vagas; }
    public int getTotalAulas() { return totalAulas; }
    public void setTotalAulas(int totalAulas) { this.totalAulas = totalAulas; }

    @Override
    public String toString() { return idTurma + " | Disc: " + idDisciplina + " | Sem: " + semestre + " | Vagas: " + vagas; }
}
