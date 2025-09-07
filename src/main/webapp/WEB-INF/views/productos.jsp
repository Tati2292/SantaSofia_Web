<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="inc/header.jspf" %>
<%@ include file="inc/navbar.jspf" %>
<div class="container">
  <div class="card soft p-4 mb-4">
    <div class="d-flex justify-content-between align-items-center mb-3">
      <h3 class="mb-0">Productos</h3>
      <div class="d-flex gap-2">
        <form method="get" class="d-flex gap-2">
          <select name="categoria" class="form-select">
            <option value="">Todas</option>
            <option ${param.categoria=='Material'?'selected':''}>Material</option>
            <option ${param.categoria=='Herramienta'?'selected':''}>Herramienta</option>
            <option ${param.categoria=='Maquinaria'?'selected':''}>Maquinaria</option>
          </select>
          <button class="btn btn-primary">Filtrar</button>
        </form>
        <button class="btn btn-cta" data-bs-toggle="modal" data-bs-target="#modalNuevoProducto">+ Nuevo</button>
      </div>
    </div>

    <c:if test="${not empty param.msg}">
      <div class="alert alert-success">${param.msg}</div>
    </c:if>

    <table class="table table-hover align-middle">
      <thead><tr><th>ID</th><th>Nombre</th><th>Categoría</th><th>Precio</th><th>Stock</th><th></th></tr></thead>
      <tbody>
        <c:forEach var="p" items="${productos}">
          <tr>
            <td>${p.idProducto}</td>
            <td>${p.nombre}</td>
            <td>${p.categoria}</td>
            <td>${p.precio}</td>
            <td>${p.stock}</td>
            <td class="text-end">
              <button class="btn btn-sm btn-linklike"
                data-bs-toggle="modal" data-bs-target="#modalEditarProducto"
                data-id="${p.idProducto}" data-nombre="${p.nombre}"
                data-categoria="${p.categoria}" data-precio="${p.precio}" data-stock="${p.stock}">Editar</button>
              <form method="post" class="d-inline" onsubmit="return confirm('¿Eliminar producto?');" action="${pageContext.request.contextPath}/app/productos">
                <input type="hidden" name="action" value="eliminar"/>
                <input type="hidden" name="id_producto" value="${p.idProducto}"/>
                <button class="btn btn-sm btn-outline-danger">Eliminar</button>
              </form>
            </td>
          </tr>
        </c:forEach>
      </tbody>
    </table>
  </div>
</div>

<!-- Modal Nuevo Producto -->
<div class="modal fade" id="modalNuevoProducto" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog">
    <div class="modal-content">
      <form method="post" action="${pageContext.request.contextPath}/app/productos">
        <div class="modal-header"><h5 class="modal-title">Nuevo producto</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <div class="modal-body">
          <input type="hidden" name="action" value="crear"/>
          <div class="mb-2"><label class="form-label">Nombre</label><input class="form-control" name="nombre" required></div>
          <div class="mb-2">
            <label class="form-label">Categoría</label>
            <select class="form-select" name="categoria" required>
              <option>Material</option>
              <option>Herramienta</option>
              <option>Maquinaria</option>
            </select>
          </div>
          <div class="mb-2"><label class="form-label">Precio</label><input class="form-control" type="number" step="0.01" name="precio" min="0" required></div>
          <div class="mb-2"><label class="form-label">Stock</label><input class="form-control" type="number" name="stock" min="0" required></div>
        </div>
        <div class="modal-footer">
          <button class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
          <button class="btn btn-cta">Guardar</button>
        </div>
      </form>
    </div>
  </div>
</div>

<!-- Modal Editar Producto -->
<div class="modal fade" id="modalEditarProducto" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog">
    <div class="modal-content">
      <form method="post" action="${pageContext.request.contextPath}/app/productos">
        <div class="modal-header"><h5 class="modal-title">Editar producto</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <div class="modal-body">
          <input type="hidden" name="action" value="actualizar"/>
          <input type="hidden" name="id_producto" id="ep_id">
          <div class="mb-2"><label class="form-label">Nombre</label><input class="form-control" name="nombre" id="ep_nombre" required></div>
          <div class="mb-2">
            <label class="form-label">Categoría</label>
            <select class="form-select" name="categoria" id="ep_categoria" required>
              <option>Material</option>
              <option>Herramienta</option>
              <option>Maquinaria</option>
            </select>
          </div>
          <div class="mb-2"><label class="form-label">Precio</label><input class="form-control" type="number" step="0.01" name="precio" id="ep_precio" min="0" required></div>
          <div class="mb-2"><label class="form-label">Stock</label><input class="form-control" type="number" name="stock" id="ep_stock" min="0" required></div>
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
document.getElementById('modalEditarProducto').addEventListener('show.bs.modal', function (event) {
  const btn = event.relatedTarget;
  this.querySelector('#ep_id').value = btn.getAttribute('data-id');
  this.querySelector('#ep_nombre').value = btn.getAttribute('data-nombre');
  this.querySelector('#ep_precio').value = btn.getAttribute('data-precio');
  this.querySelector('#ep_stock').value = btn.getAttribute('data-stock');
  const cat = btn.getAttribute('data-categoria');
  const sel = this.querySelector('#ep_categoria');
  for (let i=0; i<sel.options.length; i++) {
    if (sel.options[i].value === cat) { sel.selectedIndex = i; break; }
  }
});
</script>

<%@ include file="inc/footer.jspf" %>
