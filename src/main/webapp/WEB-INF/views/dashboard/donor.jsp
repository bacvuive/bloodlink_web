<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="/WEB-INF/includes/header-donor.jspf" %>

<style>
  :root{--bl-red:#e11d48;--bl-muted:#64748b}
  .section{padding:56px 0}.pill{border-radius:999px}
  .card-soft{border:0;border-radius:18px;box-shadow:0 10px 25px rgba(2,8,23,.06)}
  .shadow-soft{box-shadow:0 12px 30px rgba(2,8,23,.10)}
  .hero{position:relative;min-height:62vh;display:flex;align-items:center;background:url('<c:url value="/picture/hero-hospital.jpg"/>') center/cover no-repeat;color:#0b1220}
  .hero::before{content:"";position:absolute;inset:0;background:linear-gradient(90deg,rgba(255,255,255,.9) 0%,rgba(255,255,255,.75) 55%,rgba(255,255,255,.25) 100%)}
  .hero-inner{position:relative;z-index:2;width:100%}
  .muted{color:var(--bl-muted)}
</style>

<section class="hero">
  <div class="container hero-inner py-4">
    <div class="row align-items-center g-4">
      <div class="col-lg-7" data-aos="fade-up">
        <h1 class="display-6 mb-2">Xin chào, <strong>${sessionScope.authUser.fullName}</strong></h1>
        <p class="lead muted">Đây là bảng điều khiển dành cho Người hiến. Bạn có thể xem các ca khẩn gần bạn, quản lý lịch hẹn và cập nhật hồ sơ sức khỏe.</p>
        <div class="d-flex flex-wrap gap-2 mt-3">
          <a class="btn btn-danger pill" href="<c:url value='/donor/pledges'/>"><i class="bi bi-heart-pulse me-1"></i>Ca đã nhận</a>
          <a class="btn btn-outline-secondary pill" href="<c:url value='/donor/profile'/>"><i class="bi bi-person-gear me-1"></i>Cập nhật hồ sơ</a>
          <a class="btn btn-outline-secondary pill" href="<c:url value='/donor/eligibility'/>"><i class="bi bi-clipboard2-check me-1"></i>Kiểm tra đủ điều kiện</a>
        </div>
      </div>
      <div class="col-lg-5" data-aos="fade-left">
        <div class="card card-soft">
          <div class="card-body">
            <h5 class="fw-bold mb-3"><i class="bi bi-lightning-charge-fill me-2 text-danger"></i>Ca khẩn gần bạn</h5>
            <!-- TODO: render danh sách từ server; tạm 3 mẫu -->
            <div class="vstack gap-3">
              <div class="d-flex justify-content-between">
                <div>
                  <div class="fw-semibold">Cần O+ tại Bạch Mai</div>
                  <div class="small text-muted">Hạn: hôm nay • 2 đơn vị</div>
                </div>
                <a class="btn btn-sm btn-outline-danger pill" href="<c:url value='/recipient/requests/1'/>">Xem</a>
              </div>
              <div class="d-flex justify-content-between">
                <div>
                  <div class="fw-semibold">Cần A- tại Chợ Rẫy</div>
                  <div class="small text-muted">Trong 6h • 1 đơn vị</div>
                </div>
                <a class="btn btn-sm btn-outline-danger pill" href="<c:url value='/recipient/requests/2'/>">Xem</a>
              </div>
              <div class="d-flex justify-content-between">
                <div>
                  <div class="fw-semibold">Cần B+ tại Huế</div>
                  <div class="small text-muted">Trong 12h • 2 đơn vị</div>
                </div>
                <a class="btn btn-sm btn-outline-danger pill" href="<c:url value='/recipient/requests/3'/>">Xem</a>
              </div>
            </div>
            <div class="text-end mt-3">
              <a class="small" href="<c:url value='/requests?nearby=1'/>">Xem tất cả →</a>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</section>

<section class="section">
  <div class="container">
    <div class="row g-3">
      <div class="col-md-4">
        <div class="card card-soft h-100">
          <div class="card-body">
            <h6 class="fw-bold mb-2"><i class="bi bi-calendar-check me-2 text-success"></i>Lịch hiến máu</h6>
            <p class="muted">Xem & quản lý lịch hẹn hiến máu của bạn.</p>
            <a class="btn btn-outline-secondary pill" href="<c:url value='/donor/schedule'/>">Mở lịch</a>
          </div>
        </div>
      </div>
      <div class="col-md-4">
        <div class="card card-soft h-100">
          <div class="card-body">
            <h6 class="fw-bold mb-2"><i class="bi bi-geo-alt me-2 text-primary"></i>Điểm hiến máu</h6>
            <p class="muted">Tìm điểm hiến gần nhất, xem chỉ đường.</p>
            <a class="btn btn-outline-secondary pill" href="<c:url value='/centers'/>">Xem bản đồ</a>
          </div>
        </div>
      </div>
      <div class="col-md-4">
        <div class="card card-soft h-100">
          <div class="card-body">
            <h6 class="fw-bold mb-2"><i class="bi bi-bookmark-heart me-2 text-danger"></i>Lịch sử hiến</h6>
            <p class="muted">Theo dõi số lần hiến & chứng nhận.</p>
            <a class="btn btn-outline-secondary pill" href="<c:url value='/donor/history'/>">Xem lịch sử</a>
          </div>
        </div>
      </div>
    </div>
  </div>
</section>

<%@ include file="/WEB-INF/includes/footer.jspf" %>
