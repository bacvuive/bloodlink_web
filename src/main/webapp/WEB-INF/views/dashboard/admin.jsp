<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="/WEB-INF/includes/header.jspf" %>

<style>
  :root{--bl-red:#e11d48;--bl-muted:#64748b}
  .section{padding:56px 0}.pill{border-radius:999px}
  .card-soft{border:0;border-radius:18px;box-shadow:0 10px 25px rgba(2,8,23,.06)}
  .muted{color:var(--bl-muted)}
  .kpi{border:1px solid #eef2f7;border-radius:16px;padding:16px;background:#fff}
</style>

<div class="container py-4">
  <h1 class="h3 mb-3">Bảng điều khiển Quản trị</h1>
  <div class="row g-3 mb-3">
    <div class="col-6 col-md-3"><div class="kpi text-center"><div class="h4 m-0">1,245</div><div class="small muted">Người dùng mới / tháng</div></div></div>
    <div class="col-6 col-md-3"><div class="kpi text-center"><div class="h4 m-0">3,987</div><div class="small muted">Yêu cầu xử lý</div></div></div>
    <div class="col-6 col-md-3"><div class="kpi text-center"><div class="h4 m-0">2,113</div><div class="small muted">Pledge thành công</div></div></div>
    <div class="col-6 col-md-3"><div class="kpi text-center"><div class="h4 m-0">98%</div><div class="small muted">CSAT</div></div></div>
  </div>

  <div class="row g-3">
    <div class="col-lg-6">
      <div class="card card-soft h-100">
        <div class="card-body">
          <h6 class="fw-bold mb-2"><i class="bi bi-shield-lock me-2 text-danger"></i>Quản lý người dùng</h6>
          <p class="muted">Duyệt / vô hiệu hoá tài khoản; phân quyền.</p>
          <a class="btn btn-outline-secondary pill" href="<c:url value='/admin/users'/>">Mở danh sách</a>
        </div>
      </div>
    </div>
    <div class="col-lg-6">
      <div class="card card-soft h-100">
        <div class="card-body">
          <h6 class="fw-bold mb-2"><i class="bi bi-gear me-2 text-primary"></i>Cấu hình hệ thống</h6>
          <p class="muted">SMTP, SMS, ngưỡng khoá đăng nhập, vv.</p>
          <a class="btn btn-outline-secondary pill" href="<c:url value='/admin/settings'/>">Cấu hình</a>
        </div>
      </div>
    </div>
  </div>
</div>

<%@ include file="/WEB-INF/includes/footer.jspf" %>
