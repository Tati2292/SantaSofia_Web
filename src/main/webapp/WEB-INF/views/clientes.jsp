<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="inc/header.jspf" %>
<%@ include file="inc/navbar.jspf" %>
<div class="container">
  <div class="card soft p-4 mb-4">
    <div class="d-flex justify-content-between align-items-center mb-3">
      <h3 class="mb-0">Clientes</h3>
      <button class="btn btn-cta" data-bs-toggle="modal" data-bs-target="#modalNuevoCliente">+ Nuevo</button>
    </div>

    <c:if test="${not empty param.msg}">
      <div class="alert alert-success">${param.msg}</div>
    </c:if>

    <table class="table table-hover align-middle">
      <thead><tr><th>ID</th><th>Nombre</th><th>Dirección</th><th>Teléfono</th><th>Email</th><th></th></tr></thead>
      <tbody>
        <c:forEach var="c" items="${clientes}">
          <tr>
            <td>${c.idCliente}</td>
            <td>${c.nombre}</td>
            <td>${c.direccion}</td>
            <td>${c.telefono}</td>
            <td>${c.email}</td>
            <td class="text-end">
              <button class="btn btn-sm btn-linklike"
                data-bs-toggle="modal" data-bs-target="#modalEditarCliente"
                data-id="${c.idCliente}" data-nombre="${c.nombre}"
                data-direccion="${c.direccion}" data-telefono="${c.telefono}" data-email="${c.email}">
                Editar
              </button>
              <form method="post" class="d-inline" onsubmit="return confirm('¿Eliminar cliente?');" action="${pageContext.request.contextPath}/app/clientes">
                <input type="hidden" name="action" value="eliminar"/>
                <input type="hidden" name="id_cliente" value="${c.idCliente}"/>
                <button class="btn btn-sm btn-outline-danger">Eliminar</button>
              </form>
            </td>
          </tr>
        </c:forEach>
      </tbody>
    </table>
  </div>
</div>

<!-- Modal Nuevo Cliente -->
<div class="modal fade" id="modalNuevoCliente" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog">
    <div class="modal-content">
      <form method="post" action="${pageContext.request.contextPath}/app/clientes">
        <div class="modal-header"><h5 class="modal-title">Nuevo cliente</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <div class="modal-body">
          <input type="hidden" name="action" value="crear"/>
          <div class="mb-2"><label class="form-label">Nombre</label><input class="form-control" name="nombre" required></div>
          <div class="mb-2"><label class="form-label">Dirección</label><input class="form-control" name="direccion"></div>
          <div class="mb-2"><label class="form-label">Teléfono</label><input class="form-control" name="telefono"></div>
          <div class="mb-2"><label class="form-label">Email</label><input class="form-control" type="email" name="email"></div>
        </div>
        <div class="modal-footer">
          <button class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
          <button class="btn btn-cta">Guardar</button>
        </div>
      </form>
    </div>
  </div>
</div>

<!-- Modal Editar Cliente -->
<div class="modal fade" id="modalEditarCliente" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog">
    <div class="modal-content">
      <form method="post" action="${pageContext.request.contextPath}/app/clientes">
        <div class="modal-header"><h5 class="modal-title">Editar cliente</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <div class="modal-body">
          <input type="hidden" name="action" value="actualizar"/>
          <input type="hidden" name="id_cliente" id="ec_id">
          <div class="mb-2"><label class="form-label">Nombre</label><input class="form-control" name="nombre" id="ec_nombre" required></div>
          <div class="mb-2"><label class="form-label">Dirección</label><input class="form-control" name="direccion" id="ec_direccion"></div>
          <div class="mb-2"><label class="form-label">Teléfono</label><input class="form-control" name="telefono" id="ec_telefono"></div>
          <div class="mb-2"><label class="form-label">Email</label><input class="form-control" type="email" name="email" id="ec_email"></div>
        </div>
        <div class="modal-footer">
          <button class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
          <button class="btn btn-cta">Actualizar</button>
        </div>
      </form>
    </div>
  </div>
</div>

<script>
document.getElementById('modalEditarCliente').addEventListener('show.bs.modal', function (event) {
  const btn = event.relatedTarget;
  this.querySelector('#ec_id').value = btn.getAttribute('data-id');
  this.querySelector('#ec_nombre').value = btn.getAttribute('data-nombre');
  this.querySelector('#ec_direccion').value = btn.getAttribute('data-direccion');
  this.querySelector('#ec_telefono').value = btn.getAttribute('data-telefono');
  this.querySelector('#ec_email').value = btn.getAttribute('data-email');
});
</script>

<%@ include file="inc/footer.jspf" %>
