package dao;

import model.Aluno;
import util.ConexaoBD;
import java.sql.*;
import java.util.*;

public class AlunoDAO implements GenericDAO<Aluno> {
    @Override
    public void inserir(Aluno a) throws Exception {
        String sql = "INSERT INTO aluno (ra, nome, idade, data_de_nacimento, cpf, e_mail, semestre, id_curso, status) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = ConexaoBD.getConexao(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, a.getRa());
            ps.setString(2, a.getNome());
            ps.setInt(3, a.getIdade());
            ps.setDate(4, java.sql.Date.valueOf(a.getDataNascimento()));
            ps.setString(5, a.getCpf());
            ps.setString(6, a.getEmail());
            ps.setInt(7, a.getSemestre());
            ps.setInt(8, a.getIdCurso());
            ps.setString(9, a.getStatus());
            ps.executeUpdate();
        }
    }

    @Override
    public void atualizar(Aluno a) throws Exception {
        String sql = "UPDATE aluno SET ra=?, nome=?, idade=?, data_de_nacimento=?, cpf=?, e_mail=?, semestre=?, id_curso=?, status=? WHERE id_aluno=?";
        try (Connection con = ConexaoBD.getConexao(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, a.getRa());
            ps.setString(2, a.getNome());
            ps.setInt(3, a.getIdade());
            ps.setDate(4, java.sql.Date.valueOf(a.getDataNascimento()));
            ps.setString(5, a.getCpf());
            ps.setString(6, a.getEmail());
            ps.setInt(7, a.getSemestre());
            ps.setInt(8, a.getIdCurso());
            ps.setString(9, a.getStatus());
            ps.setInt(10, a.getIdAluno());
            ps.executeUpdate();
        }
    }

    @Override
    public void excluir(int id) throws Exception {
        try (Connection con = ConexaoBD.getConexao(); PreparedStatement ps = con.prepareStatement("DELETE FROM aluno WHERE id_aluno=?")) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }

    @Override
    public Aluno buscarPorId(int id) throws Exception {
        try (Connection con = ConexaoBD.getConexao(); PreparedStatement ps = con.prepareStatement("SELECT * FROM aluno WHERE id_aluno=?")) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            return rs.next() ? map(rs) : null;
        }
    }

    @Override
    public List<Aluno> listarTodos() throws Exception {
        List<Aluno> lista = new ArrayList<>();
        try (Connection con = ConexaoBD.getConexao(); ResultSet rs = con.createStatement().executeQuery("SELECT * FROM aluno")) {
            while (rs.next()) lista.add(map(rs));
        }
        return lista;
    }

    private Aluno map(ResultSet rs) throws SQLException {
        return new Aluno(rs.getInt("id_aluno"), rs.getString("ra"), rs.getString("nome"),
            rs.getInt("idade"), rs.getDate("data_de_nacimento").toLocalDate(), rs.getString("cpf"),
            rs.getString("e_mail"), rs.getInt("semestre"), rs.getInt("id_curso"), rs.getString("status"));
    }
}
