/*
 * corck nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * corck nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model.DAO;

import config.ConectaDB;
import java.sql.*;

import java.util.ArrayList;
import java.util.List;
import model.Cor;
import model.Produto;

/**
 *
 * @author Wagner Vianna
 */
public class CorDAO {
    
    public List<Cor> consultaGeral() throws SQLException, ClassNotFoundException {
        
        // Instaciando objetos
        List<Cor> lst = new ArrayList();
        String sql = "Select * from cor order by pk_id_cor";
        
        try(Connection conn = ConectaDB.conectar();
            Statement stmt = conn.createStatement()) {
            
            ResultSet rs = stmt.executeQuery(sql);
            
            // Populando a lista com os dados do banco
            while(rs.next()) {
                Cor cor = new Cor();
                cor.setIdCor(Integer.parseInt(rs.getString("pk_id_cor")));
                cor.setNome(rs.getString("nome"));
                lst.add(cor);

            }
            
            
        }catch (SQLException ex) {
        System.out.println("Erro ao consultar cores: " + ex.getMessage());
        }
        return lst;
    }
    
    public boolean cadastrar(Cor p_cor) throws ClassNotFoundException{
        
        String sql = "INSERT INTO cor (nome) VALUES (?)";
        
        try (Connection conn = ConectaDB.conectar();
             PreparedStatement ps = conn.prepareStatement(sql);) {
            
            ps.setString(1, p_cor.getNome());
            
            ps.executeUpdate();
            return true;
        } catch (SQLException ex) {
            System.out.println("Erro ao inserir cor: " + ex.getMessage());
            return false;
        }
    }
    public boolean alterar(Cor p_cor) throws ClassNotFoundException {
        //            update cor set nome = "Clara Souza" where id_cor = 1;
        String sql = "UPDATE cor set nome = ? where pk_id_cor = ?";
        
        try (Connection conn = ConectaDB.conectar();
             PreparedStatement ps = conn.prepareStatement(sql);) {
            
            ps.setString(1, p_cor.getNome());
            ps.setInt(2, p_cor.getIdCor());
            ps.executeUpdate();
            return true;
            
        }catch (SQLException ex) {
            System.out.println("Erro alterar dados: " + ex.getMessage());
            return false;
        }
    }
    public Cor consultaId(Cor p_cor) throws SQLException, ClassNotFoundException {
        
        String sql = "Select * from cor where pk_id_cor = ?";
        
        try(Connection conn = ConectaDB.conectar();
            PreparedStatement ps = conn.prepareStatement(sql)){
            
            ps.setInt(1, p_cor.getIdCor());
            
            ResultSet rs = ps.executeQuery();
            int n_reg = 0;
            while(rs.next()) {
                p_cor.setIdCor(Integer.parseInt(rs.getString("pk_id_cor")));
                p_cor.setNome(rs.getString("nome"));
                n_reg++;
            }
            
            if(n_reg == 0 ) {
                return null;
            } else {
                return p_cor;
            }
        }catch (SQLException ex) {
        System.out.println("Erro ao consultar cores: " + ex.getMessage());
        ex.printStackTrace(); // Mostra o erro real no console
    
        }
        return null;

    }
    
    public boolean excluir(int p_idCor) throws SQLException, ClassNotFoundException {
        String sqlItens = "DELETE FROM item_pedido WHERE fk_id_cor = ?";
        String sqlCor = "DELETE FROM cor WHERE pk_id_cor = ?";
        
        try(Connection conn = ConectaDB.conectar();
            PreparedStatement ps1 = conn.prepareStatement(sqlItens);    
            PreparedStatement ps2 = conn.prepareStatement(sqlCor);) {
            
            // Remove itens do pedido
            ps1.setInt(1, p_idCor);
            ps1.executeUpdate();
            
            // Remove pedidos
            ps2.setInt(1, p_idCor);

            int linhas = ps2.executeUpdate();
            return linhas > 0;

        } 
    }
}
