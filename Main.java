package view;

import model.*;
import service.AcademicoService;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.Scanner;

public class Main {
    private static final Scanner sc = new Scanner(System.in);
    private static final AcademicoService srv = new AcademicoService();

    public static void main(String[] args) {
        int op;
        do {
            System.out.println("\n=== SGA ===\n1. Cadastros\n2. Matricular aluno\n3. Lancar notas / exame\n4. Relatorios\n5. Sair");
            op = lerInt("Opcao: ");
            switch (op) {
                case 1 -> menuCadastros();
                case 2 -> srv.matricular(lerInt("ID Aluno: "), lerInt("ID Turma: "));
                case 3 -> menuNotas();
                case 4 -> menuRelatorios();
            }
        } while (op != 5);
    }

    private static void menuCadastros() {
        System.out.println("1.Curso 2.Disciplina 3.Professor 4.Aluno 5.Turma");
        int op = lerInt("Tipo: ");
        srv.executar(() -> {
            switch (op) {
                case 1 -> srv.cursoDAO.inserir(new Curso(0, ler("Nome: "), lerInt("Carga horaria: "), ler("Turno (Matutino/Vespertino/Noturno): ")));
                case 2 -> srv.disciplinaDAO.inserir(new Disciplina(0, lerInt("ID Curso: "), ler("Nome: "), lerInt("Carga horaria: "), lerInt("Periodo: ")));
                case 3 -> srv.professorDAO.inserir(new Professor(0, ler("Nome: "), ler("CPF (11 dig): "), ler("E-mail: "), ler("Titulacao: "), LocalDate.parse(ler("Admissao (AAAA-MM-DD): "))));
                case 4 -> srv.alunoDAO.inserir(new Aluno(0, ler("RA: "), ler("Nome: "), lerInt("Idade: "), LocalDate.parse(ler("Nascimento (AAAA-MM-DD): ")), ler("CPF (11 dig): "), ler("E-mail: "), lerInt("Semestre: "), lerInt("ID Curso: "), "Ativo"));
                case 5 -> srv.turmaDAO.inserir(new Turma(0, lerInt("ID Disciplina: "), lerInt("ID Professor: "), ler("Semestre (ex 2026.2): "), lerInt("Vagas: "), lerInt("Total aulas: ")));
            }
        }, "Cadastro realizado!");
    }

    private static void menuNotas() {
        int tipo = lerInt("1.N1/N2/Faltas  2.Exame: ");
        int idMat = lerInt("ID Matricula: ");
        if (tipo == 1) srv.lancarNotas(idMat, new BigDecimal(ler("N1: ")), new BigDecimal(ler("N2: ")), lerInt("Faltas: "));
        else srv.lancarExame(idMat, new BigDecimal(ler("Exame: ")));
    }

    private static void menuRelatorios() {
        int op = lerInt("1.Lotacao turmas  2.Desempenho turmas  3.Boletim geral  4.Historico aluno: ");
        srv.executar(() -> {
            switch (op) {
                case 1 -> srv.matriculaDAO.consultarView("SELECT * FROM vw_turmas_lotacao").forEach(System.out::println);
                case 2 -> srv.matriculaDAO.consultarView("SELECT * FROM vw_desempenho_turma").forEach(System.out::println);
                case 3 -> srv.matriculaDAO.consultarView("SELECT * FROM vw_boletim").forEach(System.out::println);
                case 4 -> srv.obterHistoricoOrdenado(lerInt("ID Aluno: ")).forEach(System.out::println);
            }
        }, "");
    }

    private static String ler(String msg) { System.out.print(msg); return sc.nextLine().trim(); }
    private static int lerInt(String msg) { return Integer.parseInt(ler(msg)); }
}
