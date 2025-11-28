/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model.DAO;

import config.ConectaDB;
import model.ItensPedido;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.Cor;
import model.Produto;

/**
 *
 * @author Wagner Vianna 15/10
 */
public class ItensPedidoDAO {
    
    public boolean cadastrar(ItensPedido p_item) throws ClassNotFoundException {
        String sql = "INSERT INTO item_pedido (fk_id_pedido, fk_id_produto, fk_id_cor, quantidade, subtotal) VALUES (?,?,?,?,?)";
        
        try (Connection conn = ConectaDB.conectar();
              PreparedStatement ps = conn.prepareStatement(sql);) {
            
            ps.setInt(1, p_item.getId_pedido());
            ps.setInt(2, p_item.getProduto().getIdProduto());
            ps.setInt(3, p_item.getCor().getIdCor());
            ps.setInt(4, p_item.getQuantidade());
            ps.setDouble(5, p_item.getSubtotal());
            
            ps.executeUpdate();
            return true;
            
        } catch (SQLException ex) {
            System.out.println("Erro ao inserir itens: " + ex.getMessage());
            return false;
        }
    }
    
    public List<ItensPedido> listarPorPedido(int p_idPedido) throws ClassNotFoundException {
    List<ItensPedido> lista = new ArrayList<>();
    String sql = """
        SELECT i.*, p.*, c.nome as nomeCor 
        FROM item_pedido i 
        JOIN produto p ON i.fk_id_produto = p.pk_id_produto
        JOIN cor c ON i.fk_id_cor = c.pk_id_cor
        WHERE i.fk_id_pedido = ?
    """;
    try (Connection con = ConectaDB.conectar();
         PreparedStatement ps = con.prepareStatement(sql)) {
        ps.setInt(1, p_idPedido);
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            
            ItensPedido it = new ItensPedido();
            it.setId_item(rs.getInt("pk_id_item"));
            it.setQuantidade(rs.getInt("quantidade"));
            it.setSubtotal(rs.getDouble("subtotal"));
            
            Produto prod = new Produto();
            prod.setIdProduto(rs.getInt("pk_id_produto"));
            prod.setNome(rs.getString("nome"));
            prod.setTamanho(rs.getString("tamanho"));
            prod.setPreco(rs.getDouble("preco"));
            prod.setPeso(rs.getDouble("peso"));
            
            it.setProduto(prod);
            
            Cor cor = new Cor();
            cor.setNome(rs.getString("nomeCor"));
            
            it.setCor(cor);

            lista.add(it);
        }
    } catch (SQLException e) {
        e.printStackTrace();
    }
        return lista;
    }
    public boolean excluir(int p_idItem) throws SQLException, ClassNotFoundException {
    String sql = "DELETE FROM item_pedido WHERE pk_id_item = ?";

    try (Connection conn = ConectaDB.conectar();
         PreparedStatement ps = conn.prepareStatement(sql)) {

        ps.setInt(1, p_idItem);
        return ps.executeUpdate() > 0;
    }
}

    
}
