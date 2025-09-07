<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Iniciar sesión</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="assets/css/style.css" rel="stylesheet">
</head>
<body class="bg-soft">
<%@ include file="/WEB-INF/views/inc/navbar.jspf" %>
<div class="container py-4" style="max-width: 820px;">
  <div class="card soft p-4">
    <h3 class="mb-3">Iniciar sesión</h3>
    <c:if test="${not empty param.msg}"><div class="alert alert-success">${param.msg}</div></c:if>
    <c:if test="${not empty param.error}"><div class="alert alert-danger">${param.error}</div></c:if>
    <form method="post" action="auth/login" class="mt-3">
      <div class="row g-3">
        <div class="col-md-6">
          <label class="form-label">Correo</label>
          <input class="form-control" type="email" name="correo" required>
        </div>
        <div class="col-md-6">
          <label class="form-label">Contraseña</label>
          <input class="form-control" type="password" name="password" required>
        </div>
      </div>
      <div class="mt-3">
        <button class="btn btn-cta">Ingresar</button>
      </div>
    </form>
  </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
