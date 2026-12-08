package model;

public abstract class Pessoa {
    private String nome;
    private String cpf;
    private String email;

    public Pessoa() {}
    public Pessoa(String nome, String cpf, String email) {
        setNome(nome);
        setCpf(cpf);
        setEmail(email);
    }

    public abstract String getIdentificacao();

    public String getNome() { return nome; }
    public void setNome(String nome) { this.nome = nome; }

    public String getCpf() { return cpf; }
    public void setCpf(String cpf) {
        if (cpf == null || !cpf.matches("\\d{11}")) throw new IllegalArgumentException("CPF deve ter 11 digitos.");
        this.cpf = cpf;
    }

    public String getEmail() { return email; }
    public void setEmail(String email) {
        if (email == null || !email.contains("@")) throw new IllegalArgumentException("E-mail invalido.");
        this.email = email;
    }
}
