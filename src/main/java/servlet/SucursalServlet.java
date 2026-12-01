package servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import dao.DAOFactory;

import entidades.Sucursal;
import interfaces.SucursalInterface;

import java.sql.Date;
import java.util.List;

/**
 * Servlet implementation class SucursalServlet
 */
@WebServlet("/SucursalServlet")
public class SucursalServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public SucursalServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		DAOFactory daoFactory = DAOFactory.getDaoFactory(DAOFactory.MYSQL);
	    SucursalInterface dao = daoFactory.getSucursal();
	    
	    List<Sucursal> lista = dao.listar();
	    
	    request.setAttribute("sucursales", lista);
	    request.getRequestDispatcher("sucursal.jsp").forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String nombre = request.getParameter("txtNombre");
        String region = request.getParameter("cboRegion");
        String provincia = request.getParameter("txtProvincia");
        String distrito = request.getParameter("txtDistrito");
        String direccion = request.getParameter("txtDireccion");
        String gerente = request.getParameter("txtGerente");
        String dniGerente = request.getParameter("txtDniGerente");
        String strFechaRegistro = request.getParameter("txtFechaRegistro");
        boolean estado = Boolean.parseBoolean(request.getParameter("rdoEstado"));
        
        Date fechaRegistro = Date.valueOf(strFechaRegistro);
		
		Sucursal sucursal = new Sucursal("1", nombre, region, provincia, distrito, direccion, fechaRegistro, gerente, dniGerente, estado);
		
		DAOFactory dao = DAOFactory.getDaoFactory(DAOFactory.MYSQL);
		SucursalInterface sucursalInterface = dao.getSucursal();
		
		int resultado = sucursalInterface.registrar(sucursal);
		
		if(resultado == 1) {
			request.setAttribute("sucursales", sucursalInterface.listar());
			request.getRequestDispatcher("sucursal.jsp").forward(request, response);
		}
	}

}
