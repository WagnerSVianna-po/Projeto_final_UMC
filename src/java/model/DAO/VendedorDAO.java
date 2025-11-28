package model.DAO;

import config.ConectaDB;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.Vendedor;

/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */

/**
 *
 * @author MathO
 */
public class VendedorDAO {
    
        public boolean cadastrar(Vendedor p_vendedor) throws ClassNotFoundException{
        
        String sql = "INSERT INTO vendedor (nome, email, telefone) VALUES (?, ?, ?)";
        
        try (Connection conn = ConectaDB.conectar();
             PreparedStatement ps = conn.prepareStatement(sql);) {
            
            ps.setString(1, p_vendedor.getNome());
            ps.setString(2, p_vendedor.getEmail());
            ps.setString(3, p_vendedor.getTelefone());

            ps.executeUpdate();
            return true;
        } catch (SQLException ex) {
            System.out.println("Erro ao inserir vendedor: " + ex.getMessage());
            return false;
        }
    }
        
        public List<Vendedor> consultaGeral() throws SQLException, ClassNotFoundException {
        
        // Instaciando objetos
        List lst = new ArrayList();
        String sql = "Select * from vendedor order by pk_id_vendedor";
        
        try(Connection conn = ConectaDB.conectar();
            Statement stmt = conn.createStatement()) {
            
            ResultSet rs = stmt.executeQuery(sql);
            
            // Populando a lista com os dados do banco
            while(rs.next()) {
                Vendedor ven = new Vendedor();
                ven.setIdVendedor(Integer.parseInt(rs.getString("pk_id_vendedor")));
                ven.setNome(rs.getString("nome"));
                ven.setEmail(rs.getString("email"));
                ven.setTelefone(rs.getString("telefone"));
                lst.add(ven);
            }

            
        }catch (SQLException ex) {
        System.out.println("Erro ao consultar vendedores: " + ex.getMessage());
        ex.printStackTrace(); // Mostra o erro real no console
        }
        return lst;
    }
        
 
        public boolean alterar(Vendedor p_vendedor) throws ClassNotFoundException {
        //            update vendedor set nome = "Clara Souza" where id_vendedor = 1;
        String sql = "UPDATE vendedor set nome = ?, email = ?, telefone = ? where pk_id_vendedor = ?";
        
        try (Connection conn = ConectaDB.conectar();
             PreparedStatement ps = conn.prepareStatement(sql);) {
            
            ps.setInt(4, p_vendedor.getIdVendedor());
            ps.setString(1, p_vendedor.getNome());
            ps.setString(2, p_vendedor.getEmail());
            ps.setString(3, p_vendedor.getTelefone());
            ps.executeUpdate();
            return true;
            
        }catch (SQLException ex) {
            System.out.println("Erro alterar dados: " + ex.getMessage());
            return false;
        }
    }
        
        public Vendedor consultaId(Vendedor ven) throws SQLException, ClassNotFoundException {
        
        String sql = "Select * from vendedor where pk_id_vendedor = " + ven.getIdVendedor();
        
        try(Connection conn = ConectaDB.conectar();
            Statement stmt = conn.createStatement()){
            
            ResultSet rs = stmt.executeQuery(sql);
            int n_reg = 0;
            while(rs.next()) {
                ven.setIdVendedor(Integer.parseInt(rs.getString("pk_id_vendedor")));
                ven.setNome(rs.getString("nome"));
                ven.setEmail(rs.getString("email"));
                ven.setTelefone(rs.getString("telefone"));
                n_reg++;
            }
            
            if(n_reg == 0 ) {
                return null;
            } else {
                return ven;
            }
        }catch (SQLException ex) {
        System.out.println("Erro ao consultar vendedores: " + ex.getMessage());
        ex.printStackTrace(); // Mostra o erro real no console
    
        }
        return null;

    }
    public boolean excluir(int p_idVendedor) throws SQLException, ClassNotFoundException {
        String sqlItens = "DELETE FROM item_pedido WHERE fk_id_pedido IN (SELECT pk_id_pedido FROM pedido WHERE fk_id_vendedor = ?)";
        String sqlPedido = "DELETE FROM pedido WHERE fk_id_vendedor = ?";
        String sqlVendedor = "DELETE FROM vendedor WHERE pk_id_vendedor = ?";

        try(Connection conn = ConectaDB.conectar();
            PreparedStatement ps1 = conn.prepareStatement(sqlItens);    
            PreparedStatement ps2 = conn.prepareStatement(sqlPedido);
            PreparedStatement ps3 = conn.prepareStatement(sqlVendedor);) {

            // Remove itens do vendedor
            ps1.setInt(1, p_idVendedor);
            ps1.executeUpdate();

            // Remove vendedors
            ps2.setInt(1, p_idVendedor);
            ps2.executeUpdate();
            
            //Remove vendedor
            ps3.setInt(1, p_idVendedor);
            int linhas = ps3.executeUpdate();
            
            return linhas > 0;

        } 
    }

    
}
