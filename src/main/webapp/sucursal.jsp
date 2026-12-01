<%@page import="entidades.Sucursal"%>
<%@page import="java.util.List"%>
<%@page import="java.time.LocalDate"%>
<%@page import="java.time.format.DateTimeFormatter"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%
if (request.getAttribute("sucursales") == null) {
	request.getRequestDispatcher("SucursalServlet").forward(request, response);
	return;
}
%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Bembos Perú - Gestión de Sucursales</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

<style>
:root {
	--bembos-azul: #0b2471;
	--bembos-azul-hover: #081a54;
	--bembos-amarillo: #ffc107;
	--listado-gris: #6c757d;
}

body {
	font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
	background-color: #f4f6f9;
}

.navbar-bembos, .card-header-bembos {
	background-color: var(--bembos-azul);
}

.card-header-listado {
	background-color: var(--listado-gris);
}

.badge-cibertec {
	background-color: var(--bembos-amarillo);
	color: #1a1a1a;
	font-weight: 600;
	font-size: 0.8rem;
}

.btn-bembos {
	background-color: var(--bembos-azul);
	border-color: var(--bembos-azul);
	color: #fff;
}

.btn-bembos:hover, .btn-bembos:focus {
	background-color: var(--bembos-azul-hover);
	border-color: var(--bembos-azul-hover);
	color: #fff;
}

#tblSucursales thead th {
	font-size: 0.88rem;
	font-weight: 700;
	color: #212529;
	border-bottom: 2px solid #dee2e6;
	white-space: nowrap;
}

#tblSucursales tbody td {
	font-size: 0.9rem;
}

label.error {
	color: #dc3545;
	font-size: 0.82rem;
	margin-top: 0.25rem;
	display: block;
}

