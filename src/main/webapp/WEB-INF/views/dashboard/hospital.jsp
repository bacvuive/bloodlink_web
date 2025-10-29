<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="/WEB-INF/includes/header.jspf" %>

<style>
  :root{--bl-red:#e11d48;--bl-muted:#64748b}
  .section{padding:56px 0}.pill{border-radius:999px}
  .card-soft{border:0;border-radius:18px;box-shadow:0 10px 25px rgba(2,8,23,.06)}
  .hero{position:relative;min-height:58vh;display:flex;align-items:center;background:url('<c:url value="/picture/hero-hospital.jpg"/>') center/cover no-repeat}
  .hero::before{content:"";position:absolute;inset:0;background:linear-gradient(90deg,rgba(255,255,255,.9) 0%,rgba(255,255,255,.8) 60%,rgba(255,255,255,.35) 100%)}
  .hero-inner{position:relative;z-index:2}
  .muted{color:var(--bl-muted)}
</style>

<section class="hero">
  <div class="container hero-inner py-4">
    <div class="row align-items-center g-4">
      <div class="col-lg-8" data-aos="fade-up">
        <h1 class="display-6 mb-2">Bảng điều khiển Cơ sở y tế</h1>
        <p class="lead muted">Quản lý yêu cầu truyền máu của bệnh nhân, xác nhận người hiến, và theo dõi nguồn dự trữ.</p>
        <div class="d-flex flex-wrap gap-2 mt-3">
          <a class="btn btn-danger pill" href="<c:url value='/hospital/requests-create'/>"><i class="bi bi-plus-circle me-1"></i>Tạo yêu cầu</a>
          <a class="btn btn-outline-secondary pill" href="<c:url value='/hospital/requests'/>"><i class="bi bi-list-check me-1"></i>Danh sách yêu cầu</a>
          <a class="btn btn-outline-secondary pill" href="<c:url value='/hospital/donors'/>"><i class="bi bi-people me-1"></i>Người hiến đề xuất</a>
          <a class="btn btn-outline-secondary pill" href="<c:url value='/hospital/inventory'/>"><i class="bi bi-droplet-half me-1"></i>Tồn kho</a>
        </div>
      </div>
    </div>
  </div>
</section>

<section class="section">
  <div class="container">
    <div class="row g-3">
      <div class="col-lg-6">
        <div class="card card-soft h-100">
          <div class="card-body">
            <h6 class="fw-bold mb-2"><i class="bi bi-exclamation-triangle me-2 text-danger"></i>Yêu cầu ưu tiên</h6>
            <!-- TODO: danh sách yêu cầu OPEN, need_by sớm nhất -->
            <p class="muted">Chưa có yêu cầu ưu tiên.</p>
          </div>
        </div>
      </div>
      <div class="col-lg-6">
        <div class="card card-soft h-100">
          <div class="card-body">
            <h6 class="fw-bold mb-2"><i class="bi bi-clipboard2-pulse me-2 text-success"></i>Người hiến chờ xác nhận</h6>
            <!-- TODO: danh sách pledge chờ xác nhận -->
            <p class="muted">Chưa có mục chờ xác nhận.</p>
          </div>
        </div>
      </div>
    </div>
  </div>
</section>

<%@ include file="/WEB-INF/includes/footer.jspf" %>
