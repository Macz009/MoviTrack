package modelo;

import java.sql.Timestamp;

public class Repartidor {

    private int idRepartidor;
    private String dni;
    private String nombres;
    private String licencia;
    private String telefono;
    private String unidad;
    private String estado;
    private Timestamp ultimaActualizacion;

    private int idPedidoActual;
    private String clientePedidoActual;

    public Repartidor() {
    }

    public int getIdRepartidor() {
        return idRepartidor;
    }

    public void setIdRepartidor(int idRepartidor) {
        this.idRepartidor = idRepartidor;
    }

    public String getDni() {
        return dni;
    }

    public void setDni(String dni) {
        this.dni = dni;
    }

    public String getNombres() {
        return nombres;
    }

    public void setNombres(String nombres) {
        this.nombres = nombres;
    }

    public String getLicencia() {
        return licencia;
    }

    public void setLicencia(String licencia) {
        this.licencia = licencia;
    }

    public String getTelefono() {
        return telefono;
    }

    public void setTelefono(String telefono) {
        this.telefono = telefono;
    }

    public String getUnidad() {
        return unidad;
    }

    public void setUnidad(String unidad) {
        this.unidad = unidad;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public Timestamp getUltimaActualizacion() {
        return ultimaActualizacion;
    }

    public void setUltimaActualizacion(
            Timestamp ultimaActualizacion
    ) {
        this.ultimaActualizacion = ultimaActualizacion;
    }

    public int getIdPedidoActual() {
        return idPedidoActual;
    }

    public void setIdPedidoActual(
            int idPedidoActual
    ) {
        this.idPedidoActual = idPedidoActual;
    }

    public String getClientePedidoActual() {
        return clientePedidoActual;
    }

    public void setClientePedidoActual(
            String clientePedidoActual
    ) {
        this.clientePedidoActual = clientePedidoActual;
    }
}