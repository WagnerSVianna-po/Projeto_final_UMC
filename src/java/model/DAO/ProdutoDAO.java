/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model.DAO;

import java.sql.*;
import model.Produto;
import config.ConectaDB;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author Wagner Vianna - 13/10
 */
public class ProdutoDAO {
    public boolean cadastrar(Produto p_produto) throws ClassNotFoundException {
        String sql = "INSERT INTO produto (nome, tamanho, preco, peso) VALUES (?, ?, ?, ?)";

        try (Connection conn = ConectaDB.conectar();
             PreparedStatement ps = conn.prepareStatement(sql)) {

                ps.setString(1, p_produto.getNome());
                ps.setString(2, p_produto.getTamanho());
                ps.setDouble(3, p_produto.getPreco());
                ps.setDouble(4, p_produto.getPeso());

                ps.executeUpdate();
                return true;

        } catch (SQLException ex) {
            System.out.println("Erro ao inserir produto: " + ex.getMessage());
            return false;
        }
    }
    
    public List<Produto> consultaGeral() throws SQLException, ClassNotFoundException {
        
        // Instaciando objetos
        List<Produto> lst = new ArrayList();
        String sql = "Select * from produto order by pk_id_produto";
        
        try(Connection conn = ConectaDB.conectar();
            Statement stmt = conn.createStatement()) {
            
            ResultSet rs = stmt.executeQuery(sql);
            
            // Populando a lista com os dados do banco
            while(rs.next()) {
                Produto prod = new Produto();
                prod.setIdProduto(Integer.parseInt(rs.getString("pk_id_produto")));
                prod.setNome(rs.getString("nome"));
                prod.setTamanho(rs.getString("tamanho"));
                prod.setPreco(Double.parseDouble(rs.getString("preco")));
                prod.setPeso(Double.parseDouble(rs.getString("peso")));
                lst.add(prod);

            }
            
            
        }catch (SQLException ex) {
        System.out.println("Erro ao consultar produtos: " + ex.getMessage());
        }
        return lst;
    }
    
    public List consultaNome(Produto p_produto) throws SQLException, ClassNotFoundException {
        
        // Instaciando objetos
        List lst = new ArrayList();
        String sql = "Select * from produto where nome like ?";
        
        try(Connection conn = ConectaDB.conectar();
            PreparedStatement ps = conn.prepareStatement(sql)) {
           
            ps.setString(1, "%" + p_produto.getNome()+ "%");
            
            ResultSet rs = ps.executeQuery();
            
            
            // Populando a lista com os dados do banco
            int n_reg = 0;
            while(rs.next()) {
                Produto prod = new Produto();
                prod.setNome(rs.getString("nome"));
                prod.setTamanho(rs.getString("tamanho"));
                prod.setPreco(Double.parseDouble(rs.getString("preco")));
                prod.setPeso(Double.parseDouble(rs.getString("peso")));
                lst.add(prod);
                n_reg++;
            }
            
        }catch(SQLException ex){
            ex.printStackTrace();
            System.out.println("Erro ao inserir itens: " + ex.getMessage());
            return null;
        }
        
        return lst;

    }
    public List consultaId(Produto p_produto) throws SQLException, ClassNotFoundException {
        
        // Instaciando objetos
        List lst = new ArrayList();
        String sql = "Select * from produto where pk_id_produto = ?";
        
        try(Connection conn = ConectaDB.conectar();
            PreparedStatement ps = conn.prepareStatement(sql)) {
           
            ps.setInt(1, p_produto.getIdProduto());
            
            ResultSet rs = ps.executeQuery();
            
            
            // Populando a lista com os dados do banco
            int n_reg = 0;
            while(rs.next()) {
                Produto prod = new Produto();
                prod.setIdProduto(Integer.parseInt(rs.getString("pk_id_produto")));
                prod.setNome(rs.getString("nome"));
                prod.setTamanho(rs.getString("tamanho"));
                prod.setPreco(Double.parseDouble(rs.getString("preco")));
                prod.setPeso(Double.parseDouble(rs.getString("peso")));
                lst.add(prod);
                n_reg++;
            }
            
        }catch(SQLException ex){
            ex.printStackTrace();
            return null;
        }
        
        return lst;

    }
    
    public Produto buscarId(Produto p_idProduto) throws SQLException, ClassNotFoundException {
    Produto produto = null;
    String sql = "SELECT * FROM produto WHERE pk_id_produto = ?" ;

    try (Connection conn = ConectaDB.conectar();
        PreparedStatement ps = conn.prepareStatement(sql)) {
           
        ps.setInt(1, p_idProduto.getIdProduto());
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            produto = new Produto();
            produto.setIdProduto(rs.getInt("pk_id_produto"));
            produto.setNome(rs.getString("nome"));
            produto.setTamanho(rs.getString("tamanho"));
            produto.setPreco(rs.getDouble("preco"));
            produto.setPeso(rs.getDouble("peso"));
        }

        } catch (SQLException ex) {
        System.out.println("Erro ao buscar produto por ID: " + ex.getMessage());
        }

        return produto; // Retorna null se não encontrar
    }
    public Produto buscarId2(int p_idProduto) throws SQLException, ClassNotFoundException {
    Produto produto = null;
    String sql = "SELECT * FROM produto WHERE pk_id_produto = ?";

    try (Connection conn = ConectaDB.conectar();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        
        ps.setInt(1, p_idProduto);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            produto = new Produto();
            produto.setIdProduto(rs.getInt("pk_id_produto"));
            produto.setNome(rs.getString("nome"));
            produto.setTamanho(rs.getString("tamanho"));
            produto.setPreco(rs.getDouble("preco"));
            produto.setPeso(rs.getDouble("peso"));
        }else {
            throw new SQLException("Produto não encontrado para o ID " + p_idProduto);
        }

        } catch (SQLException ex) {
        System.out.println("Erro ao buscar produto por ID: " + ex.getMessage());
        }

        return produto; // Retorna null se não encontrar
    }
    
    public boolean alterar(Produto p_produto) throws ClassNotFoundException {
        String sql = "UPDATE produto set nome = ?, tamanho = ?, preco = ?, peso = ? where pk_id_produto = ?";
        
        try (Connection conn = ConectaDB.conectar();
             PreparedStatement ps = conn.prepareStatement(sql);) {
            
            ps.setString(1, p_produto.getNome());
            ps.setString(2, p_produto.getTamanho());
            ps.setDouble(3, p_produto.getPreco());
            ps.setDouble(4, p_produto.getPeso());
            ps.setInt(5, p_produto.getIdProduto());
            ps.executeUpdate();
            return true;
            
        }catch (SQLException ex) {
            System.out.println("Erro alterar dados: " + ex.getMessage());
            return false;
        }
    }
    
    public boolean excluir(int p_idProduto) throws SQLException, ClassNotFoundException {
        String sqlItens = "DELETE FROM item_pedido WHERE fk_id_produto = ?";
        String sqlProduto = "DELETE FROM produto WHERE pk_id_produto = ?";
        
        try(Connection conn = ConectaDB.conectar();
            PreparedStatement ps1 = conn.prepareStatement(sqlItens);    
            PreparedStatement ps2 = conn.prepareStatement(sqlProduto);) {
            
            // Remove itens do pedido
            ps1.setInt(1, p_idProduto);
            ps1.executeUpdate();
            
            // Remove produto
            ps2.setInt(1, p_idProduto);
            int linhas = ps2.executeUpdate();
            

            return linhas > 0;

        } 
    }
    
}

