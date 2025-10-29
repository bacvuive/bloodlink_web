<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c"  uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="/WEB-INF/includes/header.jspf" %>

<c:set var="ctx" value="${pageContext.request.contextPath}" />

<style>
  .bl-shell{background:#f8fafc}
  .bl-card{background:#fff;border:1px solid #e5e7eb;border-radius:16px;box-shadow:0 8px 24px rgba(2,8,23,.05)}
  .bl-title{font-weight:800;letter-spacing:.2px}
  .help{color:#64748b;font-size:.9rem}
  .req-badge{display:inline-grid;place-items:center;min-width:44px;padding:.2rem .6rem;border-radius:999px;color:#fff;
    background:linear-gradient(135deg,#ef4444,#f59e0b);font-weight:800}
  .map-wrap{height:340px;border-radius:12px;overflow:hidden;border:1px solid #e5e7eb}
  .form-range::-webkit-slider-thumb{cursor:pointer}
  .sticky-side{position:sticky;top:88px}
</style>

<div class="bl-shell py-4">
  <div class="container">
    <!-- Breadcrumb -->
    <nav aria-label="breadcrumb" class="mb-3">
      <ol class="breadcrumb">
        <li class="breadcrumb-item"><a href="${ctx}/">Home</a></li>
        <li class="breadcrumb-item"><a href="${ctx}/hospital/requests">Yêu cầu bệnh viện</a></li>
        <li class="breadcrumb-item active" aria-current="page">Tạo yêu cầu</li>
      </ol>
    </nav>

    <!-- Flash / lỗi tổng -->
    <c:if test="${not empty requestScope.flash}">
      <div class="alert alert-${flash.type eq 'error' ? 'danger' : (flash.type eq 'warn' ? 'warning' : 'success')}">
        ${fn:escapeXml(flash.message)}
      </div>
    </c:if>

    <div class="row g-4">
      <!-- LEFT: FORM -->
      <div class="col-lg-8">
        <div class="bl-card p-4">
          <div class="d-flex align-items-center gap-2 mb-3">
            <span class="req-badge"><i class="bi bi-droplet-half"></i></span>
            <h3 class="bl-title m-0">Tạo yêu cầu truyền máu (Bệnh viện)</h3>
          </div>
          <p class="help mb-4">
            Điền thông tin ca cần máu. Hệ thống sẽ ưu tiên ghép nối với người hiến phù hợp và gần nhất.
          </p>

          <div id="flash" class="alert alert-success d-none" role="alert">Tạo yêu cầu thành công.</div>

          <form method="post" action="#" id="createForm" novalidate>
            <!-- CSRF (nếu có) -->
            <c:if test="${not empty requestScope.csrfToken}">
              <input type="hidden" name="csrf" value="${fn:escapeXml(requestScope.csrfToken)}"/>
            </c:if>

            <!-- THÔNG TIN CHUYÊN MÔN -->
            <div class="mb-4">
              <h6 class="text-uppercase text-muted fw-bold mb-2">Thông tin chuyên môn</h6>
              <div class="row g-3">
                <div class="col-md-4">
                  <label class="form-label">Bệnh viện yêu cầu (from_hospital_id) <span class="text-danger">*</span></label>
                  <input type="number" class="form-control" name="fromHospitalId" id="fromHospitalId" required/>
                  <div class="invalid-feedback">Nhập hospital_id của bệnh viện bạn.</div>
                </div>
                <div class="col-md-4">
                  <label class="form-label">Nhóm máu cần <span class="text-danger">*</span></label>
                  <select class="form-select" name="bloodGroup" id="bloodType" required>
                    <option value="">-- Chọn --</option>
                    <c:forEach var="bt" items="${requestScope.bloodTypes != null ? requestScope.bloodTypes : ['O+','O-','A+','A-','B+','B-','AB+','AB-']}">
                      <option value="${bt}" <c:if test="${param.blood_type_needed == bt}">selected</c:if>>${bt}</option>
                    </c:forEach>
                  </select>
                  <div class="invalid-feedback">Hãy chọn nhóm máu.</div>
                </div>
                <div class="col-md-4">
                  <label class="form-label">Chế phẩm (component) <span class="text-danger">*</span></label>
                  <select class="form-select" name="component" id="component" required>
                    <option value="RBC">RBC</option>
                    <option value="PLT">PLT</option>
                    <option value="FFP">FFP</option>
                    <option value="WB">WB</option>
                  </select>
                  <div class="invalid-feedback">Chọn chế phẩm.</div>
                </div>
                <div class="col-md-4">
                  <label class="form-label">Số đơn vị (bag) <span class="text-danger">*</span></label>
                  <input type="number" min="1" max="20" step="1" class="form-control" name="quantity"
                         value="${param.quantity != null ? param.quantity : 2}" required/>
                  <div class="invalid-feedback">Nhập từ 1–20 đơn vị.</div>
                </div>

                <div class="col-md-4">
                  <label class="form-label">Cần trước (deadline)</label>
                  <input type="datetime-local" class="form-control" name="need_by"
                         value="${fn:escapeXml(param.need_by)}" />
                  <div class="form-text">Có thể để trống nếu không gấp.</div>
                </div>
              </div>
            </div>

            <!-- Lược bỏ thông tin bệnh nhân trong bản tối giản -->

            <!-- Lược bỏ vị trí tiếp nhận trong bản tối giản -->

            <!-- Lược bỏ ghi chú trong bản tối giản -->

            <div class="d-flex align-items-center gap-2">
              <button type="submit" class="btn btn-danger">
                <i class="bi bi-plus-circle me-1"></i> Tạo yêu cầu
              </button>
              <a class="btn btn-outline-secondary" href="${ctx}/hospital/requests">Huỷ</a>
            </div>
          </form>
        </div>
      </div>

      <!-- RIGHT: TÓM TẮT / GỢI Ý -->
      <div class="col-lg-4">
        <div class="bl-card p-3 sticky-side">
          <h6 class="text-uppercase text-muted fw-bold mb-3">Tóm tắt</h6>
          <ul class="list-group list-group-flush" id="summary">
            <li class="list-group-item d-flex justify-content-between align-items-center">
              Nhóm máu
              <span class="badge text-bg-danger" id="s-bt">—</span>
            </li>
            <li class="list-group-item d-flex justify-content-between align-items-center">
              Số đơn vị
              <span class="badge text-bg-secondary" id="s-units">—</span>
            </li>
            <li class="list-group-item d-flex justify-content-between align-items-center">
              Deadline
              <span class="badge text-bg-secondary" id="s-needby">—</span>
            </li>
            <li class="list-group-item">
              <div class="small text-muted">Vị trí:</div>
              <div id="s-loc" class="fw-semibold">—</div>
              <div class="small text-muted">Lat/Lon: <span id="s-latlon">—</span></div>
            </li>
          </ul>

          <hr>
          <h6 class="text-uppercase text-muted fw-bold mb-2">Gợi ý nhập liệu</h6>
          <ul class="small text-muted ps-3 mb-0">
            <li>Ưu tiên điền deadline nếu ca khẩn để hệ thống sắp xếp ưu tiên.</li>
            <li>Đơn vị (bag) thường 250–350ml/bag tuỳ loại chế phẩm.</li>
            <li>Ghi chú ngắn gọn, tránh lộ thông tin cá nhân nhạy cảm.</li>
          </ul>
        </div>
      </div>
    </div>
  </div>
</div>

<script>
  (function(){
    const f = document.getElementById('createForm');
    const flash = document.getElementById('flash');
    const bt = document.getElementById('bloodType');
    const comp = document.getElementById('component');
    const units = f.querySelector('[name="quantity"]');
    const needby = f.querySelector('[name="need_by"]');
    const loc = { value: '' };
    const lat = { value: '' };
    const lon = { value: '' };
    const fromHosp = document.getElementById('fromHospitalId');

    // Tóm tắt
    const sBt = document.getElementById('s-bt');
    const sUnits = document.getElementById('s-units');
    const sNeed = document.getElementById('s-needby');
    const sLoc = document.getElementById('s-loc');
    const sLatLon = document.getElementById('s-latlon');

    function fmtDeadline(v){
      if(!v) return '—';
      try { return new Date(v).toLocaleString(); } catch(e){ return v; }
    }
    function syncSummary(){
      sBt.textContent = bt.value || '—';
      sUnits.textContent = units.value || '—';
      sNeed.textContent = fmtDeadline(needby.value);
      sLoc.textContent = loc.value || '—';
      const a = lat.value?.trim(), b = lon.value?.trim();
      sLatLon.textContent = (a && b) ? (a + ', ' + b) : '—';
    }
    ['change','input'].forEach(ev=>{
      [bt,units,needby,loc,lat,lon].forEach(el=> el.addEventListener(ev, syncSummary));
    });
    syncSummary();

    // Datetime min = now
    try {
      // no min constraint needed in minimal form
    } catch(e){}

    // Client-side validate
    f.addEventListener('submit', async function(e){
      let u = parseInt(units.value || '0', 10);
      if (isNaN(u) || u < 1) { u = 1; }
      if (u > 20) { u = 20; }
      units.value = u;

      if (!f.checkValidity()) {
        e.preventDefault(); e.stopPropagation();
      }
      f.classList.add('was-validated');
      if (!f.checkValidity()) return;

    // Submit tới API tạo yêu cầu
      e.preventDefault();
      try{
        const params = new URLSearchParams();
        params.set('action','create');
        params.set('fromHospitalId', fromHosp.value.trim());
        params.set('toHospitalId', '');
        params.set('bloodGroup', bt.value);
        params.set('component', comp.value);
        params.set('quantity', String(u));

        const base = document.body.getAttribute('data-base') || '';
        const res = await fetch(base + '${pageContext.request.contextPath}/api/blood-requests', {
          method: 'POST',
          headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
          body: params.toString()
        });
        if (!res.ok) throw new Error('HTTP '+res.status);
        // Hiển thị flash thành công
        flash.classList.remove('d-none');
        // Reset nhẹ một phần
        // f.reset();
      } catch(err){
        alert('Tạo yêu cầu thất bại: ' + err.message);
      }
    });

    // Bản tối giản: bỏ bản đồ
  })();
</script>
