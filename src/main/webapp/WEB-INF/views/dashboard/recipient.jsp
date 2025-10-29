<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="/WEB-INF/includes/header.jspf" %>

<style>
  :root{--bl-red:#e11d48;--bl-muted:#64748b}
  .section{padding:56px 0}.pill{border-radius:999px}
  .card-soft{border:0;border-radius:18px;box-shadow:0 10px 25px rgba(2,8,23,.06)}
  .hero{position:relative;min-height:58vh;display:flex;align-items:center;background:url('<c:url value="/picture/hero-hospital.jpg"/>') center/cover no-repeat}
  .hero::before{content:"";position:absolute;inset:0;background:linear-gradient(90deg,rgba(255,255,255,.92) 0%,rgba(255,255,255,.8) 60%,rgba(255,255,255,.3) 100%)}
  .hero-inner{position:relative;z-index:2}
  .muted{color:var(--bl-muted)}
</style>

<section class="hero">
  <div class="container hero-inner py-4">
    <div class="row align-items-center g-4">
      <div class="col-lg-7" data-aos="fade-up">
        <h1 class="display-6 mb-2">Bạn cần hỗ trợ truyền máu?</h1>
        <p class="lead muted">Tạo yêu cầu khẩn cấp để hệ thống phân phối tới cộng đồng người hiến phù hợp gần bạn.</p>
        <div class="d-flex gap-2 mt-3">
          <a class="btn btn-danger pill" href="<c:url value='/recipient/requests/create'/>"><i class="bi bi-plus-circle me-1"></i>Tạo yêu cầu khẩn</a>
          <a class="btn btn-outline-secondary pill" href="<c:url value='/recipient/requests'/>"><i class="bi bi-list-ul me-1"></i>Yêu cầu của tôi</a>
        </div>
      </div>
      <div class="col-lg-5" data-aos="fade-left">
        <div class="card card-soft">
          <div class="card-body">
            <h6 class="fw-bold mb-2"><i class="bi bi-info-circle me-2 text-danger"></i>Mẹo điền yêu cầu</h6>
            <ul class="m-0 ps-3 small muted">
              <li>Chọn đúng <b>nhóm máu cần</b> & số đơn vị.</li>
              <li>Gắn <b>bệnh viện</b> / vị trí chính xác.</li>
              <li>Ghi rõ <b>hạn cần</b> (need-by) để ưu tiên.</li>
              <li>Số điện thoại liên hệ luôn sẵn sàng.</li>
            </ul>
          </div>
        </div>
      </div>
    </div>
  </div>
</section>

<section class="section">
  <div class="container">
    <div class="row g-3">
      <div class="col-md-6">
        <div class="card card-soft h-100">
          <div class="card-body">
            <h6 class="fw-bold mb-2"><i class="bi bi-activity me-2 text-warning"></i>Yêu cầu đang mở</h6>
            <!-- TODO: bảng/ danh sách yêu cầu OPEN của chính bạn -->
            <p class="muted mb-2">Bạn chưa có yêu cầu mở.</p>
            <a class="btn btn-outline-secondary pill" href="<c:url value='/recipient/requests/create'/>">Tạo yêu cầu mới</a>
          </div>
        </div>
      </div>
      <div class="col-md-6">
        <div class="card card-soft h-100">
          <div class="card-body">
            <h6 class="fw-bold mb-2"><i class="bi bi-chat-dots me-2 text-primary"></i>Thông báo</h6>
            <!-- TODO: render notifications -->
            <p class="muted mb-0 small">Khi có người hiến cam kết, hệ thống sẽ nhắn ngay tại đây.</p>
          </div>
        </div>
      </div>
    </div>
  </div>
</section>

<%@ include file="/WEB-INF/includes/footer.jspf" %>
