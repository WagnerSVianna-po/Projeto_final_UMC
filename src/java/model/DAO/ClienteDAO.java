/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model.DAO;

import java.sql.*;
import config.ConectaDB;
import java.util.ArrayList;
import java.util.List;
import model.Cliente;

/**
 *
 * @author Rodrigo Issamu - 17/10
 */
public class ClienteDAO {
    
    public boolean cadastrar(Cliente p_cliente) throws ClassNotFoundException{
        
        String sql = "INSERT INTO cliente (nome, empresa, fantasia, cnpj, telefone, endereco, bairro, cidade, estado) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = ConectaDB.conectar();
             PreparedStatement ps = conn.prepareStatement(sql);) {
            
            ps.setString(1, p_cliente.getNome());
            ps.setString(2, p_cliente.getEmpresa());
            ps.setString(3, p_cliente.getFantasia());
            ps.setString(4, p_cliente.getCnpj());
            ps.setString(5, p_cliente.getTelefone());
            ps.setString(6, p_cliente.getEndereco());
            ps.setString(7, p_cliente.getBairro());
            ps.setString(8, p_cliente.getCidade());
            ps.setString(9, p_cliente.getEstado());
            
            ps.executeUpdate();
            return true;
        } catch (SQLException ex) {
            System.out.println("Erro ao inserir cuto: " + ex.getMessage());
            return false;
        }
    }
    
    public List consultaGeral() throws SQLException, ClassNotFoundException {
        
        // Instaciando objetos
        List lst = new ArrayList();
        String sql = "Select * from cliente order by pk_id_cliente";
        
        try(Connection conn = ConectaDB.conectar();
            Statement stmt = conn.createStatement()) {
            
            ResultSet rs = stmt.executeQuery(sql);
            
            // Populando a lista com os dados do banco
            while(rs.next()) {
                Cliente c = new Cliente();
                c.setIdCliente(Integer.parseInt(rs.getString("pk_id_cliente")));
                c.setNome(rs.getString("nome"));
                c.setEmpresa(rs.getString("empresa"));
                c.setFantasia(rs.getString("fantasia"));
                c.setCnpj(rs.getString("cnpj"));
                c.setTelefone(rs.getString("telefone"));
                c.setEndereco(rs.getString("endereco"));
                c.setBairro(rs.getString("bairro"));
                c.setCidade(rs.getString("cidade"));
                c.setEstado(rs.getString("estado"));
                lst.add(c);
            }

            
        }catch (SQLException ex) {
        System.out.println("Erro ao consultar clientes: " + ex.getMessage());
        ex.printStackTrace(); // Mostra o erro real no console
        }
        return lst;
    }
    
    public Cliente consultaId(Cliente cli) throws SQLException, ClassNotFoundException {
        
        String sql = "Select * from cliente where pk_id_cliente = " + cli.getIdCliente();
        
        try(Connection conn = ConectaDB.conectar();
            Statement stmt = conn.createStatement()){
            
            ResultSet rs = stmt.executeQuery(sql);
            int n_reg = 0;
            while(rs.next()) {
                cli.setIdCliente(Integer.parseInt(rs.getString("pk_id_cliente")));
                cli.setNome(rs.getString("nome"));
                cli.setEmpresa(rs.getString("empresa"));
                cli.setFantasia(rs.getString("fantasia"));
                cli.setCnpj(rs.getString("cnpj"));
                cli.setTelefone(rs.getString("telefone"));
                cli.setEndereco(rs.getString("endereco"));
                cli.setBairro(rs.getString("bairro"));
                cli.setCidade(rs.getString("cidade"));
                cli.setEstado(rs.getString("estado"));
                n_reg++;
            }
            
            if(n_reg == 0 ) {
                return null;
            } else {
                return cli;
            }
        }catch (SQLException ex) {
        System.out.println("Erro ao consultar clientes: " + ex.getMessage());
        ex.printStackTrace(); // Mostra o erro real no console
    
        }
        return null;

    }
    public List consultaNome(Cliente p_cliente) throws SQLException, ClassNotFoundException {
        
        // Instaciando objetos
        List lst = new ArrayList();
        String sql = "Select pk_id_cliente, nome, empresa, fantasia, cnpj from Cliente where nome like ?";
        
        try(Connection conn = ConectaDB.conectar();
            PreparedStatement ps = conn.prepareStatement(sql)) {
           
            ps.setString(1, "%" + p_cliente.getNome()+ "%");
            
            ResultSet rs = ps.executeQuery();
            
            // Populando a lista com os dados do banco
            int n_reg = 0;
            while(rs.next()) {
                Cliente cli = new Cliente();
                cli.setIdCliente(Integer.parseInt(rs.getString("pk_id_cliente")));
                cli.setNome(rs.getString("nome"));
                cli.setEmpresa(rs.getString("empresa"));
                cli.setFantasia(rs.getString("fantasia"));
                cli.setCnpj(rs.getString("cnpj"));
                lst.add(cli);
                n_reg++;
            }
            
        }catch(SQLException ex){
            ex.printStackTrace();
            System.out.println("Erro ao consultar clientes: " + ex.getMessage());
            return null;
        }
        
        return lst;

    }
    public Cliente consultaNome2(Cliente cli) throws SQLException, ClassNotFoundException {
        
        String sql = "Select * from cliente where nome like ?";
        
        try(Connection conn = ConectaDB.conectar();
            PreparedStatement ps = conn.prepareStatement(sql);) {
            
            ps.setString(1, "%" + cli.getNome() + "%");
            ResultSet rs = ps.executeQuery();
            int n_reg = 0;
            while(rs.next()) {
                cli.setIdCliente(Integer.parseInt(rs.getString("pk_id_cliente")));
                cli.setNome(rs.getString("nome"));
                cli.setEmpresa(rs.getString("empresa"));
                cli.setFantasia(rs.getString("fantasia"));
                cli.setCnpj(rs.getString("cnpj"));
                cli.setTelefone(rs.getString("telefone"));
                cli.setEndereco(rs.getString("endereco"));
                cli.setBairro(rs.getString("bairro"));
                cli.setCidade(rs.getString("cidade"));
                cli.setEstado(rs.getString("estado"));
                n_reg++;
            }
            
            if(n_reg == 0 ) {
                return null;
            } else {
                return cli;
            }
        }catch (SQLException ex) {
        System.out.println("Erro ao consultar cliente: " + ex.getMessage());
        ex.printStackTrace(); // Mostra o erro real no console
    
        }
        return null;

    }
    
    public boolean alterar(Cliente p_cliente) throws ClassNotFoundException {
        String sql = "UPDATE cliente set nome = ?, empresa = ?, fantasia = ?, cnpj = ?, telefone = ?, endereco = ?, bairro = ?, cidade = ?, estado = ? where pk_id_cliente = ?";
        
        try (Connection conn = ConectaDB.conectar();
             PreparedStatement ps = conn.prepareStatement(sql);) {
            
            ps.setString(1, p_cliente.getNome());
            ps.setString(2, p_cliente.getEmpresa());
            ps.setString(3, p_cliente.getFantasia());
            ps.setString(4, p_cliente.getCnpj());
            ps.setString(5, p_cliente.getTelefone());
            ps.setString(6, p_cliente.getEndereco());
            ps.setString(7, p_cliente.getBairro());
            ps.setString(8, p_cliente.getCidade());
            ps.setString(9, p_cliente.getEstado());
            ps.setInt(10, p_cliente.getIdCliente());
            ps.executeUpdate();
            return true;
            
        }catch (SQLException ex) {
            System.out.println("Erro alterar dados: " + ex.getMessage());
            return false;
        }
    }
    
    public boolean excluir(int idCliente) throws SQLException, ClassNotFoundException {
        String sqlItens = "DELETE FROM item_pedido WHERE fk_id_pedido IN (SELECT pk_id_pedido FROM pedido WHERE fk_id_cliente = ?)";
        String sqlPedido = "DELETE FROM pedido WHERE fk_id_cliente = ?";
        String sqlCliente = "DELETE FROM cliente WHERE pk_id_cliente = ?";
        
        try(Connection conn = ConectaDB.conectar();
            PreparedStatement ps1 = conn.prepareStatement(sqlItens);    
            PreparedStatement ps2 = conn.prepareStatement(sqlPedido);
            PreparedStatement ps3 = conn.prepareStatement(sqlCliente);) {
            
            // Remove itens do pedido
            ps1.setInt(1, idCliente);
            ps1.executeUpdate();
            
            // Remove pedidos
            ps2.setInt(1, idCliente);
            ps2.executeUpdate();
            
            // Remove cliente
            ps3.setInt(1, idCliente);

            int linhas = ps3.executeUpdate();
            return linhas > 0;

        } 
    }

    
}