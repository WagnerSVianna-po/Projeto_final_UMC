/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author Wagner Vianna - 13/10
 */
public class Produto {
    
    private int idProduto;
    private String nome;
    private String tamanho;
    private double preco;
    private double peso;

    // Métodos Setters
    public void setIdProduto(int p_idProduto) {
        this.idProduto = p_idProduto;
    }
    public void setNome(String p_nome) {
        this.nome = p_nome;
    }
    public void setTamanho(String p_tamanho) {
        this.tamanho = p_tamanho;
    }
    public void setPreco(double p_preco) {
        this.preco = p_preco;
    }
    public void setPeso(double p_peso) {
        this.peso = p_peso;
    }

    // Métodos Getters
    public int getIdProduto() {
        return this.idProduto;
    }
    public String getNome() {
        return this.nome;
    }
    public String getTamanho() {
        return this.tamanho;
    }
    public double getPreco() {
        return this.preco;
    }
    public double getPeso() {
        return this.peso;
    }
    
}
