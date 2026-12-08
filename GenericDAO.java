package dao;

import java.util.List;

public interface GenericDAO<T> {
    void inserir(T obj) throws Exception;
    void atualizar(T obj) throws Exception;
    void excluir(int id) throws Exception;
    T buscarPorId(int id) throws Exception;
    List<T> listarTodos() throws Exception;
}
