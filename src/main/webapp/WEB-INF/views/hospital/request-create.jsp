<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c"  uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="/WEB-INF/includes/header.jspf" %>

<style>
  .card-soft{border:1px solid #eaeef5;border-radius:16px}
  .chip{display:inline-block;padding:.4rem .7rem;border:1px solid #e5e7eb;border-radius:999px;cursor:pointer;font-weight:700;margin-right:.4rem;margin-bottom:.4rem}
  .chip.active{background:#f43f5e;color:#fff;border-color:#f43f5e}
  .stepper{display:flex;align-items:center;border:1px solid #e5e7eb;border-radius:12px;overflow:hidden}
  .stepper input{width:90px;text-align:center;border:0;padding:.5rem}
  .stepper button{width:40px;border:0;background:#f8fafc}
  #map{height:320px;border-radius:12px;border:1px solid #e5e7eb}
</style>

<div class="container my-4">
  <div class="d-flex align-items-center justify-content-between mb-3">
    <h3 class="fw-bold m-0">Tạo yêu cầu máu (Bệnh viện)</h3>
    <a class="btn btn-outline-secondary" href="${pageContext.request.contextPath}/hospital/requests">&larr; Quay lại danh sách</a>
  </div>

  <c:if test="${not empty errs}">
    <div class="alert alert-danger">
      <ul class="mb-0">
        <c:forEach var="e" items="${errs}"><li>${fn:escapeXml(e)}</li></c:forEach>
      </ul>
    </div>
  </c:if>

  <form method="post" class="card card-soft p-3" onsubmit="return beforeSubmit()">
    <div class="row g-3">
      <!-- Nhóm máu -->
      <div class="col-12">
        <label class="form-label fw-bold">Nhóm máu cần</label><br>
        <div id="bloodChips">
          <c:set var="selectedBT" value="${empty blood_type ? 'O+' : blood_type}"/>
          <c:forEach var="bt" items="${['O+','O-','A+','A-','B+','B-','AB+','AB-']}">
            <span class="chip ${selectedBT==bt?'active':''}" data-val="${bt}">${bt}</span>
          </c:forEach>
        </div>
        <input type="hidden" name="blood_type" id="blood_type" value="${selectedBT}">
      </div>

      <!-- Số đơn vị -->
      <div class="col-md-4">
        <label class="form-label fw-bold">Số đơn vị</label>
        <div class="stepper">
          <button type="button" onclick="step(-1)">-</button>
          <input id="units" name="units" type="number" min="1" step="1" value="${empty units ? 1 : units}">
          <button type="button" onclick="step(1)">+</button>
        </div>
        <div class="form-text">Thông thường 1–4 đơn vị tuỳ ca.</div>
      </div>

      <!-- Ngày giờ cần -->
      <div class="col-md-4">
        <label class="form-label fw-bold">Ngày cần trước</label>
        <input name="need_date" id="need_date" type="date" class="form-control"
               value="${empty need_date ? defaultNeedDate : need_date}">
      </div>
      <div class="col-md-4">
        <label class="form-label fw-bold">Giờ cần trước</label>
        <input name="need_time" id="need_time" type="time" class="form-control"
               value="${empty need_time ? fn:substring(defaultNeedTime,0,5) : need_time}">
      </div>

      <!-- Vị trí -->
      <div class="col-12">
        <label class="form-label fw-bold">Vị trí/Khoa/Phòng</label>
        <input name="location" id="location" class="form-control"
               placeholder="VD: Khoa Cấp cứu – BV Bạch Mai, phòng 102"
               value="${fn:escapeXml(location)}">
      </div>

      <!-- Bản đồ -->
      <div class="col-lg-6">
        <label class="form-label fw-bold">Bản đồ (tuỳ chọn)</label>
        <div id="map"></div>
        <div class="form-text">Click lên bản đồ để gán toạ độ.</div>
      </div>
      <div class="col-lg-6">
        <div class="row g-3">
          <div class="col-md-6">
            <label class="form-label fw-bold">Lat</label>
            <input name="lat" id="lat" class="form-control" value="${lat}">
          </div>
          <div class="col-md-6">
            <label class="form-label fw-bold">Lon</label>
            <input name="lon" id="lon" class="form-control" value="${lon}">
          </div>
          <div class="col-12">
            <label class="form-label fw-bold">Ghi chú</label>
            <textarea name="notes" class="form-control" rows="4"
                      placeholder="Thông tin thêm cho điều phối/nhà hiến">${fn:escapeXml(notes)}</textarea>
          </div>
        </div>
      </div>
    </div>

    <div class="d-flex gap-2 mt-3">
      <button class="btn btn-danger px-4" type="submit">Tạo yêu cầu</button>
      <button class="btn btn-outline-secondary" type="reset">Làm lại</button>
    </div>
  </form>
</div>

<!-- Leaflet -->
<link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css"/>
<script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>
<script>
  // Chips chọn nhóm máu
  const chipsWrap = document.getElementById('bloodChips');
  const bloodInput = document.getElementById('blood_type');
  chipsWrap.addEventListener('click', e=>{
    const chip = e.target.closest('.chip'); if(!chip) return;
    chipsWrap.querySelectorAll('.chip').forEach(c=>c.classList.remove('active'));
    chip.classList.add('active');
    bloodInput.value = chip.dataset.val;
  });

  // Stepper
  function step(n){
    const el = document.getElementById('units');
    const v = Math.max(1, (parseInt(el.value||'1',10) + n));
    el.value = v;
  }

  // Bản đồ
  let latEl = document.getElementById('lat'), lonEl = document.getElementById('lon');
  const map = L.map('map').setView([21.0278,105.8342], 12); // Hà Nội mặc định
  L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {attribution:'© OpenStreetMap'}).addTo(map);
  let marker = null;

  function setMarker(lat, lon){
    if (!lat || !lon) return;
    if (marker) map.removeLayer(marker);
    marker = L.marker([lat,lon]).addTo(map);
    map.setView([lat,lon], 15);
  }
  // prefill
  if (latEl.value && lonEl.value) setMarker(parseFloat(latEl.value), parseFloat(lonEl.value));

  map.on('click', (e)=>{
    latEl.value = e.latlng.lat.toFixed(6);
    lonEl.value = e.latlng.lng.toFixed(6);
    setMarker(e.latlng.lat, e.latlng.lng);
  });

  // Validate trước submit
  function beforeSubmit(){
    const needD = document.getElementById('need_date').value;
    const needT = document.getElementById('need_time').value || '12:00';
    if (!needD){ alert('Vui lòng chọn ngày cần'); return false; }
    const dt = new Date(needD+'T'+(needT.length===5? needT+':00' : needT));
    if (dt < new Date()){ alert('Thời hạn cần phải sau hiện tại'); return false; }
    const loc = document.getElementById('location').value.trim();
    if (!loc){ alert('Vui lòng nhập vị trí/khoa/phòng'); return false; }
    const u = parseInt(document.getElementById('units').value||'0',10);
    if (isNaN(u) || u<=0){ alert('Số đơn vị phải > 0'); return false; }
    return true;
  }
</script>

<%@ include file="/WEB-INF/includes/footer.jspf" %>
