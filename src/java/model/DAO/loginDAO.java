/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model.DAO;
import java.sql.*;
import config.ConectaDB;
import model.login;

/**
 *
 * @author alunocmc
 */
public class loginDAO {

    public boolean logar(String p_usuario, String p_senha) throws ClassNotFoundException{
        
        String sql = "SELECT * FROM usuarios WHERE email= ? and senha = MD5(?)";
       
        try (Connection conn = ConectaDB.conectar();
             PreparedStatement ps = conn.prepareStatement(sql);) {
            
            ps.setString(1, p_usuario);
            ps.setString(2, p_senha);
            
            ResultSet rs = ps.executeQuery();
            
            // Apresentar o resultado do "rs"
            int n_reg = 0;
            while (rs.next()){                                                                            
                n_reg++;
            }            
            conn.close();
            
            if (n_reg > 0){
                return true;
            }else{             
                return false;
            }            
        }catch(SQLException ex){
            return false;
        }        
    }


    public boolean cadastrar(login p_login) throws ClassNotFoundException{
        
        String sql = "INSERT INTO usuarios (nome, email, senha) VALUES (?, ?, MD5(?))";
        
        try (Connection conn = ConectaDB.conectar();
             PreparedStatement ps = conn.prepareStatement(sql);) {
            
            ps.setString(1, p_login.getNome());
            ps.setString(2, p_login.getEmail());
            ps.setString(3, p_login.getSenha());

            ps.executeUpdate();
            return true;
        } catch (SQLException ex) {
            System.out.println("Erro ao inserir cuto: " + ex.getMessage());
            return false;
        }
    }
    
}
