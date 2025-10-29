<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c"  uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<%@ include file="/WEB-INF/includes/header.jspf" %>

<style>
  :root{
    --bl-red:#e11d48; --ink:#0f172a; --muted:#64748b; --bd:#eef2f7;
    --card:#ffffff; --soft:#f8fafc;
  }
  .hero{
    background: radial-gradient(1200px 600px at 10% 0%, #ffe4e6 0%, #fff 60%), #fff;
    border-bottom:1px solid var(--bd);
  }
  .hero .headline{ font-weight:800; letter-spacing:.2px; }
  .hero .lead{ color:var(--muted) }

  .card-ed{ border:1px solid var(--bd); border-radius:16px; background:var(--card); height:100% }
  .card-ed .card-body{ padding:1rem 1.1rem }
  .pill{
    display:inline-block; padding:.25rem .6rem; border-radius:999px; font-weight:700;
    background:#fee2e2; color:#991b1b; font-size:.8rem;
  }
  .chip{
    display:inline-block; border:1px dashed #e2e8f0; padding:.35rem .6rem; border-radius:12px; font-weight:600; color:#334155; background:#f8fafc;
  }
  .step{
    display:flex; gap:.8rem; align-items:flex-start;
  }
  .step .num{
    width:34px;height:34px;border-radius:999px; display:grid; place-items:center;
    background:#fee2e2; color:#991b1b; font-weight:800;
  }
  .fact{ border-left:4px solid #22c55e; background:#f0fdf4 }
  .myth{ border-left:4px solid #f97316; background:#fff7ed }
  .fact, .myth{ border-radius:12px; padding:.75rem .9rem; }
  .badge-blood{
    display:inline-grid; place-items:center; min-width:46px; padding:.25rem .55rem; border-radius:999px;
    font-weight:800; color:#fff; background:linear-gradient(135deg, #ef4444, #f59e0b);
    box-shadow:0 6px 16px rgba(239,68,68,.28);
  }
  .cta{
    background: linear-gradient(135deg, #e11d48, #fb7185);
    color:#fff; border:0; border-radius:12px; padding:.7rem 1rem; font-weight:800;
    box-shadow:0 10px 24px rgba(225,29,72,.25);
  }
  .cta:hover{ opacity:.95; color:#fff }
</style>

<section class="hero py-5">
  <div class="container">
    <div class="row align-items-center g-4">
      <div class="col-lg-7">
        <span class="pill mb-2">Giáo dục & Kiến thức</span>
        <h1 class="headline display-5 mb-2">Tất cả những gì bạn cần biết về hiến máu an toàn</h1>
        <p class="lead mb-4">Hiểu đúng – làm đúng – lan tỏa điều tốt đẹp. Tại đây bạn sẽ tìm thấy điều kiện hiến máu, chuẩn bị trước khi hiến, các lưu ý sau hiến, và những hiểu lầm phổ biến.</p>
        <a class="cta" href="${pageContext.request.contextPath}/donor/eligibility">Kiểm tra đủ điều kiện</a>
      </div>
      <div class="col-lg-5">
        <div class="card-ed">
          <div class="card-body">
            <h5 class="mb-3">Nhóm máu & Tương thích</h5>
            <div class="d-flex flex-wrap gap-2 mb-2">
              <span class="badge-blood">O−</span><span class="badge-blood">O+</span>
              <span class="badge-blood">A−</span><span class="badge-blood">A+</span>
              <span class="badge-blood">B−</span><span class="badge-blood">B+</span>
              <span class="badge-blood">AB−</span><span class="badge-blood">AB+</span>
            </div>
            <p class="text-muted small mb-2">Người nhóm O− có thể hiến cho hầu hết; AB+ nhận được từ tất cả. Tuy nhiên, cơ sở y tế sẽ sàng lọc tương thích chi tiết tùy chế phẩm (khối hồng cầu, huyết tương…).</p>
            <a class="link-danger" href="${pageContext.request.contextPath}/requests">Xem các ca đang cần ngay →</a>
          </div>
        </div>
      </div>
    </div>
  </div>
</section>

<main class="py-4">
  <div class="container">
    <div class="row g-4">
      <!-- Điều kiện cơ bản -->
      <div class="col-lg-6">
        <div class="card-ed">
          <div class="card-body">
            <h4 class="mb-3">Điều kiện cơ bản</h4>
            <div class="row g-2">
              <div class="col-6"><span class="chip">18–60 tuổi*</span></div>
              <div class="col-6"><span class="chip">≥ 45/50 kg**</span></div>
              <div class="col-6"><span class="chip">Sức khỏe tốt</span></div>
              <div class="col-6"><span class="chip">Khoảng cách hiến 12 tuần</span></div>
              <div class="col-12 text-muted small mt-2">*Một số nơi nhận từ 17 tuổi có giấy bảo hộ; **giới hạn cân khác nhau tùy địa phương.</div>
            </div>
          </div>
        </div>
      </div>

      <!-- Chuẩn bị trước khi hiến -->
      <div class="col-lg-6">
        <div class="card-ed">
          <div class="card-body">
            <h4 class="mb-3">Chuẩn bị trước khi hiến</h4>
            <div class="step mb-2">
              <div class="num">1</div>
              <div>
                <div class="fw-bold">Ngủ đủ – ăn nhẹ</div>
                <div class="text-muted small">Tránh đồ nhiều dầu mỡ; uống đủ nước.</div>
              </div>
            </div>
            <div class="step mb-2">
              <div class="num">2</div>
              <div>
                <div class="fw-bold">Mang giấy tờ tùy thân</div>
                <div class="text-muted small">CMND/CCCD hoặc giấy tờ hợp lệ theo yêu cầu.</div>
              </div>
            </div>
            <div class="step">
              <div class="num">3</div>
              <div>
                <div class="fw-bold">Khai báo trung thực</div>
                <div class="text-muted small">Tiền sử bệnh, dùng thuốc, xăm hình, phẫu thuật… để bảo đảm an toàn.</div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- Sau khi hiến -->
      <div class="col-lg-6">
        <div class="card-ed">
          <div class="card-body">
            <h4 class="mb-3">Sau khi hiến</h4>
            <ul class="mb-0 text-muted">
              <li>Giữ băng dán 2–4 giờ; tránh mang vác nặng tay vừa hiến.</li>
              <li>Uống nhiều nước, ăn uống đầy đủ; hạn chế rượu bia 24 giờ.</li>
              <li>Nếu choáng/đau bất thường, liên hệ cơ sở y tế ngay.</li>
            </ul>
          </div>
        </div>
      </div>

      <!-- Myth vs Fact -->
      <div class="col-lg-6">
        <div class="card-ed">
          <div class="card-body">
            <h4 class="mb-3">Hiểu lầm & Sự thật</h4>
            <div class="myth mb-2">
              <div class="fw-bold">Myth:</div>
              <div class="small">Hiến máu làm “loãng máu” và yếu đi lâu dài.</div>
            </div>
            <div class="fact">
              <div class="fw-bold">Fact:</div>
              <div class="small">Cơ thể tái tạo thể tích huyết tương trong 24–48h, hồng cầu trong vài tuần; hiến đúng quy định là an toàn.</div>
            </div>
          </div>
        </div>
      </div>

      <!-- CTA -->
      <div class="col-12">
        <div class="card-ed">
          <div class="card-body d-flex align-items-center justify-content-between flex-wrap gap-2">
            <div>
              <div class="fw-bold fs-5">Sẵn sàng lan tỏa sự sống?</div>
              <div class="text-muted">Đăng ký tài khoản hiến máu để nhận thông báo khi có ca phù hợp gần bạn.</div>
            </div>
            <div class="d-flex gap-2">
              <a class="btn btn-outline-danger" href="${pageContext.request.contextPath}/centers">
                <i class="bi bi-geo-alt me-1"></i> Tìm địa điểm hiến
              </a>
              <a class="cta" href="${pageContext.request.contextPath}/register">
                <i class="bi bi-heart-pulse-fill me-1"></i> Bắt đầu hiến máu
              </a>
            </div>
          </div>
        </div>
      </div>

    </div> <!-- /row -->
  </div>
</main>

<%@ include file="/WEB-INF/includes/footer.jspf" %>
