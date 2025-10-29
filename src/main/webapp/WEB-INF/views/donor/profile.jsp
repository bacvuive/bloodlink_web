<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="/WEB-INF/includes/header.jspf" %>

<style>
  :root{
    --bl-red:#e11d48; --bl-dark:#0f172a; --bl-text:#0b1220; --bl-muted:#64748b;
    --bl-border:#e9eef5;
  }
  body{ font-family:Inter,system-ui,-apple-system,Segoe UI,Roboto,Helvetica,Arial,"Apple Color Emoji","Segoe UI Emoji",sans-serif; background:#fbfcfe }
  .page-title{ font-weight:800; letter-spacing:.2px }
  .card-soft{ border:1px solid var(--bl-border); border-radius:20px; box-shadow:0 12px 30px rgba(2,8,23,.06); overflow:hidden }
  .pill{ border-radius:999px }
  .muted{ color:var(--bl-muted) }
  .avatar{
    width:84px;height:84px;border-radius:999px;display:inline-flex;align-items:center;justify-content:center;
    background:#fff1f2;color:#b91c1c;font-weight:800;font-size:1.75rem;border:1px solid #ffe4e6;
  }
  .badge-soft{ background:#fff5f5; border:1px solid #ffdada; color:#b91c1c; }
  .section{ padding:28px 0 }
  .shadow-soft{ box-shadow:0 12px 30px rgba(2,8,23,.08) }
  .progress-slim{ height:8px; border-radius:999px; background:#f1f5f9 }
  .help-hint{ font-size:.94rem; color:#475569 }
  .map-mini{ width:100%; height:260px; border-radius:14px; border:1px solid var(--bl-border) }
  .empty-state{ text-align:center; padding:36px 18px; color:#64748b }
  .empty-state .icon{ font-size:2rem; opacity:.8 }
  .floating-label .form-floating>label{ color:#64748b }
  .btn-danger{ box-shadow:0 10px 20px rgba(225,29,72,.18) }
  .btn[disabled]{ opacity:.75 }
</style>

<div class="container section">
  <!-- Flash message -->
  <c:if test="${not empty sessionScope.flash_success}">
    <div class="alert alert-success shadow-soft mb-3">
      ${sessionScope.flash_success}
    </div>
    <c:remove var="flash_success" scope="session"/>
  </c:if>
  <c:if test="${not empty sessionScope.flash_error}">
    <div class="alert alert-danger shadow-soft mb-3">
      ${sessionScope.flash_error}
    </div>
    <c:remove var="flash_error" scope="session"/>
  </c:if>

  <div class="d-flex align-items-center justify-content-between mb-3">
    <h1 class="page-title mb-0">Hồ sơ Người hiến</h1>
    <span class="badge badge-soft pill px-3 py-2"><i class="bi bi-heart-pulse me-1"></i> Trạng thái: Sẵn sàng hiến</span>
  </div>
  <p class="muted">Quản lý thông tin cá nhân, nhóm máu, vị trí và lịch sử hiến máu của bạn.</p>

  <div class="row g-4 mt-1">
    <!-- LEFT COLUMN -->
    <div class="col-lg-4">
      <!-- Profile summary -->
      <div class="card card-soft">
        <div class="card-body">
          <div class="d-flex align-items-center gap-3">
            <div class="avatar">
              <c:choose>
                <c:when test="${not empty sessionScope.authUser.fullName}">
                  <c:out value="${fn:toUpperCase(sessionScope.authUser.fullName.substring(0,1))}"/>
                </c:when>
                <c:otherwise>BL</c:otherwise>
              </c:choose>
            </div>
            <div>
              <div class="fw-bold fs-5">
                <c:out value="${sessionScope.authUser.fullName != null ? sessionScope.authUser.fullName : 'Người hiến ẩn danh'}"/>
              </div>
              <div class="muted small"><i class="bi bi-envelope me-1"></i><c:out value="${sessionScope.authUser.email}"/></div>
              <div class="muted small"><i class="bi bi-telephone me-1"></i><c:out value="${sessionScope.authUser.phone}"/></div>
            </div>
          </div>

          <hr>
          <div class="row g-2 text-center">
            <div class="col-4">
              <div class="small muted">Nhóm máu</div>
              <div class="h5 mb-0"><c:out value="${sessionScope.authUser.bloodType != null ? sessionScope.authUser.bloodType : '—'}"/></div>
            </div>
            <div class="col-4">
              <div class="small muted">Đã hiến</div>
              <div class="h5 mb-0">—</div>
            </div>
            <div class="col-4">
              <div class="small muted">Cấp bậc</div>
              <div class="h5 mb-0">Newbie</div>
            </div>
          </div>

          <div class="mt-3">
            <div class="progress progress-slim">
              <div class="progress-bar bg-danger" role="progressbar" style="width: 25%"></div>
            </div>
            <div class="small muted mt-1">Tiến độ lên hạng tiếp theo</div>
          </div>
        </div>
      </div>

      <!-- Badges -->
      <div class="card card-soft mt-3">
        <div class="card-body">
          <div class="fw-bold mb-2">Huy hiệu</div>
          <div class="d-flex flex-wrap gap-2">
            <span class="badge text-bg-light border"><i class="bi bi-stars me-1"></i>Lần đầu</span>
            <span class="badge text-bg-light border"><i class="bi bi-geo-alt me-1"></i>Địa phương</span>
            <span class="badge text-bg-light border"><i class="bi bi-heart-fill me-1"></i>Tình nguyện</span>
          </div>
        </div>
      </div>

      <!-- Mini map (Leaflet, nếu có lat/lon) -->
      <div class="card card-soft mt-3">
        <div class="card-body">
          <div class="fw-bold mb-2">Vị trí của tôi</div>
          <div id="miniMap" class="map-mini"></div>
          <div class="help-hint mt-2">Dùng toạ độ bên phải để lưu vị trí gần nhà/bệnh viện bạn thường đến.</div>
        </div>
      </div>
    </div>

    <!-- RIGHT COLUMN -->
    <div class="col-lg-8">
      <!-- Update form -->
      <div class="card card-soft">
        <div class="card-body">
          <div class="d-flex align-items-center justify-content-between">
            <div class="fw-bold fs-5">Cập nhật thông tin</div>
            <span class="small muted">Trường có dấu * là bắt buộc</span>
          </div>

          <form class="row g-3 mt-1" method="post" action="${pageContext.request.contextPath}/donor/profile" id="profileForm" novalidate>
            <div class="col-md-6 floating-label">
              <div class="form-floating">
                <input class="form-control" id="fullName" name="fullName" required
                       value="${sessionScope.authUser.fullName}">
                <label for="fullName">Họ và tên *</label>
              </div>
            </div>

            <div class="col-md-6 floating-label">
              <div class="form-floating">
                <input class="form-control" id="phone" name="phone" required
                       pattern="^0\\d{9,10}$"
                       placeholder="098xxxxxxx"
                       value="${sessionScope.authUser.phone}">
                <label for="phone">Số điện thoại *</label>
              </div>
              <div class="form-text">Định dạng: 0XXXXXXXXX/0XXXXXXXXXX</div>
            </div>

            <div class="col-md-6 floating-label">
              <div class="form-floating">
                <c:set var="bt" value="${sessionScope.authUser.bloodType}"/>
                <select class="form-select" id="bloodType" name="bloodType" required>
                  <c:forEach var="opt" items="${['O+','O-','A+','A-','B+','B-','AB+','AB-']}">
                    <option value="${opt}" <c:if test="${opt == bt}">selected</c:if>>${opt}</option>
                  </c:forEach>
                </select>
                <label for="bloodType">Nhóm máu *</label>
              </div>
            </div>

            <div class="col-md-6 floating-label">
              <div class="form-floating">
                <input class="form-control" id="address" name="address"
                       value="${sessionScope.authUser.address}">
                <label for="address">Địa chỉ</label>
              </div>
            </div>

            <div class="col-md-12">
              <label class="form-label">Tọa độ (tùy chọn)</label>
              <div class="input-group">
                <span class="input-group-text"><i class="bi bi-geo-alt"></i> Lat</span>
                <input class="form-control" name="lat" inputmode="decimal" placeholder="16.04708"
                       value="${sessionScope.authUser.lat}">
                <span class="input-group-text">Lon</span>
                <input class="form-control" name="lon" inputmode="decimal" placeholder="108.20623"
                       value="${sessionScope.authUser.lon}">
              </div>
              <div class="form-text">Điền nếu muốn hiển thị vị trí trên bản đồ.</div>
            </div>

            <div class="col-12 d-flex align-items-center gap-2">
              <button class="btn btn-danger pill px-4" type="submit" id="saveBtn">
                <i class="bi bi-save me-2"></i><span>Cập nhật</span>
              </button>
              <a class="btn btn-outline-secondary pill" href="${pageContext.request.contextPath}/donor/eligibility">
                <i class="bi bi-list-check me-2"></i>Kiểm tra điều kiện hiến
              </a>
            </div>
          </form>
        </div>
      </div>

      <!-- Donation history -->
      <div class="card card-soft mt-3">
        <div class="card-body">
          <div class="fw-bold mb-2">Lịch sử hiến máu</div>
          <div class="table-responsive">
            <table class="table align-middle">
              <thead>
                <tr>
                  <th>Ngày</th>
                  <th>Địa điểm</th>
                  <th>Đơn vị</th>
                  <th>Ghi chú</th>
                </tr>
              </thead>
              <tbody class="small">
                <tr>
                  <td colspan="4">
                    <div class="empty-state">
                      <div class="icon mb-2"><i class="bi bi-inboxes"></i></div>
                      Chưa có dữ liệu hiến máu. Khi bạn có lần hiến đầu tiên, bảng này sẽ tự cập nhật.
                    </div>
                  </td>
                </tr>
              </tbody>
            </table>
          </div>
          <div class="help-hint">Bảng này sẽ hiển thị các lần hiến của bạn khi có dữ liệu.</div>
        </div>
      </div>
    </div>
  </div>
</div>

<script>
  (function(){
    // Nút loading khi submit
    var f = document.getElementById('profileForm');
    var btn = document.getElementById('saveBtn');
    if (f && btn) {
      f.addEventListener('submit', function(){
        btn.setAttribute('disabled', 'disabled');
        btn.querySelector('span').textContent = 'Đang lưu...';
      });
    }

    // Mini leaflet map nếu có tọa độ
    var rawLat = "${sessionScope.authUser.lat}";
    var rawLon = "${sessionScope.authUser.lon}";
    var lat = parseFloat(rawLat);
    var lon = parseFloat(rawLon);
    if (!isNaN(lat) && !isNaN(lon) && window.L) {
      try {
        var map = L.map('miniMap', { zoomControl: false }).setView([lat, lon], 14);
        L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {attribution:'&copy; OpenStreetMap'}).addTo(map);
        L.marker([lat, lon]).addTo(map).bindPopup('Vị trí của bạn');
        setTimeout(function(){ map.invalidateSize(); }, 250);
      } catch (e) { /* ignore */ }
    } else {
      var el = document.getElementById('miniMap');
      if (el) el.classList.add('d-none');
    }
  })();
</script>

<%@ include file="/WEB-INF/includes/footer.jspf" %>
