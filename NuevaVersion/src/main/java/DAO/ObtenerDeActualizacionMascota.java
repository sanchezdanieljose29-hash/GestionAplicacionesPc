package DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import controlador.Conexion;
import controlador.Usuario;

public class ObtenerDeActualizacionMascota {
	
	public Usuario obtenerPorId(int id) {
	    String sql = "SELECT id, nombre, precioBase, precioVenta, estado, idCliente FROM tblmascotas WHERE id = ?";
	    try (Connection con = Conexion.obtener();
	         PreparedStatement ps = con.prepareStatement(sql)) {

	        ps.setInt(1, id);
	        ResultSet rs = ps.executeQuery();	

	        if (rs.next()) {
	            Usuario u = new Usuario();
	            u.setId(rs.getInt("id"));
	            u.setId(rs.getInt("nombre"));
	            u.setId(rs.getInt("precioBase"));
	            u.setCedula(rs.getString("precioVenta"));
	            u.setNombre(rs.getString("estado"));
	            u.setApellido(rs.getString("idCliente"));
	            return u;
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return null;
	}


}