<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="/WEB-INF/includes/header.jspf" %>

<style>
  :root{
    --bl-red:#e11d48; --bl-dark:#0f172a; --bl-muted:#64748b; --bl-border:#eef2f7;
    --hero-grad: linear-gradient(135deg, #fff0f3 0%, #f8fbff 100%);
  }
  .wrap{ padding-bottom:64px }

  /* ===== HERO ===== */
  .hero-rq{
    background: var(--hero-grad);
    border-bottom:1px solid var(--bl-border);
  }
  .chip{
    background:#fff; border:1px solid #ffe4e8; border-radius:999px;
    padding:.4rem .75rem; display:inline-flex; align-items:center; gap:.5rem;
    box-shadow:0 8px 24px rgba(2,8,23,.06)
  }
  .chip .dot{ width:9px; height:9px; background:#ef4444; border-radius:999px; display:inline-block }
  .hero-title{ font-weight:800; letter-spacing:.2px }
  .hero-sub{ color:var(--bl-muted) }

  /* ===== CARD / FORM ===== */
  .card-soft{ border:1px solid var(--bl-border); border-radius:18px; box-shadow:0 10px 30px rgba(2,8,23,.06) }
  .section-title{ font-weight:800 }
  label.form-label{ font-weight:600 }
  .help{ color:var(--bl-muted); font-size:.9rem }

  .sticky-preview{
    position:sticky; top:88px;
  }

  /* progress hint */
  .steps{ display:flex; gap:12px; align-items:center; flex-wrap:wrap }
  .step{
    display:flex; align-items:center; gap:.5rem; padding:.4rem .7rem; border-radius:999px;
    background:#fff; border:1px dashed #fde2e7; color:#c21f2a; font-weight:700
  }

  /* buttons */
  .btn-primary-bl{
    background:var(--bl-red); border:0; font-weight:800; border-radius:12px;
  }
  .btn-primary-bl:hover{ opacity:.92 }

  /* small success toast */
  .toast-bl{
    position: fixed; right: 16px; bottom: 16px;
    background:#16a34a; color:#fff; padding:.75rem 1rem; border-radius:12px;
    box-shadow:0 10px 30px rgba(2,8,23,.20); display:none; z-index:1060;
  }

  /* map */
  #rqMap{ width:100%; height:320px; border-radius:12px; border:1px solid #e5e7eb; }
  #rqMapFallback iframe{ width:100%; height:320px; border:0; border-radius:12px }
</style>

<div class="wrap">

  <!-- ===== HERO ===== -->
  <section class="hero-rq py-4">
    <div class="container">
      <div class="row align-items-center g-4">
        <div class="col-lg-7" data-aos="fade-up">
          <div class="chip mb-2"><span class="dot"></span> Tạo yêu cầu hiến máu khẩn</div>
          <h1 class="hero-title display-6 mb-1">Cần máu <span class="text-danger">khẩn cấp</span> – hãy miêu tả thật rõ</h1>
          <p class="hero-sub mb-3">Thông tin chính xác giúp hệ thống kết nối đến những người hiến tương thích gần bạn nhanh hơn.</p>
          <div class="steps">
            <div class="step"><i class="bi bi-bloodtype"></i> Nhóm máu</div>
            <div class="step"><i class="bi bi-123"></i> Số đơn vị</div>
            <div class="step"><i class="bi bi-geo-alt"></i> Địa điểm</div>
            <div class="step"><i class="bi bi-calendar2-week"></i> Hạn cần</div>
          </div>
        </div>
        <div class="col-lg-5" data-aos="zoom-in">
          <div class="card card-soft">
            <div class="card-body d-flex align-items-center gap-3">
              <div class="display-6 text-danger"><i class="bi bi-heart-pulse-fill"></i></div>
              <div>
                <div class="fw-bold">Thời gian phản hồi trung bình</div>
                <div class="text-muted small">15–30 phút tại khu vực nội thành</div>
              </div>
            </div>
          </div>
        </div>
      </div>  
    </div>
  </section>

  <!-- ===== FORM + PREVIEW ===== -->
  <section class="py-4">
    <div class="container">
      <div class="row g-4">
        <!-- LEFT: FORM -->
        <div class="col-lg-7" data-aos="fade-up">
          <div class="card card-soft">
            <div class="card-body">
              <h3 class="section-title mb-2">Thông tin yêu cầu</h3>
              <p class="help mb-3">Các trường đánh dấu * là bắt buộc. Bạn có thể ghim vị trí trên bản đồ hoặc chỉ nhập địa chỉ.</p>

              <c:if test="${not empty error}">
                <div class="alert alert-danger"><i class="bi bi-exclamation-triangle me-1"></i>${error}</div>
              </c:if>
              <c:if test="${not empty sessionScope.flash_success}">
                <div class="alert alert-success"><i class="bi bi-check-circle me-1"></i>${sessionScope.flash_success}</div>
                <c:remove var="flash_success" scope="session"/>
              </c:if>

              <form method="post" action="<c:url value='/recipient/requests/create'/>" id="rqForm" novalidate>
                <div class="row g-3">
                  <div class="col-md-6">
                    <label class="form-label">Nhóm máu cần* </label>
                    <select class="form-select" name="bloodTypeNeeded" id="bloodTypeNeeded" required>
                      <option value="">— Chọn nhóm máu —</option>
                      <option>O-</option><option>O+</option>
                      <option>A-</option><option>A+</option>
                      <option>B-</option><option>B+</option>
                      <option>AB-</option><option>AB+</option>
                    </select>
                    <div class="invalid-feedback">Vui lòng chọn nhóm máu.</div>
                  </div>
                  <div class="col-md-6">
                    <label class="form-label">Số đơn vị cần* </label>
                    <input type="number" min="1" max="50" class="form-control" name="unitsNeeded" id="unitsNeeded" required>
                    <div class="invalid-feedback">Nhập số đơn vị hợp lệ (1–50).</div>
                  </div>

                  <div class="col-12">
                    <label class="form-label">Địa điểm tiếp nhận* </label>
                    <input type="text" class="form-control" name="locationText" id="locationText"
                           placeholder="VD: Khoa Truyền Máu, BV Chợ Rẫy, 201B Nguyễn Chí Thanh, Q5, TP.HCM" required>
                    <div class="invalid-feedback">Vui lòng nhập địa điểm.</div>
                    <div class="help mt-1"><i class="bi bi-geo"></i> Bạn có thể dùng nút “Lấy vị trí hiện tại” hoặc ghim trên bản đồ.</div>
                  </div>

                  <div class="col-md-6">
                    <label class="form-label">Hạn cần trước* </label>
                    <input type="datetime-local" class="form-control" name="needBy" id="needBy" required>
                    <div class="invalid-feedback">Vui lòng chọn thời gian hợp lệ (trong tương lai).</div>
                  </div>

                  <div class="col-md-6 d-flex align-items-end gap-2">
                    <button type="button" id="btnLocate" class="btn btn-outline-secondary w-100">
                      <i class="bi bi-crosshair me-1"></i> Lấy vị trí hiện tại
                    </button>
                    <button type="button" id="btnClearPin" class="btn btn-outline-danger">
                      <i class="bi bi-x-lg"></i>
                    </button>
                  </div>

                  <div class="col-12">
                    <div id="rqMap" aria-label="Bản đồ chọn vị trí"></div>
                    <div id="rqMapFallback" class="mt-2 d-none">
                      <iframe
                        src="https://www.openstreetmap.org/export/embed.html?bbox=102.14441%2C8.179066%2C109.46966%2C23.392694&layer=mapnik"></iframe>
                    </div>
                    <input type="hidden" name="lat" id="lat">
                    <input type="hidden" name="lon" id="lon">
                  </div>

                  <div class="col-12">
                    <button class="btn btn-primary-bl px-4" type="submit">
                      <i class="bi bi-send-check me-2"></i> Gửi yêu cầu
                    </button>
                    <a class="btn btn-outline-secondary ms-2" href="<c:url value='/requests'/>">Hủy</a>
                  </div>
                </div>
              </form>
            </div>
          </div>
        </div>

        <!-- RIGHT: PREVIEW / TIPS -->
        <div class="col-lg-5" data-aos="fade-left">
          <div class="sticky-preview">
            <div class="card card-soft mb-3">
              <div class="card-body">
                <div class="d-flex align-items-center gap-2 mb-2">
                  <div class="text-danger fs-4"><i class="bi bi-megaphone-fill"></i></div>
                  <h5 class="m-0">Bản xem trước</h5>
                </div>
                <div id="preview">
                  <div class="mb-1"><span class="badge text-bg-danger">OPEN</span></div>
                  <div class="fw-bold" id="pvTitle">Cần nhóm máu —</div>
                  <div class="text-muted small" id="pvMeta">Đơn vị: — · Hạn cần: —</div>
                  <div class="mt-2" id="pvLoc"><i class="bi bi-geo-alt"></i> —</div>
                </div>
              </div>
            </div>

            <div class="card card-soft">
              <div class="card-body">
                <div class="d-flex align-items-center gap-2 mb-2">
                  <div class="text-primary fs-4"><i class="bi bi-lightbulb-fill"></i></div>
                  <h5 class="m-0">Mẹo để được hỗ trợ nhanh</h5>
                </div>
                <ul class="m-0 ps-3">
                  <li>Địa điểm càng rõ (khoa/phòng/tầng) càng tốt.</li>
                  <li>Thời gian “Hạn cần trước” sát thực tế để hệ thống ưu tiên.</li>
                  <li>Đính vị trí bản đồ giúp người hiến tìm nhanh.</li>
                </ul>
              </div>
            </div>
          </div>
        </div>

      </div> <!-- row -->
    </div>
  </section>

  <div class="toast-bl" id="toastOk"><i class="bi bi-check2-circle me-1"></i> Yêu cầu đã gửi!</div>
</div>

<script>
  // ===== Form client validation =====
  (function(){
    const form = document.getElementById('rqForm');
    form.addEventListener('submit', function(e){
      // needBy must be in the future
      const dt = document.getElementById('needBy').value;
      if (dt) {
        const t = new Date(dt);
        if (isNaN(t.getTime()) || t.getTime() <= Date.now()) {
          document.getElementById('needBy').setCustomValidity('invalid');
        } else {
          document.getElementById('needBy').setCustomValidity('');
        }
      }
      if (!form.checkValidity()) {
        e.preventDefault();
        e.stopPropagation();
      }
      form.classList.add('was-validated');
    }, false);
  })();

  // ===== Live preview =====
  (function(){
    const blood = document.getElementById('bloodTypeNeeded');
    const units = document.getElementById('unitsNeeded');
    const loc   = document.getElementById('locationText');
    const needBy= document.getElementById('needBy');

    function fmtDate(v){
      if(!v) return '—';
      try{
        const d = new Date(v);
        return d.toLocaleString('vi-VN');
      }catch(_){ return v; }
    }
    function upd(){
      document.getElementById('pvTitle').textContent = 'Cần nhóm máu ' + (blood.value || '—');
      document.getElementById('pvMeta').textContent  = 'Đơn vị: ' + (units.value || '—') + ' · Hạn cần: ' + fmtDate(needBy.value);
      document.getElementById('pvLoc').innerHTML     = '<i class="bi bi-geo-alt"></i> ' + (loc.value || '—');
    }
    [blood, units, loc, needBy].forEach(el => el.addEventListener('input', upd));
    upd();
  })();

  // ===== Map (Leaflet) with graceful fallback =====
  (function(){
    const mapEl = document.getElementById('rqMap');
    const fbEl  = document.getElementById('rqMapFallback');
    const latEl = document.getElementById('lat');
    const lonEl = document.getElementById('lon');
    let map, marker;

    function ensureMap(){
      if (!window.L) {
        fbEl.classList.remove('d-none');
        mapEl.classList.add('d-none');
        return null;
      }
      if (!map) {
        const vnBounds = [[8.179066,102.14441],[23.392694,109.46966]];
        map = L.map('rqMap',{
          maxBounds:L.latLngBounds(vnBounds),
          maxBoundsViscosity:1.0, minZoom:5, maxZoom:18,
          scrollWheelZoom:true
        }).fitBounds(L.latLngBounds(vnBounds).pad(-0.25));
        L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',{
          attribution:'&copy; OpenStreetMap'
        }).addTo(map);
        setTimeout(()=>map.invalidateSize(), 200);

        map.on('click', function(ev){
          placeMarker(ev.latlng.lat, ev.latlng.lng);
        });
      }
      return map;
    }

    function placeMarker(lat, lng){
      if (!map) return;
      if (marker) marker.remove();
      marker = L.marker([lat, lng], {draggable:true}).addTo(map);
      marker.on('dragend', function(){
        const p = marker.getLatLng();
        latEl.value = p.lat.toFixed(6);
        lonEl.value = p.lng.toFixed(6);
      });
      latEl.value = lat.toFixed(6);
      lonEl.value = lng.toFixed(6);
      map.setView([lat, lng], 15, {animate:true});
    }

    // buttons
    document.getElementById('btnLocate').addEventListener('click', function(){
      const m = ensureMap(); if (!m) return;
      if (!navigator.geolocation){
        alert('Trình duyệt không hỗ trợ định vị.');
        return;
      }
      navigator.geolocation.getCurrentPosition(function(pos){
        placeMarker(pos.coords.latitude, pos.coords.longitude);
      }, function(){
        alert('Không thể lấy vị trí hiện tại. Bạn hãy ghim thủ công trên bản đồ.');
      }, {enableHighAccuracy:true, timeout:7000});
    });

    document.getElementById('btnClearPin').addEventListener('click', function(){
      if (marker) { marker.remove(); marker = null; }
      latEl.value = ''; lonEl.value = '';
    });

    ensureMap();
  })();

  // ===== Tiny toast after submit redirect (optional) =====
  (function(){
    const ok = document.getElementById('toastOk');
    const qs = new URLSearchParams(location.search);
    if (qs.get('ok') === '1'){
      ok.style.display = 'block';
      setTimeout(()=> ok.style.display='none', 2500);
    }
  })();
</script>

<%@ include file="/WEB-INF/includes/footer.jspf" %>
