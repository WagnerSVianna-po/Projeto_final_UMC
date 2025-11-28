/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author Wagner Vianna - 15/10
 */
public class ItensPedido {
    
    private int id_item;
    private int id_pedido;
    private int quantidade;
    private double subtotal;
    
    private Produto produto;
    private Cor cor;

    // Método setters
    public void setId_item(int p_id_item) {
        this.id_item = p_id_item;
    }

    public void setId_pedido(int p_id_pedido) {
        this.id_pedido = p_id_pedido;
    }

    public void setQuantidade(int p_quantidade) {
        this.quantidade = p_quantidade;
    }
    
    public void setSubtotal(double p_subtotal) {
        this.subtotal = p_subtotal;
    }
    public void setProduto(Produto p_produto) {
        this.produto = p_produto;
    }
    public void setCor(Cor p_cor) {
        this.cor = p_cor;
    }
    

    //Método getters
    public int getId_item() {
        return this.id_item;
    }

    public int getId_pedido() {
        return this.id_pedido;
    }

    public int getQuantidade() {
        return this.quantidade;
    }
    
    public double getSubtotal() {
        return this.subtotal;
    }
    
    public Produto getProduto() {
            return this.produto;
    }
    public Cor getCor() {
        return this.cor;
    }
    
    public ItensPedido() {
    this.produto = new Produto();
    this.cor = new Cor();
}

}
