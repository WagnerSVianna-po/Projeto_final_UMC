/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author Rodrigo Issamu - 16/10
 */
public class Cliente {
    private int idCliente;
    private String nome;
    private String empresa;
    private String fantasia;
    private String cnpj;
    private String telefone;
    private String endereco;
    private String bairro;
    private String cidade;
    private String estado;
    
    
    // Setter
    public void setIdCliente(int p_idCliente) {
        this.idCliente = p_idCliente;
    }

    public void setNome(String p_nome) {
        this.nome = p_nome;
    }

    public void setEmpresa(String p_empresa) {
        this.empresa = p_empresa;
    }

    public void setFantasia(String p_fantasia) {
        this.fantasia = p_fantasia;
    }

    public void setCnpj(String p_cnpj) {
        this.cnpj = p_cnpj;
    }

    public void setTelefone(String p_telefone) {
        this.telefone = p_telefone;
    }

    public void setEndereco(String p_endereco) {
        this.endereco = p_endereco;
    }

    public void setBairro(String p_bairro) {
        this.bairro = p_bairro;
    }

    public void setCidade(String p_cidade) {
        this.cidade = p_cidade;
    }

    public void setEstado(String p_estado) {
        this.estado = p_estado;
    }

    //Getters
    public int getIdCliente() {
        return this.idCliente;
    }

    public String getNome() {
        return this.nome;
    }

    public String getEmpresa() {
        return this.empresa;
    }

    public String getFantasia() {
        return this.fantasia;
    }

    public String getCnpj() {
        return this.cnpj;
    }

    public String getTelefone() {
        return this.telefone;
    }

    public String getEndereco() {
        return this.endereco;
    }

    public String getBairro() {
        return this.bairro;
    }

    public String getCidade() {
        return this.cidade;
    }

    public String getEstado() {
        return this.estado;
    }
}
