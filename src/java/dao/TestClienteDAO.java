package dao;

import java.util.ArrayList;
import modelo.Cliente;

public class TestClienteDAO {

    public static void main(String[] args) {

        ClienteDAO dao = new ClienteDAO();

        ArrayList<Cliente> lista = dao.listarClientes();

        for (Cliente c : lista) {
            System.out.println(c.getIdCliente() + " - " + c.getNombre());
        }
    }
}