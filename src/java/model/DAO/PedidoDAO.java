/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model.DAO;

import config.ConectaDB;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.Cliente;
import model.Pedido;

/**
 *
 * @author Wagner Vianna
 */
public class PedidoDAO {
    public int cadastrar(Pedido p_pedido) throws ClassNotFoundException {
        String sql = "INSERT INTO pedido (fk_id_cliente, data_pedido) VALUES (?,?)";
        int idGerado = -1;
        
        try (Connection conn = ConectaDB.conectar();
              PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);) {
            
            ps.setInt(1, p_pedido.getIdCliente());
            ps.setString(2, p_pedido.getData());
            
            ps.executeUpdate();
            
            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) {
                idGerado = rs.getInt(1);
            }
            
        } catch (SQLException ex) {
            System.out.println("Erro ao criar pedido: " + ex.getMessage());
        }
         return idGerado;
        
    }
    
    
    public List<Pedido> consultaGeral() throws SQLException, ClassNotFoundException {
    List<Pedido> lst = new ArrayList<>();

    String sql = """
        SELECT 
            p.pk_id_pedido,
            c.nome AS nome_cliente,
            v.nome as nome_vendedor,
            p.data_pedido,
            p.forma_pagamento,
            p.valor_total,
            p.descricao
        FROM pedido p
        INNER JOIN cliente c ON p.fk_id_cliente = c.pk_id_cliente
        LEFT JOIN vendedor v ON p.fk_id_vendedor = v.pk_id_vendedor
        ORDER BY p.pk_id_pedido;
    """;

    try (Connection conn = ConectaDB.conectar();
         Statement stmt = conn.createStatement();
         ResultSet rs = stmt.executeQuery(sql)) {

        while (rs.next()) {
            Pedido ped = new Pedido();
            ped.setIdPedido(rs.getInt("pk_id_pedido"));
            ped.setNomeCliente(rs.getString("nome_cliente"));
            ped.setNomeVendedor(rs.getString("nome_vendedor"));
            ped.setData(rs.getString("data_pedido"));
            ped.setFormaPagamento(rs.getString("forma_pagamento"));
            ped.setValorTotal(rs.getDouble("valor_total"));
            ped.setDescricao(rs.getString("descricao"));

            lst.add(ped);
        }

    } catch (SQLException ex) {
        System.out.println("Erro ao consultar pedidos: " + ex.getMessage());
    }

    return lst;
}

    public void atualizarTotal(int p_idPedido) throws SQLException, ClassNotFoundException {
        
        String sql = """
        UPDATE pedido p 
        SET p.valor_total = (
            SELECT SUM(i.subtotal) FROM item_pedido i WHERE i.fk_id_pedido = ?
        )
        WHERE p.pk_id_pedido = ?;
    """;
        
        try (Connection conn = ConectaDB.conectar();
              PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, p_idPedido);
            ps.setInt(2, p_idPedido);
            ps.executeUpdate();
        } catch (SQLException ex) {
        System.out.println("Erro ao consultar pedido: " + ex.getMessage());
    }
    }
    public void atualizaFinal(Pedido p_idPedido) throws SQLException, ClassNotFoundException {
        
        String sql = """
        UPDATE pedido  
        SET fk_id_vendedor = ?, forma_pagamento = ?, descricao = ?
        WHERE pk_id_pedido = ?;
    """;
        
        try (Connection conn = ConectaDB.conectar();
              PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, p_idPedido.getIdVendedor());
            ps.setString(2, p_idPedido.getFormaPagamento());
            ps.setString(3, p_idPedido.getDescricao());
            ps.setInt(4, p_idPedido.getIdPedido());
            ps.executeUpdate();
        } catch (SQLException ex) {
        System.out.println("Erro ao atualizar pedido: " + ex.getMessage());
        }
    }
    
    public Pedido consultaCompleta(Pedido ped) throws ClassNotFoundException, SQLException {
    
    String sql = "SELECT p.*, "
               + "c.nome AS nomeCliente, c.empresa, c.fantasia, c.cnpj, c.telefone, c.endereco, c.bairro, c.cidade, c.estado,"
               + "v.nome AS nomeVendedor "
               + "FROM pedido p "
               + "JOIN cliente c ON p.fk_id_cliente = c.pk_id_cliente "
               + "JOIN vendedor v ON p.fk_id_vendedor = v.pk_id_vendedor "
               + "WHERE p.pk_id_pedido = ?";

    try (Connection conn = ConectaDB.conectar();
         PreparedStatement ps = conn.prepareStatement(sql)) {

        ps.setInt(1, ped.getIdPedido());

        ResultSet rs = ps.executeQuery();

        if (rs.next()) {

            Pedido pedido = new Pedido();

            // ===== Dados do Pedido =====
            pedido.setIdPedido(rs.getInt("pk_id_pedido"));
            pedido.setData(rs.getString("data_pedido"));
            pedido.setFormaPagamento(rs.getString("forma_pagamento"));
            pedido.setValorTotal(rs.getDouble("valor_total"));
            pedido.setDescricao(rs.getString("descricao"));

            // ===== Dados do Cliente =====
            Cliente cli = new Cliente();
            
            cli.setNome(rs.getString("nomeCliente"));
            cli.setEmpresa(rs.getString("empresa"));
            cli.setFantasia(rs.getString("fantasia"));
            cli.setCnpj(rs.getString("cnpj"));
            cli.setTelefone(rs.getString("telefone"));
            cli.setEndereco(rs.getString("endereco"));
            cli.setBairro(rs.getString("bairro"));
            cli.setCidade(rs.getString("cidade"));
            cli.setEstado(rs.getString("estado"));
            
            pedido.setCliente(cli);

            // ===== Dados do Vendedor =====
            pedido.setNomeVendedor(rs.getString("nomeVendedor"));

            return pedido; // <-- Retorna o pedido completo
        }
    }

    return null; // Se não encontrar
}

    
    
}