.form-control.is-invalid, .form-select.is-invalid {
	border-color: #dc3545;
}
</style>
</head>
<body class="bg-light">

	<nav class="navbar navbar-dark navbar-bembos shadow-sm">
		<div
			class="container-xl d-flex justify-content-between align-items-center py-1">
			<a class="navbar-brand d-flex align-items-center gap-2 mb-0" href="#">
				<i class="fa-solid fa-store fs-5"></i> <span><strong>Bembos
						Perú</strong> <span class="fw-light opacity-75">- Gestión de
						Sucursales</span></span>
			</a>
		</div>
	</nav>

	<main class="container-xl my-4">

		<div class="card border-0 shadow-sm mb-4">
			<div
				class="card-header card-header-bembos text-white d-flex flex-wrap justify-content-between align-items-center py-2 px-3">
				<div class="fw-semibold">
					<i class="fa-solid fa-circle-plus me-2"></i> <span
						id="tituloFormulario">Registrar Nueva Sucursal</span>
				</div>
			</div>

			<div class="card-body p-4">
				<form id="frmSucursal" name="frmSucursal" action="SucursalServlet"
					method="post" novalidate>

					<div class="row g-3 mb-3">
						<div class="col-md-8">
							<label for="txtNombre" class="form-label fw-medium">
								Nombre de la Sucursal <span class="text-danger">*</span>
							</label> <input type="text" class="form-control" id="txtNombre"
								name="txtNombre" placeholder="Ej: Bembos Miraflores"
								maxlength="100">
						</div>
						<%
						String fechaVisible = LocalDate.now().format(DateTimeFormatter.ofPattern("dd-MM-yyyy"));
						String fechaIso = LocalDate.now().toString();
						%>
						<div class="col-md-4">
							<label for="txtFechaVisible" class="form-label fw-medium">
								Fecha de Registro </label>
							<div class="input-group">
								<span class="input-group-text bg-body-secondary"> <i
									class="fa-regular fa-calendar text-secondary"></i>
								</span>
								
								<input type="text"
									class="form-control bg-body-secondary text-muted"
									id="txtFechaVisible" value="<%=fechaVisible%>" readonly>
								
								<input type="hidden" id="txtFechaRegistro"
									name="txtFechaRegistro" value="<%=fechaIso%>">
							</div>
						</div>
					</div>

					<div class="row g-3 mb-3">
						<div class="col-md-4">
							<label for="cboRegion" class="form-label fw-medium">
								Región <span class="text-danger">*</span>
							</label> <select class="form-select" id="cboRegion" name="cboRegion">
								<option value="">-- Seleccione Región --</option>
								<option value="Lima">Lima</option>
								<option value="Callao">Callao</option>
								<option value="Arequipa">Arequipa</option>
								<option value="La Libertad">La Libertad</option>
								<option value="Cusco">Cusco</option>
								<option value="Piura">Piura</option>
								<option value="Lambayeque">Lambayeque</option>
								<option value="Junín">Junín</option>
								<option value="Ica">Ica</option>
								<option value="Áncash">Áncash</option>
							</select>
						</div>
						<div class="col-md-4">
							<label for="txtProvincia" class="form-label fw-medium">
								Provincia <span class="text-danger">*</span>
							</label> <input type="text" class="form-control" id="txtProvincia"
								name="txtProvincia" placeholder="Ej: Lima" maxlength="80">
						</div>
						<div class="col-md-4">
							<label for="txtDistrito" class="form-label fw-medium">
								Distrito <span class="text-danger">*</span>
							</label> <input type="text" class="form-control" id="txtDistrito"
								name="txtDistrito" placeholder="Ej: Miraflores" maxlength="80">
						</div>
					</div>

					<div class="row g-3 mb-3">
						<div class="col-12">
							<label for="txtDireccion" class="form-label fw-medium">
								Dirección <span class="text-danger">*</span>
							</label> <input type="text" class="form-control" id="txtDireccion"
								name="txtDireccion" placeholder="Ej: Av. Larco 123"
								maxlength="150">
						</div>
					</div>

					<div class="row g-3 mb-4">
						<div class="col-md-5">
							<label for="txtGerente" class="form-label fw-medium">
								Gerente Asignado <span class="text-danger">*</span>
							</label> <input type="text" class="form-control" id="txtGerente"
								name="txtGerente" placeholder="Ej: Juan Pérez" maxlength="100">
						</div>
						<div class="col-md-3">
							<label for="txtDniGerente" class="form-label fw-medium">
								DNI del Gerente <span class="text-danger">*</span>
							</label> <input type="text" class="form-control" id="txtDniGerente"
								name="txtDniGerente" placeholder="8 dígitos" maxlength="8"
								inputmode="numeric">
						</div>
						<div class="col-md-4">
							<label class="form-label fw-medium d-block"> Estado de
								Sucursal <span class="text-danger">*</span>
							</label>
							<div id="grupoEstado" class="pt-1">
								<div class="form-check form-check-inline">
									<input class="form-check-input" type="radio" name="rdoEstado"
										id="estadoAbierto" value="true" checked> <label
										class="form-check-label" for="estadoAbierto">Abierto </label>
								</div>
								<div class="form-check form-check-inline">
									<input class="form-check-input" type="radio" name="rdoEstado"
										id="estadoCerrado" value="false"> <label
										class="form-check-label" for="estadoCerrado">Cerrado </label>
								</div>
							</div>
						</div>
					</div>

					<hr class="text-secondary opacity-25">

					<div class="d-flex justify-content-end gap-2">
						<button type="button" id="btnLimpiar"
							class="btn btn-secondary px-3">
							<i class="fa-regular fa-circle-xmark me-1"></i> Limpiar
						</button>
						<button type="submit" id="btnGuardar" class="btn btn-bembos px-4">
							<i class="fa-regular fa-floppy-disk me-1"></i> Registrar
						</button>
					</div>
				</form>
			</div>
		</div>

		<div class="card border-0 shadow-sm">
			<div
				class="card-header card-header-listado text-white d-flex justify-content-between align-items-center py-2 px-3">
				<div class="fw-semibold">
					<i class="fa-solid fa-table-list me-2"></i>Listado de Sucursales
					Registradas
				</div>
			</div>

			<div class="card-body p-0">
				<div class="table-responsive">
					<table class="table table-hover align-middle mb-0"
						id="tblSucursales">
						<thead class="table-light">
							<tr>
								<th class="text-center">ID</th>
								<th>Nombre</th>
								<th>Región / Provincia / Distrito</th>
								<th>Dirección</th>
								<th>Fecha Reg.</th>
								<th>Gerente (DNI)</th>
								<th class="text-center">Estado</th>
								<th class="text-center">Acciones</th>
							</tr>
						</thead>
						<tbody>
							<%
							SimpleDateFormat sdf = new SimpleDateFormat("dd-MM-yyyy");
							List<Sucursal> lista = (List<Sucursal>) request.getAttribute("sucursales");
							if (lista != null && !lista.isEmpty()) {
								for (Sucursal s : lista) {
									String fechaFormateada = (s.getFechaRegistro() != null) ? sdf.format(s.getFechaRegistro()) : "";
							%>

							<tr>
								<td class="text-center fw-semibold text-primary"><%=s.getId()%></td>
								<td class="fw-bold"><%=s.getNombre()%></td>
								<td><%=s.getRegion()%> / <%=s.getProvincia()%> / <%=s.getDistrito()%></td>
								<td><%=s.getDireccion()%></td>
								<td><%=fechaFormateada%></td>
								<td><%=s.getGerente()%><br> <small class="text-muted">(<%=s.getDniGerente()%>)
								</small></td>
								<td class="text-center"><span
									class="badge <%=s.getEstado() ? "bg-success" : "bg-danger"%> px-2 py-1">
										<%=s.getEstado() ? "Abierto" : "Cerrado"%>
								</span></td>

								<td class="text-center text-nowrap">
									<button type="button"
										class="btn btn-warning btn-sm fw-medium btn-editar">
										<i class="fa-regular fa-pen-to-square me-1"></i> Editar
									</button>
									<button type="button"
										class="btn btn-danger btn-sm btn-eliminar">
										<i class="fa-regular fa-trash-can me-1"></i> Eliminar
									</button>
								</td>
							</tr>
							<%
							}
							}
							%>
						</tbody>
					</table>
				</div>
			</div>
		</div>
	</main>

	<!-- Scripts: jQuery, jQuery Validate y Bootstrap Bundle -->
	<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
	<script
		src="https://cdn.jsdelivr.net/npm/jquery-validation@1.19.5/dist/jquery.validate.min.js"></script>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

	<script>
		$(function() {

			$("#txtDniGerente").on("input", function() {
				this.value = this.value.replace(/\D/g, "").slice(0, 8);
			});

			const validador = $("#frmSucursal").validate({
				rules : {
					txtNombre : {
						required : true,
						minlength : 3
					},
					cboRegion : {
						required : true
					},
					txtProvincia : {
						required : true,
						minlength : 2
					},
					txtDistrito : {
						required : true,
						minlength : 2
					},
					txtDireccion : {
						required : true,
						minlength : 5
					},
					txtGerente : {
						required : true,
						minlength : 3
					},
					txtDniGerente : {
						required : true,
						digits : true,
						minlength : 8,
						maxlength : 8
					},
					rdoEstado : {
						required : true
					}
				},
				messages : {
					txtNombre : {
						required : "Ingrese el nombre de la sucursal.",
						minlength : "Debe tener al menos 3 caracteres."
					},
					cboRegion : {
						required : "Seleccione una región."
					},
					txtProvincia : {
						required : "Ingrese la provincia.",
						minlength : "Debe tener al menos 2 caracteres."
					},
					txtDistrito : {
						required : "Ingrese el distrito.",
						minlength : "Debe tener al menos 2 caracteres."
					},
					txtDireccion : {
						required : "Ingrese la dirección de la sucursal.",
						minlength : "Debe tener al menos 5 caracteres."
					},
					txtGerente : {
						required : "Ingrese el nombre del gerente asignado.",
						minlength : "Debe tener al menos 3 caracteres."
					},
					txtDniGerente : {
						required : "Ingrese el DNI del gerente.",
						digits : "El DNI debe contener solo números.",
						minlength : "El DNI debe tener exactamente 8 dígitos.",
						maxlength : "El DNI debe tener exactamente 8 dígitos."
					},
					rdoEstado : {
						required : "Seleccione el estado de la sucursal."
					}
				},
				highlight : function(element) {
					$(element).addClass("is-invalid").removeClass("is-valid");
				},
				unhighlight : function(element) {
					$(element).removeClass("is-invalid").addClass("is-valid");
				},
				errorPlacement : function(error, element) {
					if (element.attr("name") === "rdoEstado") {
						error.insertAfter("#grupoEstado");
					} else {
						error.insertAfter(element);
					}
				},
				submitHandler : function(form) {
					form.submit();
				}
			});

			$("#btnLimpiar").on(
					"click",
					function() {
						$("#frmSucursal")[0].reset();
						validador.resetForm();
						$("#frmSucursal .is-invalid, #frmSucursal .is-valid")
								.removeClass("is-invalid is-valid");
						$("#estadoAbierto").prop("checked", true);
					});
		});
	</script>
</body>
</html>