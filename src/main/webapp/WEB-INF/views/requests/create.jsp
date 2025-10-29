<%@ include file="/WEB-INF/views/partials/header.jsp" %>

<style>
  :root{
    --pri:#ef4444; /* ?? c?nh báo */
    --acc:#22d3ee; /* cyan nh?n */
    --glass: rgba(255,255,255,.08);
    --glass-border: rgba(255,255,255,.18);
    --txt:#e5e7eb; --muted:#94a3b8;
  }
  .wrap-emergency{
    min-height: calc(100vh - 120px);
    padding: 32px 0;
    background:
      radial-gradient(900px 600px at 10% -10%, #ef444455 0%, transparent 60%),
      radial-gradient(900px 600px at 90% -20%, #22d3ee55 0%, transparent 60%);
  }
  .card-glass{
    background: var(--glass);
    border:1px solid var(--glass-border);
    backdrop-filter: blur(12px);
    -webkit-backdrop-filter: blur(12px);
    border-radius: 20px;
    padding: 24px;
    box-shadow: 0 12px 30px rgba(0,0,0,.35), inset 0 1px 0 rgba(255,255,255,.06);
    transition: transform .25s ease, box-shadow .25s ease, border-color .25s ease;
  }
  .card-glass:hover{ transform: translateY(-2px); box-shadow: 0 16px 36px rgba(0,0,0,.45); }

  .title-row{ display:flex; align-items:center; gap:12px; margin-bottom:6px; color:var(--txt); }
  .title-badge{
    display:inline-grid; place-items:center; width:40px; height:40px; border-radius:12px;
    background: linear-gradient(135deg,#ef4444,#f59e0b);
    color:#fff; font-weight:800; box-shadow: 0 6px 18px rgba(239,68,68,.35);
  }
  .subtitle{ color:var(--muted); margin-bottom:20px; }

  .label{ color:var(--txt); font-weight:700; }
  .hint{ color:#9ca3af; font-size:12px; margin-top:6px; }

  .input-modern{
    background: rgba(255,255,255,.06);
    border:1px solid rgba(255,255,255,.14);
    color:var(--txt);
    border-radius:12px;
    padding:12px 14px;
    width:100%;
    transition: border-color .2s, box-shadow .2s, background .2s;
  }
  .input-modern:focus{
    border-color:#ef4444aa; box-shadow:0 0 0 4px #ef444420; background: rgba(255,255,255,.10);
    outline: none;
  }

  .chips{ display:flex; flex-wrap:wrap; gap:8px; margin-top:8px; }
  .chip{ border:1px dashed rgba(255,255,255,.25); color:#cbd5e1; padding:6px 10px; border-radius:999px; font-size:12px; cursor:pointer; }
  .chip:hover{ background: rgba(255,255,255,.08); }

  .qty{
    display:flex; align-items:center; gap:8px;
  }
  .qty .btn{
    border-radius:12px; font-weight:800;
  }

  .btn-cta{
    border:none; border-radius:12px; padding:12px 16px; font-weight:800; letter-spacing:.2px;
    background: linear-gradient(135deg,#ef4444,#f59e0b);
    color:#fff; box-shadow:0 10px 22px rgba(239,68,68,.35);
    transition: transform .15s ease, filter .2s ease;
  }
  .btn-cta:hover{ transform: translateY(-1px); filter: brightness(1.03); }

  .urgency{
    display:flex; align-items:center; gap:10px; color:var(--muted);
  }
  .urgency .bar{
    height:10px; flex:1; border-radius:999px; background: rgba(255,255,255,.12); overflow:hidden;
  }
  .urgency .bar > span{ display:block; height:100%; width:0; background: linear-gradient(90deg,#22c55e,#f59e0b,#ef4444); transition: width .35s ease; }

  .countdown{ font-weight:800; color:#fde68a; } /* vàng */
  .invalid-msg{ display:block; color:#fecaca; font-weight:600; visibility:hidden; margin-top:6px; font-size:12px; }
</style>

<div class="container wrap-emergency">
  <div class="card-glass col-12 col-lg-10 mx-auto">
    <div class="title-row">
      <div class="title-badge" aria-hidden="true">ER</div>
      <h3 class="m-0">T?o ca kh?n (B?nh vi?n)</h3>
    </div>
    <div class="subtitle">?i?n thông tin chính xác ?? h? th?ng k?t n?i donor phù h?p nhanh nh?t.</div>

    <form method="post" class="needs-validation" novalidate onsubmit="return handleSubmit(this)">
      <!-- Nhóm máu + S? ??n v? -->
      <div class="row g-3">
        <div class="col-md-6">
          <label class="label" for="bloodTypeNeeded">Nhóm máu c?n</label>
          <input id="bloodTypeNeeded" name="bloodTypeNeeded" class="input-modern"
                 placeholder="A+, O-, AB..." required
                 pattern="^(A|B|AB|O)[+-]$" aria-describedby="bloodHelp">
          <div class="chips" aria-hidden="true">
            <span class="chip" onclick="fill('bloodTypeNeeded','A+')">A+</span>
            <span class="chip" onclick="fill('bloodTypeNeeded','A-')">A-</span>
            <span class="chip" onclick="fill('bloodTypeNeeded','B+')">B+</span>
            <span class="chip" onclick="fill('bloodTypeNeeded','B-')">B-</span>
            <span class="chip" onclick="fill('bloodTypeNeeded','AB+')">AB+</span>
            <span class="chip" onclick="fill('bloodTypeNeeded','AB-')">AB-</span>
            <span class="chip" onclick="fill('bloodTypeNeeded','O+')">O+</span>
            <span class="chip" onclick="fill('bloodTypeNeeded','O-')">O-</span>
          </div>
          <div class="hint" id="bloodHelp">??nh d?ng: A+, A-, B+, B-, AB+, AB-, O+, O-</div>
          <small class="invalid-msg">Vui lòng ch?n nhóm máu h?p l?.</small>
        </div>

        <div class="col-md-6">
          <label class="label" for="unitsNeeded">S? ??n v?</label>
          <div class="qty">
            <button class="btn btn-outline-light" type="button" onclick="stepUnits(-1)">?</button>
            <input id="unitsNeeded" type="number" name="unitsNeeded" class="input-modern"
                   min="1" step="1" value="1" required style="max-width:140px; text-align:center;">
            <button class="btn btn-outline-light" type="button" onclick="stepUnits(1)">+</button>
          </div>
          <div class="hint">1 ??n v? ? 350?450 ml (tu? quy chu?n).</div>
          <small class="invalid-msg">Ít nh?t 1 ??n v?.</small>
        </div>
      </div>

      <!-- V? trí mô t? + Lat/Lon -->
      <div class="row g-3 mt-1">
        <div class="col-md-12">
          <label class="label" for="locationText">V? trí mô t?</label>
          <input id="locationText" name="locationText" class="input-modern" placeholder="Ví d?: BV Ch? R?y - Khoa H?i s?c c?p c?u, T?ng 3">
          <div class="hint">G?i ý: tên b?nh vi?n/khoa/phòng, thông tin liên h? nhanh.</div>
        </div>

        <div class="col-md-3">
          <label class="label" for="lat">Lat</label>
          <input id="lat" name="lat" class="input-modern" inputmode="decimal"
                 placeholder="10.762622"
                 pattern="^-?([0-8]?\\d(\\.\\d+)?|90(\\.0+)?)$">
          <small class="invalid-msg">Lat n?m trong [-90, 90].</small>
        </div>
        <div class="col-md-3">
          <label class="label" for="lon">Lon</label>
          <input id="lon" name="lon" class="input-modern" inputmode="decimal"
                 placeholder="106.660172"
                 pattern="^-?((1[0-7]\\d)|(\\d{1,2}))(\\.\\d+)?|180(\\.0+)?$">
          <small class="invalid-msg">Lon n?m trong [-180, 180].</small>
        </div>
        <div class="col-md-6 d-flex align-items-end gap-2">
          <button type="button" class="btn btn-outline-info" onclick="useMyLocation()">Dùng v? trí hi?n t?i</button>
          <a class="btn btn-outline-secondary" target="_blank" rel="noopener"
             id="mapLink" href="https://maps.google.com">M? Google Maps</a>
        </div>
      </div>

      <!-- C?n tr??c + Kh?n c?p -->
      <div class="row g-3 mt-1">
        <div class="col-md-6">
          <label class="label" for="needBy">C?n tr??c</label>
          <input id="needBy" name="needBy" class="input-modern"
                 type="datetime-local" required>
          <div class="hint">
            Th?i gian còn l?i: <span class="countdown" id="countdown">?</span>
          </div>
          <small class="invalid-msg">Vui lòng ch?n th?i ?i?m h?p l? (>= hi?n t?i).</small>
        </div>

        <div class="col-md-6">
          <label class="label">M?c ?? kh?n</label>
          <div class="urgency">
            <input id="urgencyRange" type="range" min="1" max="100" value="50" class="form-range" oninput="updateUrgency()">
            <div class="bar"><span id="urgencyBar"></span></div>
            <span id="urgencyText">Trung bình</span>
          </div>
          <div class="hint">Kéo ?? mô t? kh?n c?p: h? th?ng có th? ?u tiên ??y thông báo.</div>
        </div>
      </div>

      <div class="d-flex justify-content-end gap-2 mt-4">
        <a class="btn btn-outline-light" href="${pageContext.request.contextPath}/requests">Quay l?i</a>
        <button class="btn-cta" type="submit" id="submitBtn">
          <span class="d-inline-flex align-items-center gap-2">
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" aria-hidden="true">
              <path d="M3 12h12m0 0-4-4m4 4-4 4" stroke="currentColor" stroke-width="1.6" stroke-linecap="round"/>
              <path d="M9 5h9a1 1 0 0 1 1 1v12a1 1 0 0 1-1 1H9" stroke="currentColor" stroke-width="1.6"/>
            </svg>
            T?o yêu c?u
          </span>
        </button>
      </div>

      <%-- CSRF (n?u dùng Spring Security) --%>
      <%-- <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"> --%>
    </form>
  </div>
</div>

<script>
  // === Helpers ===
  const $ = (s)=>document.querySelector(s);

  function fill(id,val){ const el = $('#'+id); el.value = val; el.dispatchEvent(new Event('input')); }

  function stepUnits(step){
    const el = $('#unitsNeeded');
    const v = Math.max(1, (parseInt(el.value||'1',10) + step));
    el.value = v;
  }

  // Geolocation & link map
  function useMyLocation(){
    const latEl = $('#lat'), lonEl = $('#lon'), mapA = $('#mapLink');
    if(!navigator.geolocation){ alert('Trình duy?t không h? tr? Geolocation.'); return; }
    navigator.geolocation.getCurrentPosition((pos)=>{
      const {latitude, longitude} = pos.coords;
      latEl.value = latitude.toFixed(6);
      lonEl.value = longitude.toFixed(6);
      updateMapLink();
    }, (err)=>{ alert('Không th? l?y v? trí: ' + (err.message||'')); }, {enableHighAccuracy:true, timeout:8000, maximumAge:60000});
  }
  function updateMapLink(){
    const lat = $('#lat').value.trim(), lon = $('#lon').value.trim();
    const a = $('#mapLink');
    if(lat && lon){ a.href = `https://maps.google.com/?q=${lat},${lon}`; }
    else { a.href = 'https://maps.google.com'; }
  }
  document.addEventListener('input', (e)=>{
    if(e.target.id==='lat' || e.target.id==='lon'){ updateMapLink(); }
    toggleInvalid(e.target);
  });

  // needBy: ??t min = now (theo trình duy?t)
  (function setMinNow(){
    const nb = $('#needBy');
    const now = new Date();
    now.setMinutes(now.getMinutes() - now.getTimezoneOffset()); // v? local
    nb.min = now.toISOString().slice(0,16);
  })();

  // Countdown t?i needBy + màu kh?n trên card
  let timer = null;
  function startCountdown(){
    clearInterval(timer);
    const el = $('#needBy'), out = $('#countdown'), card = document.querySelector('.card-glass');
    function tick(){
      const val = el.value;
      if(!val){ out.textContent = '?'; return; }
      const target = new Date(val);
      const now = new Date();
      const diff = target - now;
      if(isNaN(target.getTime())){ out.textContent = '?'; return; }
      if(diff <= 0){ out.textContent = 'H?T H?N'; card.style.borderColor = '#ef4444aa'; return; }
      const h = Math.floor(diff/3.6e6);
      const m = Math.floor((diff%3.6e6)/6e4);
      const s = Math.floor((diff%6e4)/1e3);
      out.textContent = `${String(h).padStart(2,'0')}:${String(m).padStart(2,'0')}:${String(s).padStart(2,'0')}`;
      // ??i s?c vi?n theo ?? kh?n (g?n h?n -> ??)
      const pct = Math.min(1, 1 - diff/(72*3.6e6)); // d??i 72h t?ng d?n
      card.style.borderColor = `rgba(239,68,68,${0.18 + pct*0.3})`;
    }
    tick();
    timer = setInterval(tick, 1000);
  }
  $('#needBy').addEventListener('input', startCountdown);
  startCountdown();

  // Urgency slider hi?n th?
  function updateUrgency(){
    const range = $('#urgencyRange'), bar = $('#urgencyBar'), text = $('#urgencyText');
    const v = parseInt(range.value,10);
    bar.style.width = v + '%';
    text.textContent = v < 34 ? 'Th?p' : (v < 67 ? 'Trung bình' : 'R?t kh?n');
  }
  updateUrgency();

  // Hi?n th? l?i theo validity
  function toggleInvalid(input){
    const wrap = input.closest('.col-md-6, .col-md-3, .col-md-12, .qty, .row, div');
    if(!wrap) return;
    const msg = wrap.querySelector('.invalid-msg');
    if(!msg) return;
    const optionalEmpty = (input.id==='lat' || input.id==='lon') && input.value.trim()==='';
    const valid = optionalEmpty ? true : input.checkValidity();
    msg.style.visibility = valid ? 'hidden' : 'visible';
  }

  // Submit: ki?m tra b? sung lat/lon ph?m vi
  function handleSubmit(form){
    const lat = $('#lat').value.trim(), lon = $('#lon').value.trim();
    const latOk = lat==='' || (!isNaN(+lat) && +lat>=-90 && +lat<=90);
    const lonOk = lon==='' || (!isNaN(+lon) && +lon>=-180 && +lon<=180);
    const needByVal = $('#needBy').value;
    const needOk = needByVal && (new Date(needByVal) - new Date() > 0);

    if(!form.checkValidity() || !latOk || !lonOk || !needOk){
      event.preventDefault(); event.stopPropagation();
      form.querySelectorAll('input').forEach(toggleInvalid);
      if(!needOk){ form.querySelector('#needBy').closest('div').querySelector('.invalid-msg').style.visibility='visible'; }
      return false;
    }
    const btn = $('#submitBtn'); btn.disabled = true; btn.textContent = '?ang t?o...';
    return true;
  }
</script>

<%@ include file="/WEB-INF/views/partials/footer.jsp" %>
