/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author 
 */
public class Pedido {
    private int idPedido;
    private int idCliente;
    private int idVendedor;
    private String data;
    private double valorTotal;
    private String formaPagamento;
    private String descricao;
    private String nomeCliente;
    private String nomeVendedor;
    private Cliente cliente;

    //Setters
    public void setIdPedido(int p_idPedido) {
        this.idPedido = p_idPedido;
    }

    public void setIdCliente(int p_idCliente) {
        this.idCliente = p_idCliente;
    }
    
    public void setIdVendedor(int p_idVendedor) {
        this.idVendedor = p_idVendedor;
    }

    public void setData(String p_data) {
        this.data = p_data;
    }

    public void setValorTotal(double p_valorTotal) {
        this.valorTotal = p_valorTotal;
    }

    public void setFormaPagamento(String p_formaPagamento) {
        this.formaPagamento = p_formaPagamento;
    }

    public void setDescricao(String p_descricao) {
        if(p_descricao == null){
            this.descricao = "Sem descrição";
        }else{
        this.descricao = p_descricao;
        }
    }
    public void setNomeCliente(String p_nomeCliente) {
        this.nomeCliente = p_nomeCliente;
    }
    
    public void setNomeVendedor(String p_nomeVendedor) {
        if(p_nomeVendedor == null){
            this.nomeVendedor = "Sem Vendedor";
        }else{
        this.nomeVendedor = p_nomeVendedor;
        }
    }
    public void setCliente(Cliente p_cliente) {
        this.cliente = p_cliente;
    }

    
    //Getters

    public int getIdPedido() {
        return this.idPedido;
    }

    public int getIdCliente() {
        return this.idCliente;
    }
    public int getIdVendedor() {
        return this.idVendedor;
    }

    public String getData() {
        return this.data;
    }

    public double getValorTotal() {
        return this.valorTotal;
    }

    public String getFormaPagamento() {
        return this.formaPagamento;
    }

    public String getDescricao() {
        return this.descricao;
    }
    
    public String getNomeCliente() {
        return this.nomeCliente;
    }
    
    public String getNomeVendedor() {
        return this.nomeVendedor;
    }
    
    public Cliente getCliente() {
        return this.cliente;
    }
    
    
      
}
