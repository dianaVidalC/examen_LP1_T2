package modelos;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import database.MysqlConexion;
import entidades.Sucursal;
import interfaces.SucursalInterface;

public class SucursalModel implements SucursalInterface {
	public int registrar(Sucursal sucursal) {
		int value = 0;
		
		Connection cn = null;
		PreparedStatement psm = null;
		
		try {
			cn = MysqlConexion.getConexion();
			String sql = "INSERT INTO sucursales VALUES (null, ?, ?, ?, ?, ?, ?, ?, ?, ?);";
			psm = cn.prepareStatement(sql);
			psm.setString(1, sucursal.getNombre());
			psm.setString(2, sucursal.getRegion());
			psm.setString(3, sucursal.getProvincia());
			psm.setString(4, sucursal.getDistrito());
			psm.setString(5, sucursal.getDireccion());
			psm.setDate(6, sucursal.getFechaRegistro());
			psm.setString(7, sucursal.getGerente());
			psm.setString(8, sucursal.getDniGerente());
			psm.setBoolean(9, sucursal.getEstado());

			value = psm.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			try {
				if(psm != null) psm.close();
				if(cn != null) cn.close();
			} catch (Exception ex) {
				ex.printStackTrace();
			}
		}
		
		return value;
	}

	public List<Sucursal> listar() {
		
		List<Sucursal> sucursalList = new ArrayList<Sucursal>();
		Connection cn = null;
		PreparedStatement psm = null;
		ResultSet rs = null;
		
		try {
			cn = MysqlConexion.getConexion();
			String sql = "SELECT * FROM sucursales";
			psm = cn.prepareStatement(sql);
			rs = psm.executeQuery();
			
			while (rs.next()) {
				Sucursal sucursal = new Sucursal();
				sucursal.setId(rs.getString("id"));
				sucursal.setNombre(rs.getString("name"));
				sucursal.setRegion(rs.getString("region"));
				sucursal.setProvincia(rs.getString("province"));
				sucursal.setDistrito(rs.getString("district"));
				sucursal.setDireccion(rs.getString("address"));
				sucursal.setFechaRegistro(rs.getDate("registration_date"));
				sucursal.setGerente(rs.getString("manager"));
				sucursal.setDniGerente(rs.getString("manager_dni"));
				sucursal.setEstado(rs.getBoolean("status"));
				
				sucursalList.add(sucursal);
			}
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			try {
				if(rs != null) psm.close();
				if(psm != null) psm.close();
				if(cn != null) cn.close();
			} catch (Exception ex) {
				ex.printStackTrace();
			}
		}
		
		return sucursalList;
	}

}
