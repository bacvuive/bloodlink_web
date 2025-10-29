<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<%@ include file="/WEB-INF/views/partials/header.jsp" %>

<style>
  :root{
    --glass: rgba(255,255,255,.08);
    --glass-border: rgba(255,255,255,.18);
    --txt:#e5e7eb; --muted:#94a3b8;
    --pri:#6d5efc; --acc:#22d3ee;
  }

  .page-head{display:flex;align-items:center;justify-content:space-between;gap:12px;margin:18px 0 12px}
  .page-head h3{margin:0;font-weight:800;letter-spacing:.2px}

  .toolbar{
    background: var(--glass); border:1px solid var(--glass-border);
    backdrop-filter: blur(10px); -webkit-backdrop-filter: blur(10px);
    border-radius:16px; padding:12px; display:flex; gap:10px; flex-wrap:wrap; align-items:center;
    box-shadow: 0 10px 24px rgba(0,0,0,.18), inset 0 1px 0 rgba(255,255,255,.06);
  }
  .toolbar .form-control, .toolbar .form-select{
    background: rgba(255,255,255,.06); border:1px solid rgba(255,255,255,.14);
    color:var(--txt); border-radius:12px;
  }
  .toolbar .form-control:focus, .toolbar .form-select:focus{
    border-color:#7c3aed80; box-shadow:0 0 0 4px rgba(79,70,229,.20);
  }

  .chips{display:flex;gap:8px;flex-wrap:wrap}
  .chip{
    border:1px dashed rgba(255,255,255,.25); color:#cbd5e1; padding:6px 10px; border-radius:999px;
    font-size:12px; cursor:pointer; transition: background .2s ease, transform .1s ease;
  }
  .chip:hover{background:rgba(255,255,255,.08);transform:translateY(-1px)}
  .chip.active{background:rgba(99,102,241,.22);border-color:#8b5cf6aa;color:#e5e7eb}

  .table-shell{
    margin-top:12px; background: var(--glass); border:1px solid var(--glass-border);
    border-radius:16px; overflow:hidden; backdrop-filter: blur(10px); -webkit-backdrop-filter: blur(10px);
    box-shadow: 0 12px 30px rgba(0,0,0,.2), inset 0 1px 0 rgba(255,255,255,.06);
  }
  .table-modern{margin:0;vertical-align:middle}
  .table-modern thead th{
    position:sticky; top:0; background: rgba(15,23,42,.75); color:#cbd5e1; backdrop-filter: blur(6px);
    font-weight:700; text-transform:uppercase; font-size:.75rem; letter-spacing:.06em; border-bottom:1px solid rgba(255,255,255,.12);
  }
  [data-bs-theme="light"] .table-modern thead th{background:rgba(255,255,255,.75);color:#334155}
  .table-modern tbody tr{transition: background .15s ease}
  .table-modern tbody tr:hover{background: rgba(255,255,255,.05)}
  .table-modern td, .table-modern th{padding:.75rem .85rem}

  .blood-badge{
    display:inline-grid; place-items:center; min-width:46px; padding:.25rem .55rem;
    border-radius:999px; font-weight:800; color:#fff;
    background: linear-gradient(135deg, #ef4444, #f59e0b);
    box-shadow: 0 6px 16px rgba(239,68,68,.28);
  }
  .status-pill{
    display:inline-flex;align-items:center;gap:.4rem;padding:.25rem .6rem;border-radius:999px;font-weight:700;font-size:.85rem;
    border:1px solid rgba(255,255,255,.18); background: rgba(255,255,255,.06); color:#e5e7eb;
  }
  .status-open{ border-color: rgba(34,197,94,.35); background: rgba(34,197,94,.12); color:#bbf7d0 }
  .status-pending{ border-color: rgba(245,158,11,.35); background: rgba(245,158,11,.12); color:#fde68a }
  .status-fulfilled, .status-closed{ border-color: rgba(239,68,68,.35); background: rgba(239,68,68,.12); color:#fecaca }

  .btn-pledge{
    border:none;border-radius:12px;padding:.45rem .8rem;font-weight:800;color:#fff;
    background: linear-gradient(135deg, var(--pri), var(--acc));
    box-shadow: 0 8px 18px rgba(109,94,252,.35);
    transition: transform .1s ease, filter .15s ease;
  }
  .btn-pledge:hover{ transform: translateY(-1px); filter: brightness(1.05) }
  .btn-pledge:disabled{ opacity:.7 }

  .empty-state{
    text-align:center; padding:44px 16px; color:#94a3b8;
  }
</style>

<div class="container py-3">

  <div class="page-head">
    <h3>Ca khẩn đang mở</h3>

    <c:url var="createUrl" value="/hospital/requests/create"/>
    <a class="btn btn-outline-primary" href="${createUrl}">
      <i class="bi bi-plus-lg me-1"></i> Tạo ca (Bệnh viện)
    </a>
  </div>

  <c:if test="${not empty error}">
    <div class="alert alert-danger">${error}</div>
  </c:if>
  <c:if test="${not empty sessionScope.flash_success}">
    <div class="alert alert-success">${sessionScope.flash_success}</div>
    <c:remove var="flash_success" scope="session"/>
  </c:if>

  <!-- Toolbar -->
  <div class="toolbar">
    <div class="input-group" style="max-width:340px;">
      <span class="input-group-text bg-transparent border-0" aria-hidden="true">
        <svg width="18" height="18" viewBox="0 0 24 24" fill="none">
          <circle cx="11" cy="11" r="7" stroke="currentColor" stroke-width="1.5"/>
          <path d="m20 20-3.5-3.5" stroke="currentColor" stroke-width="1.5" stroke-linecap="round"/>
        </svg>
      </span>
      <input id="q" class="form-control" placeholder="Tìm theo ID, vị trí, trạng thái...">
    </div>

    <div class="chips" id="bloodChips">
      <span class="chip" data-blood="">Tất cả</span>
      <span class="chip" data-blood="A+">A+</span><span class="chip" data-blood="A-">A-</span>
      <span class="chip" data-blood="B+">B+</span><span class="chip" data-blood="B-">B-</span>
      <span class="chip" data-blood="AB+">AB+</span><span class="chip" data-blood="AB-">AB-</span>
      <span class="chip" data-blood="O+">O+</span><span class="chip" data-blood="O-">O-</span>
    </div>

    <div class="ms-auto d-flex gap-2">
      <select id="statusFilter" class="form-select">
        <option value="">Tất cả trạng thái</option>
        <option value="OPEN">OPEN</option>
        <option value="PENDING">PENDING</option>
        <option value="FULFILLED">FULFILLED</option>
        <option value="CLOSED">CLOSED</option>
      </select>
      <select id="sortBy" class="form-select">
        <option value="id_desc">Sắp xếp: ID ↓</option>
        <option value="id_asc">Sắp xếp: ID ↑</option>
        <option value="units_desc">Đơn vị ↓</option>
        <option value="units_asc">Đơn vị ↑</option>
      </select>
    </div>
  </div>

  <!-- Bảng -->
  <div class="table-shell mt-3">
    <div class="table-responsive">
      <table class="table table-modern table-hover align-middle">
        <thead>
          <tr>
            <th style="width:80px;">ID</th>
            <th>Nhóm máu</th>
            <th style="width:120px;">Đơn vị</th>
            <th>Vị trí</th>
            <th style="width:160px;">Trạng thái</th>
            <th style="width:120px;"></th>
          </tr>
        </thead>
        <tbody id="reqBody">
          <c:choose>
            <c:when test="${empty requests}">
              <tr>
                <td colspan="6">
                  <div class="empty-state">
                    <div class="mb-2"><i class="bi bi-inboxes"></i></div>
                    Hiện chưa có ca khẩn nào.
                  </div>
                </td>
              </tr>
            </c:when>
            <c:otherwise>
              <c:forEach var="r" items="${requests}">
                <tr data-id="${r.id}"
                    data-blood="${fn:escapeXml(r.bloodTypeNeeded)}"
                    data-units="${r.unitsNeeded}"
                    data-status="${fn:escapeXml(r.status)}"
                    data-lat="${r.lat}" data-lon="${r.lon}">
                  <td class="text-muted fw-semibold">#${r.id}</td>

                  <td>
                    <span class="blood-badge"><c:out value="${r.bloodTypeNeeded}"/></span>
                  </td>

                  <td><span class="fw-bold"><c:out value="${r.unitsNeeded}"/></span></td>

                  <td>
                    <div class="d-flex flex-column">
                      <span><c:out value="${r.locationText}"/></span>
                      <c:if test="${not empty r.lat and not empty r.lon}">
                        <c:url var="gmaps" value="https://maps.google.com/">
                          <c:param name="q" value="${r.lat},${r.lon}"/>
                        </c:url>
                        <a class="small text-decoration-underline" target="_blank" rel="noopener" href="${gmaps}">
                          Mở bản đồ →
                        </a>
                      </c:if>
                    </div>
                  </td>

                  <td>
                    <c:set var="stLower" value="${fn:toLowerCase(r.status)}"/>
                    <span class="status-pill
                      <c:if test='${stLower eq "open"}'> status-open</c:if>
                      <c:if test='${stLower eq "pending"}'> status-pending</c:if>
                      <c:if test='${stLower eq "fulfilled" or stLower eq "closed"}'> status-fulfilled</c:if>
                    ">
                      <svg width="14" height="14" viewBox="0 0 24 24" fill="none" aria-hidden="true" style="margin-right:.25rem">
                        <circle cx="12" cy="12" r="6" stroke="currentColor" stroke-width="1.6"/>
                      </svg>
                      <c:out value="${r.status}"/>
                    </span>
                  </td>

                  <td>
                    <c:if test="${sessionScope.role eq 'DONOR'}">
                      <form method="post" class="d-inline" action="<c:url value='/requests'/>">
                        <input type="hidden" name="request_id" value="${r.id}"/>
                        <button class="btn-pledge btn-sm" type="submit"
                                onclick="return confirmPledge(event, ${r.id})">
                          Pledge
                        </button>
                      </form>
                    </c:if>
                  </td>
                </tr>
              </c:forEach>
            </c:otherwise>
          </c:choose>
        </tbody>
      </table>
    </div>
  </div>
</div>

<script>
  // ====== Lọc / sắp xếp phía client ======
  const q = document.getElementById('q');
  const chipsWrap = document.getElementById('bloodChips');
  const statusSel = document.getElementById('statusFilter');
  const sortSel = document.getElementById('sortBy');
  const tbody = document.getElementById('reqBody');

  let filter = { text:'', blood:'', status:'' };

  q.addEventListener('input', ()=>{ filter.text = q.value.trim().toLowerCase(); applyFilterSort(); });

  chipsWrap.addEventListener('click', (e)=>{
    const chip = e.target.closest('.chip'); if(!chip) return;
    chipsWrap.querySelectorAll('.chip').forEach(c=>c.classList.remove('active'));
    chip.classList.add('active');
    filter.blood = chip.dataset.blood || '';
    applyFilterSort();
  });
  // chọn mặc định "Tất cả"
  (function(){ const def = chipsWrap.querySelector('.chip[data-blood=""]'); if(def) def.classList.add('active'); })();

  statusSel.addEventListener('change', ()=>{ filter.status = statusSel.value; applyFilterSort(); });
  sortSel.addEventListener('change', applyFilterSort);

  function applyFilterSort(){
    const rows = Array.from(tbody.querySelectorAll('tr[data-id]'));
    rows.forEach(tr=>{
      const id = (tr.dataset.id||'') + '';
      const blood = (tr.dataset.blood||'').toUpperCase();
      const units = (tr.dataset.units||'') + '';
      const status = (tr.dataset.status||'');
      const locCell = tr.querySelector('td:nth-child(4) span');
      const loc = (locCell ? locCell.textContent : '');

      const textMatch = (id+' '+blood+' '+units+' '+status+' '+loc).toLowerCase().includes(filter.text);
      const bloodMatch = !filter.blood || blood === filter.blood.toUpperCase();
      const statusMatch = !filter.status || status.toUpperCase() === filter.status.toUpperCase();

      tr.style.display = (textMatch && bloodMatch && statusMatch) ? '' : 'none';
    });

    // Sort các hàng đang hiển thị
    const visible = rows.filter(r=>r.style.display!=='none');
    const [key, dir] = (sortSel.value||'id_desc').split('_'); // id|units + asc|desc
    visible.sort((a,b)=>{
      const av = key==='id' ? +a.dataset.id : +a.dataset.units;
      const bv = key==='id' ? +b.dataset.id : +b.dataset.units;
      return dir==='asc' ? (av-bv) : (bv-av);
    });
    visible.forEach(r=>tbody.appendChild(r));
  }
  applyFilterSort();

  // ====== Xác nhận pledge + trạng thái nút ======
  function confirmPledge(ev, id){
    if(!confirm('Xác nhận pledge cho ca #' + id + ' ?')){ ev.preventDefault(); return false; }
    const btn = ev.currentTarget;
    btn.disabled = true; btn.textContent = 'Đang gửi...';
    return true;
  }
</script>

<%@ include file="/WEB-INF/views/partials/footer.jsp" %>
