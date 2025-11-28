/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author MathO
 */
public class Vendedor {

    private int idVendedor;
    private String nome;
    private String email;
    private String telefone;
    
    public int getIdVendedor() {
        return this.idVendedor;
    }

    public String getNome() {
        return this.nome;
    }

    public String getEmail() {
        return this.email;
    }

    public String getTelefone() {
        return this.telefone;
    }
    
    public void setIdVendedor(int p_idVendedor) {
        this.idVendedor = p_idVendedor;
    }

    public void setNome(String p_nome) {
        this.nome = p_nome;
    }

    public void setEmail(String p_email) {
        this.email = p_email;
    }

    public void setTelefone(String p_telefone) {
        this.telefone = p_telefone;
    }


}
