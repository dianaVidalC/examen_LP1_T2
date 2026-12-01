package entidades;

import java.sql.Date;

public class Sucursal {
	private String id;
	private String nombre;
	private String region;
	private String provincia;
	private String distrito;
	private String direccion;
	private Date fechaRegistro;
	private String gerente;
	private String dniGerente;
	private boolean estado;

	public Sucursal() {
	}

	public Sucursal(String id, String nombre, String region, String provincia, String distrito, String direccion,
			Date fechaRegistro, String gerente, String dniGerente, boolean estado) {
		super();
		this.id = id;
		this.nombre = nombre;
		this.region = region;
		this.provincia = provincia;
		this.distrito = distrito;
		this.direccion = direccion;
		this.fechaRegistro = fechaRegistro;
		this.gerente = gerente;
		this.dniGerente = dniGerente;
		this.estado = estado;
	}

	public String getId() {
		return id;
	}

	public String getNombre() {
		return nombre;
	}

	public String getRegion() {
		return region;
	}

	public String getProvincia() {
		return provincia;
	}

	public String getDistrito() {
		return distrito;
	}

	public String getDireccion() {
		return direccion;
	}

	public Date getFechaRegistro() {
		return fechaRegistro;
	}

	public String getGerente() {
		return gerente;
	}

	public String getDniGerente() {
		return dniGerente;
	}

	public boolean getEstado() {
		return estado;
	}

	public void setId(String id) {
		this.id = id;
	}

	public void setNombre(String nombre) {
		this.nombre = nombre;
	}

	public void setRegion(String region) {
		this.region = region;
	}

	public void setProvincia(String provincia) {
		this.provincia = provincia;
	}

	public void setDistrito(String distrito) {
		this.distrito = distrito;
	}

	public void setDireccion(String direccion) {
		this.direccion = direccion;
	}

	public void setFechaRegistro(Date fechaRegistro) {
		this.fechaRegistro = fechaRegistro;
	}

	public void setGerente(String gerente) {
		this.gerente = gerente;
	}

	public void setDniGerente(String dniGerente) {
		this.dniGerente = dniGerente;
	}

	public void setEstado(boolean estado) {
		this.estado = estado;
	}

}
