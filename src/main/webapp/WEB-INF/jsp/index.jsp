<%@ include file ="comunes/cabecero.jsp" %>
<%@ include file ="comunes/navegacion.jsp" %>


<!--    Titulo-->
<div class="container">
    <div class="text-center" style="margin: 30px">
        <h3>Sistema de Empleados</h3>
    </div>
    <!--tabla de contenido-->
    <table class="table table-striped table-hover table-bordered aling-middle">
        <thead class="table-dark text-center">
        <tr>
            <th scope="col">ID</th>
            <th scope="col">Nombre</th>
            <th scope="col">Departamento</th>
            <th scope="col">Sueldo</th>
            <th scope="col"></th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="empleado" items="${empleados}">
            <tr>
                <th scope="row">${empleado.idEmpleado}</th>
                <td>${empleado.nombreEmpleado}</td>
                <td>${empleado.departamento}</td>
                <td>
                    <fmt:setLocale value="en_US"/>
                    <fmt:formatNumber type="currency" value="${empleado.sueldo}"/>
                </td>
                <td class="text-center">
                    <c:url value="/editar" var="urlEditar">
                        <c:param name="idEmpleado" value="${empleado.idEmpleado}"/>
                    </c:url>
                    <a href="${urlEditar}" class="btn btn-warning btn-sm me-3">Editar</a>
                    <!--                    Eliminar-->
                    <c:url var="urlEliminar" value="/eliminar">
                        <c:param name="idEmpleado" value="${empleado.idEmpleado}"/>
                    </c:url>
                    <a href="${urlEliminar}" class="btn btn-danger btn-sm me-3">Eliminar</a>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>

<%@ include file ="comunes/pie-pagina.jsp" %>