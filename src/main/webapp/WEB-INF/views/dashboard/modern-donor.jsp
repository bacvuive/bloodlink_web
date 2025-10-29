<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="/WEB-INF/includes/header.jspf" %>

<c:set var="ctx" value="${pageContext.request.contextPath}" />

<style>
  .page-head{ display:flex; align-items:center; justify-content:space-between; gap:12px; margin:18px 0; }
  .page-head h3{ margin:0; font-weight:800; letter-spacing:.2px; }
  .dash-cards{ display:grid; grid-template-columns:repeat(auto-fill,minmax(240px,1fr)); gap:16px; }
  .dash-card{ background:#fff; border:1px solid #eef2f7; border-radius:16px; padding:18px; box-shadow:0 10px 28px rgba(2,8,23,.06); display:flex; flex-direction:column; gap:8px }
  .dash-card h5{ margin:0; font-weight:800; }
  .dash-card p{ margin:0; color:#64748b }
</style>

<div class="container my-4">
  <div class="page-head">
    <h3>Bảng điều khiển</h3>
    <div class="text-muted">Xin chào, <strong><c:out value="${sessionScope.authUser != null && sessionScope.authUser.username != null ? sessionScope.authUser.username : (sessionScope.authUser != null ? sessionScope.authUser.email : 'Khách')}"/></strong></div>
  </div>

  <div class="dash-cards">
    <div class="dash-card">
      <h5><i class="bi bi-geo-alt me-2"></i>Bản đồ hiến máu</h5>
      <p>Xem các điểm hiến gần bạn.</p>
      <a class="btn btn-sm btn-outline-secondary mt-auto" href="${ctx}/centers">Mở</a>
    </div>

    <div class="dash-card">
      <h5><i class="bi bi-journal-text me-2"></i>Yêu cầu máu</h5>
      <p>Danh sách và quản lý yêu cầu.</p>
      <a class="btn btn-sm btn-outline-secondary mt-auto" href="${ctx}/hospital/requests">Quản lý</a>
    </div>

    <div class="dash-card">
      <h5><i class="bi bi-plus-circle me-2"></i>Tạo yêu cầu</h5>
      <p>Tạo yêu cầu máu mới.</p>
      <a class="btn btn-sm btn-danger mt-auto" href="${ctx}/hospital/requests/create">Tạo ngay</a>
    </div>

    <div class="dash-card">
      <h5><i class="bi bi-megaphone me-2"></i>Cộng đồng</h5>
      <p>Chia sẻ và cập nhật thông tin.</p>
      <a class="btn btn-sm btn-outline-secondary mt-auto" href="${ctx}/community">Vào xem</a>
    </div>
  </div>
</div>

<%@ include file="/WEB-INF/includes/footer.jspf" %>
