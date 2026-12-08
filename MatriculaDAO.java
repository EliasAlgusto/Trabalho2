package dao;

import model.Matricula;
import util.ConexaoBD;
import java.math.BigDecimal;
import java.sql.*;
import java.util.*;

public class MatriculaDAO implements GenericDAO<Matricula> {
    @Override
    public void inserir(Matricula m) throws Exception {
        matricular(m.getIdAluno(), m.getIdTurma());
    }

    @Override
    public void atualizar(Matricula m) throws Exception {
        lancarNotas(m.getIdMatricula(), m.getN1(), m.getN2(), m.getFaltas());
    }

    @Override
    public void excluir(int id) throws Exception {
        try (Connection con = ConexaoBD.getConexao(); PreparedStatement ps = con.prepareStatement("DELETE FROM matricula WHERE id_matricula=?")) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }

    @Override
    public Matricula buscarPorId(int id) throws Exception {
        try (Connection con = ConexaoBD.getConexao(); PreparedStatement ps = con.prepareStatement("SELECT * FROM matricula WHERE id_matricula=?")) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            return rs.next() ? map(rs) : null;
        }
    }

    @Override
    public List<Matricula> listarTodos() throws Exception {
        List<Matricula> lista = new ArrayList<>();
        try (Connection con = ConexaoBD.getConexao(); ResultSet rs = con.createStatement().executeQuery("SELECT * FROM matricula")) {
            while (rs.next()) lista.add(map(rs));
        }
        return lista;
    }

    public void matricular(int idAluno, int idTurma) throws Exception {
        try (Connection con = ConexaoBD.getConexao(); CallableStatement cs = con.prepareCall("{CALL sp_matricular_aluno(?, ?)}")) {
            cs.setInt(1, idAluno);
            cs.setInt(2, idTurma);
            cs.execute();
        }
    }

    public void lancarNotas(int idMatricula, BigDecimal n1, BigDecimal n2, int faltas) throws Exception {
        try (Connection con = ConexaoBD.getConexao(); CallableStatement cs = con.prepareCall("{CALL sp_lancar_notas(?, ?, ?, ?)}")) {
            cs.setInt(1, idMatricula);
            cs.setBigDecimal(2, n1);
            cs.setBigDecimal(3, n2);
            cs.setInt(4, faltas);
            cs.execute();
        }
    }

    public void lancarExame(int idMatricula, BigDecimal exame) throws Exception {
        try (Connection con = ConexaoBD.getConexao(); CallableStatement cs = con.prepareCall("{CALL sp_lancar_exame(?, ?)}")) {
            cs.setInt(1, idMatricula);
            cs.setBigDecimal(2, exame);
            cs.execute();
        }
    }

    public List<Matricula> historicoAluno(int idAluno) throws Exception {
        List<Matricula> lista = new ArrayList<>();
        try (Connection con = ConexaoBD.getConexao(); CallableStatement cs = con.prepareCall("{CALL sp_historico_aluno(?)}")) {
            cs.setInt(1, idAluno);
            ResultSet rs = cs.executeQuery();
            while (rs.next()) {
                Matricula m = new Matricula();
                m.setSemestre(rs.getString("semestre"));
                m.setDisciplina(rs.getString("disciplina"));
                m.setN1(rs.getBigDecimal("n1"));
                m.setN2(rs.getBigDecimal("n2"));
                m.setExame(rs.getBigDecimal("exame"));
                m.setMediaFinal(rs.getBigDecimal("media_final"));
                m.setFaltas(rs.getInt("faltas"));
                m.setSituacao(rs.getString("situacao"));
                lista.add(m);
            }
        }
        return lista;
    }

    public List<String> consultarView(String sql) throws Exception {
        List<String> linhas = new ArrayList<>();
        try (Connection con = ConexaoBD.getConexao(); ResultSet rs = con.createStatement().executeQuery(sql)) {
            int cols = rs.getMetaData().getColumnCount();
            while (rs.next()) {
                StringBuilder sb = new StringBuilder();
                for (int i = 1; i <= cols; i++) {
                    sb.append(rs.getMetaData().getColumnLabel(i)).append("=").append(rs.getString(i));
                    if (i < cols) sb.append(" | ");
                }
                linhas.add(sb.toString());
            }
        }
        return linhas;
    }

    private Matricula map(ResultSet rs) throws SQLException {
        return new Matricula(rs.getInt("id_matricula"), rs.getInt("id_aluno"), rs.getInt("id_turma"),
            rs.getDate("data_matricula").toLocalDate(), rs.getBigDecimal("n1"), rs.getBigDecimal("n2"),
            rs.getBigDecimal("exame"), rs.getInt("faltas"), rs.getBigDecimal("media_final"), rs.getString("situacao"));
    }
}
