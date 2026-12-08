package dao;

import model.Disciplina;
import util.ConexaoBD;
import java.sql.*;
import java.util.*;

public class DisciplinaDAO implements GenericDAO<Disciplina> {
    @Override
    public void inserir(Disciplina d) throws Exception {
        String sql = "INSERT INTO disciplina (id_curso, nome, carga_horaria, periodo) VALUES (?, ?, ?, ?)";
        try (Connection con = ConexaoBD.getConexao(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, d.getIdCurso());
            ps.setString(2, d.getNome());
            ps.setInt(3, d.getCargaHoraria());
            ps.setInt(4, d.getPeriodo());
            ps.executeUpdate();
        }
    }

    @Override
    public void atualizar(Disciplina d) throws Exception {
        String sql = "UPDATE disciplina SET id_curso=?, nome=?, carga_horaria=?, periodo=? WHERE id_disciplina=?";
        try (Connection con = ConexaoBD.getConexao(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, d.getIdCurso());
            ps.setString(2, d.getNome());
            ps.setInt(3, d.getCargaHoraria());
            ps.setInt(4, d.getPeriodo());
            ps.setInt(5, d.getIdDisciplina());
            ps.executeUpdate();
        }
    }

    @Override
    public void excluir(int id) throws Exception {
        try (Connection con = ConexaoBD.getConexao(); PreparedStatement ps = con.prepareStatement("DELETE FROM disciplina WHERE id_disciplina=?")) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }

    @Override
    public Disciplina buscarPorId(int id) throws Exception {
        try (Connection con = ConexaoBD.getConexao(); PreparedStatement ps = con.prepareStatement("SELECT * FROM disciplina WHERE id_disciplina=?")) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            return rs.next() ? map(rs) : null;
        }
    }

    @Override
    public List<Disciplina> listarTodos() throws Exception {
        List<Disciplina> lista = new ArrayList<>();
        try (Connection con = ConexaoBD.getConexao(); ResultSet rs = con.createStatement().executeQuery("SELECT * FROM disciplina")) {
            while (rs.next()) lista.add(map(rs));
        }
        return lista;
    }

    private Disciplina map(ResultSet rs) throws SQLException {
        return new Disciplina(rs.getInt("id_disciplina"), rs.getInt("id_curso"),
            rs.getString("nome"), rs.getInt("carga_horaria"), rs.getInt("periodo"));
    }
}
