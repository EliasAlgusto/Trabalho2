package dao;

import model.Turma;
import util.ConexaoBD;
import java.sql.*;
import java.util.*;

public class TurmaDAO implements GenericDAO<Turma> {
    @Override
    public void inserir(Turma t) throws Exception {
        String sql = "INSERT INTO turma (id_disciplina, id_professor, semestre, vagas, total_aulas) VALUES (?, ?, ?, ?, ?)";
        try (Connection con = ConexaoBD.getConexao(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, t.getIdDisciplina());
            ps.setInt(2, t.getIdProfessor());
            ps.setString(3, t.getSemestre());
            ps.setInt(4, t.getVagas());
            ps.setInt(5, t.getTotalAulas());
            ps.executeUpdate();
        }
    }

    @Override
    public void atualizar(Turma t) throws Exception {
        String sql = "UPDATE turma SET id_disciplina=?, id_professor=?, semestre=?, vagas=?, total_aulas=? WHERE id_turma=?";
        try (Connection con = ConexaoBD.getConexao(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, t.getIdDisciplina());
            ps.setInt(2, t.getIdProfessor());
            ps.setString(3, t.getSemestre());
            ps.setInt(4, t.getVagas());
            ps.setInt(5, t.getTotalAulas());
            ps.setInt(6, t.getIdTurma());
            ps.executeUpdate();
        }
    }

    @Override
    public void excluir(int id) throws Exception {
        try (Connection con = ConexaoBD.getConexao(); PreparedStatement ps = con.prepareStatement("DELETE FROM turma WHERE id_turma=?")) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }

    @Override
    public Turma buscarPorId(int id) throws Exception {
        try (Connection con = ConexaoBD.getConexao(); PreparedStatement ps = con.prepareStatement("SELECT * FROM turma WHERE id_turma=?")) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            return rs.next() ? map(rs) : null;
        }
    }

    @Override
    public List<Turma> listarTodos() throws Exception {
        List<Turma> lista = new ArrayList<>();
        try (Connection con = ConexaoBD.getConexao(); ResultSet rs = con.createStatement().executeQuery("SELECT * FROM turma")) {
            while (rs.next()) lista.add(map(rs));
        }
        return lista;
    }

    private Turma map(ResultSet rs) throws SQLException {
        return new Turma(rs.getInt("id_turma"), rs.getInt("id_disciplina"), rs.getInt("id_professor"),
            rs.getString("semestre"), rs.getInt("vagas"), rs.getInt("total_aulas"));
    }
}
