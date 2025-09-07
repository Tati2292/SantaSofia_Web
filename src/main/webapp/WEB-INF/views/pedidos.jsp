<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="inc/header.jspf" %>
<%@ include file="inc/navbar.jspf" %>
<div class="container" style="max-width: 980px;">
  <div class="card soft p-4">
    <h3 class="mb-3">Hacer pedido</h3>
    <c:if test="${not empty param.error}"><div class="alert alert-danger">${param.error}</div></c:if>
    <c:if test="${not empty param.msg}"><div class="alert alert-success">${param.msg}</div></c:if>

    <form method="post" action="${pageContext.request.contextPath}/app/pedidos">
      <input type="hidden" name="action" value="crear"/>
      <div class="mb-3">
        <label class="form-label">Cliente</label>
        <select class="form-select" name="id_cliente" required>
          <c:forEach var="c" items="${clientes}">
            <option value="${c.idCliente}">${c.nombre}</option>
          </c:forEach>
        </select>
      </div>
      <div class="mb-3">
        <label class="form-label">Producto</label>
        <select class="form-select" name="id_producto" required>
          <c:forEach var="p" items="${productos}">
            <option value="${p.idProducto}">${p.nombre}</option>
          </c:forEach>
        </select>
      </div>
      <div class="mb-3">
        <label class="form-label">Cantidad</label>
        <input class="form-control" type="number" name="cantidad" min="1" value="1" required/>
      </div>
      <button class="btn btn-cta">Guardar pedido</button>
    </form>
  </div>
</div>
<%@ include file="inc/footer.jspf" %>
