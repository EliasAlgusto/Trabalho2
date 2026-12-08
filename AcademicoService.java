package service;

import dao.*;
import model.*;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.util.*;

public class AcademicoService {
    public final CursoDAO cursoDAO = new CursoDAO();
    public final DisciplinaDAO disciplinaDAO = new DisciplinaDAO();
    public final ProfessorDAO professorDAO = new ProfessorDAO();
    public final AlunoDAO alunoDAO = new AlunoDAO();
    public final TurmaDAO turmaDAO = new TurmaDAO();
    public final MatriculaDAO matriculaDAO = new MatriculaDAO();

    public void executar(Acao acao, String okMsg) {
        try {
            acao.run();
            System.out.println(okMsg);
        } catch (SQLException e) {
            System.out.println("Regra de negocio/BD: " + e.getMessage());
        } catch (Exception e) {
            System.out.println("Erro: " + e.getMessage());
        }
    }

    public List<Matricula> obterHistoricoOrdenado(int idAluno) throws Exception {
        List<Matricula> hist = matriculaDAO.historicoAluno(idAluno);
        hist.sort(Comparator.comparing(Matricula::getSemestre, Comparator.nullsLast(String::compareTo))
            .thenComparing(Matricula::getDisciplina, Comparator.nullsLast(String::compareTo)));
        return hist;
    }

    public void matricular(int idAluno, int idTurma) {
        executar(() -> matriculaDAO.matricular(idAluno, idTurma), "Aluno matriculado com sucesso!");
    }

    public void lancarNotas(int idMatricula, BigDecimal n1, BigDecimal n2, int faltas) {
        executar(() -> matriculaDAO.lancarNotas(idMatricula, n1, n2, faltas), "Notas lancadas!");
    }

    public void lancarExame(int idMatricula, BigDecimal exame) {
        executar(() -> matriculaDAO.lancarExame(idMatricula, exame), "Exame lancado!");
    }

    @FunctionalInterface
    public interface Acao { void run() throws Exception; }
}
