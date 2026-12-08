package dao;

import model.Curso;
import util.ConexaoBD;
import java.sql.*;
import java.util.*;

public class CursoDAO implements GenericDAO<Curso> {
    @Override
    public void inserir(Curso c) throws Exception {
        String sql = "INSERT INTO curso (nome, carga_horaria_total, turno) VALUES (?, ?, ?)";
        try (Connection con = ConexaoBD.getConexao(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, c.getNome());
            ps.setInt(2, c.getCargaHorariaTotal());
            ps.setString(3, c.getTurno());
            ps.executeUpdate();
        }
    }

    @Override
    public void atualizar(Curso c) throws Exception {
        String sql = "UPDATE curso SET nome=?, carga_horaria_total=?, turno=? WHERE id_curso=?";
        try (Connection con = ConexaoBD.getConexao(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, c.getNome());
            ps.setInt(2, c.getCargaHorariaTotal());
            ps.setString(3, c.getTurno());
            ps.setInt(4, c.getIdCurso());
            ps.executeUpdate();
        }
    }

    @Override
    public void excluir(int id) throws Exception {
        try (Connection con = ConexaoBD.getConexao(); PreparedStatement ps = con.prepareStatement("DELETE FROM curso WHERE id_curso=?")) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }

    @Override
    public Curso buscarPorId(int id) throws Exception {
        try (Connection con = ConexaoBD.getConexao(); PreparedStatement ps = con.prepareStatement("SELECT * FROM curso WHERE id_curso=?")) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            return rs.next() ? map(rs) : null;
        }
    }

    @Override
    public List<Curso> listarTodos() throws Exception {
        List<Curso> lista = new ArrayList<>();
        try (Connection con = ConexaoBD.getConexao(); ResultSet rs = con.createStatement().executeQuery("SELECT * FROM curso")) {
            while (rs.next()) lista.add(map(rs));
        }
        return lista;
    }

    private Curso map(ResultSet rs) throws SQLException {
        return new Curso(rs.getInt("id_curso"), rs.getString("nome"), rs.getInt("carga_horaria_total"), rs.getString("turno"));
    }
}
