package model.dto;

public class ReporteDTO {
    private String nombre;
    private int valor;
    private double monto;

    public ReporteDTO() {}

    public ReporteDTO(String nombre, int valor) {
        this.nombre = nombre;
        this.valor = valor;
    }

    public ReporteDTO(String nombre, int valor, double monto) {
        this.nombre = nombre;
        this.valor = valor;
        this.monto = monto;
    }

    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }
    
    public int getValor() { return valor; }
    public void setValor(int valor) { this.valor = valor; }
    
    public double getMonto() { return monto; }
    public void setMonto(double monto) { this.monto = monto; }
}