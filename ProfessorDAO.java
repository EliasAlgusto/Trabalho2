package dao;

import model.Professor;
import util.ConexaoBD;
import java.sql.*;
import java.util.*;

public class ProfessorDAO implements GenericDAO<Professor> {
    @Override
    public void inserir(Professor p) throws Exception {
        String sql = "INSERT INTO professor (nome, cpf, e_mail, titulacao, data_admissao) VALUES (?, ?, ?, ?, ?)";
        try (Connection con = ConexaoBD.getConexao(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, p.getNome());
            ps.setString(2, p.getCpf());
            ps.setString(3, p.getEmail());
            ps.setString(4, p.getTitulacao());
            ps.setDate(5, java.sql.Date.valueOf(p.getDataAdmissao()));
            ps.executeUpdate();
        }
    }

    @Override
    public void atualizar(Professor p) throws Exception {
        String sql = "UPDATE professor SET nome=?, cpf=?, e_mail=?, titulacao=?, data_admissao=? WHERE id_professor=?";
        try (Connection con = ConexaoBD.getConexao(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, p.getNome());
            ps.setString(2, p.getCpf());
            ps.setString(3, p.getEmail());
            ps.setString(4, p.getTitulacao());
            ps.setDate(5, java.sql.Date.valueOf(p.getDataAdmissao()));
            ps.setInt(6, p.getIdProfessor());
            ps.executeUpdate();
        }
    }

    @Override
    public void excluir(int id) throws Exception {
        try (Connection con = ConexaoBD.getConexao(); PreparedStatement ps = con.prepareStatement("DELETE FROM professor WHERE id_professor=?")) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }

    @Override
    public Professor buscarPorId(int id) throws Exception {
        try (Connection con = ConexaoBD.getConexao(); PreparedStatement ps = con.prepareStatement("SELECT * FROM professor WHERE id_professor=?")) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            return rs.next() ? map(rs) : null;
        }
    }

    @Override
    public List<Professor> listarTodos() throws Exception {
        List<Professor> lista = new ArrayList<>();
        try (Connection con = ConexaoBD.getConexao(); ResultSet rs = con.createStatement().executeQuery("SELECT * FROM professor")) {
            while (rs.next()) lista.add(map(rs));
        }
        return lista;
    }

    private Professor map(ResultSet rs) throws SQLException {
        return new Professor(rs.getInt("id_professor"), rs.getString("nome"), rs.getString("cpf"),
            rs.getString("e_mail"), rs.getString("titulacao"), rs.getDate("data_admissao").toLocalDate());
    }
}
