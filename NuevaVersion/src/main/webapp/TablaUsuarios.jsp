<%@ page import="controlador.Usuario" %>
<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Panel de Control - Usuarios</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>
</head>
<body>

<main class="col-md-10 ms-sm-auto px-4">
    <!-- Encabezado -->
    <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">    
        <h1 class="h3">Panel de Control</h1>
        <div>
            <a href="CrearUsuario.jsp" class="btn btn-success">➕ Agregar nuevo</a>
            <a href="ReporteUsuariospdf" class="btn btn-danger" target="_blank">📄 Generar PDF</a>
            <form action="EnvioCorreo" method="POST" target="_blank" style="display: inline;">
                <button type="submit" class="btn btn-danger">📧 Enviar Correo</button>
            </form>
        </div>
    </div>

    <!-- Tabla de usuarios -->
    <div class="table-responsive">
        <table class="table table-striped table-hover align-middle">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Cédula</th>
                    <th>Nombre</th>
                    <th>Apellido</th>
                    <th>Clave</th>
                    <th>Acciones</th>
                </tr>
            </thead>
            <tbody>
                <%
                    List<Usuario> usuarios = (List<Usuario>) request.getAttribute("usuarios");
                    if (usuarios != null && !usuarios.isEmpty()) {
                        for (Usuario usuario : usuarios) {
                %>
                <tr>
                    <td><%=usuario.getId()%></td>
                    <td><%=usuario.getCedula()%></td>
                    <td><%=usuario.getNombre()%></td>
                    <td><%=usuario.getApellido()%></td>
                    <td><%=usuario.getClave()%></td>
                    <td>
                        <!-- Botón Editar -->
                        <form action="EditarUsuario.jsp" method="GET" class="d-inline">
                            <input type="hidden" name="id" value="<%=usuario.getId()%>" />
                            <input type="hidden" name="cedula" value="<%=usuario.getCedula()%>" />
                            <input type="hidden" name="nombre" value="<%=usuario.getNombre()%>" />
                            <input type="hidden" name="apellido" value="<%=usuario.getApellido()%>" />
                            <input type="hidden" name="clave" value="<%=usuario.getClave()%>" />
                            <button class="btn btn-sm btn-warning" name="Actualizar" value="Actualizar">✏️ Actualizar</button>
                        </form>

                        <!-- Botón Eliminar -->
                        <form action="<%=request.getContextPath()%>/SvCrud" method="POST" class="d-inline" onsubmit="return confirm('¿Eliminar este usuario?');">
                            <input type="hidden" name="operacion" value="Eliminar" />
                            <input type="hidden" name="id" value="<%=usuario.getId()%>" />
                            <button class="btn btn-sm btn-danger">🗑️ Eliminar</button>
                        </form>
                    </td>
                </tr>
                <%
                        }
                    } else {
                %>
                <tr>
                    <td colspan="6" class="text-center">No hay usuarios para mostrar.</td>
                </tr>
                <%
                    }
                %>
            </tbody>
        </table>
    </div>
</main>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
