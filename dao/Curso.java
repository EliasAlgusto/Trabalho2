package model;

public class Curso {
    private int idCurso, cargaHorariaTotal;
    private String nome, turno;

    public Curso() {}
    public Curso(int idCurso, String nome, int cargaHorariaTotal, String turno) {
        this.idCurso = idCurso;
        this.nome = nome;
        this.cargaHorariaTotal = cargaHorariaTotal;
        this.turno = turno;
    }

    public int getIdCurso() { return idCurso; }
    public void setIdCurso(int idCurso) { this.idCurso = idCurso; }
    public String getNome() { return nome; }
    public void setNome(String nome) { this.nome = nome; }
    public int getCargaHorariaTotal() { return cargaHorariaTotal; }
    public void setCargaHorariaTotal(int cargaHorariaTotal) { this.cargaHorariaTotal = cargaHorariaTotal; }
    public String getTurno() { return turno; }
    public void setTurno(String turno) { this.turno = turno; }

    @Override
    public String toString() { return idCurso + " | " + nome + " (" + turno + ", " + cargaHorariaTotal + "h)"; }
}
