<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c"  uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="/WEB-INF/views/partials/header.jsp" %>

<style>
  :root{
    --bg:#0b1220; --glass:rgba(255,255,255,.08); --border:rgba(255,255,255,.18);
    --txt:#e5e7eb; --muted:#94a3b8; --pri:#6d5efc; --acc:#22d3ee;
    --ok:#22c55e; --warn:#f59e0b; --danger:#ef4444;
  }
  .wrap{max-width:1200px;margin:24px auto;padding:0 16px}
  .page-head{display:flex;flex-wrap:wrap;gap:12px;align-items:center;justify-content:space-between;margin-bottom:12px}
  .page-head h3{margin:0;font-weight:800}
  .btn-gradient{
    border:0;border-radius:14px;padding:.55rem .9rem;font-weight:800;color:#fff;
    background:linear-gradient(135deg,var(--pri),var(--acc));
    box-shadow:0 10px 24px rgba(109,94,252,.35);
  }
  .glass{
    background:var(--glass);border:1px solid var(--border);
    backdrop-filter:blur(10px);-webkit-backdrop-filter:blur(10px);
    border-radius:16px;box-shadow:0 12px 30px rgba(0,0,0,.32), inset 0 1px 0 rgba(255,255,255,.06);
  }
  .toolbar{display:flex;gap:10px;align-items:center;padding:12px;margin-bottom:12px}
  .toolbar .form-control,.toolbar .form-select{
    background:rgba(255,255,255,.06);border:1px solid rgba(255,255,255,.14);color:var(--txt);border-radius:12px
  }
  .table-shell{overflow:hidden}
  .table-modern{margin:0;vertical-align:middle}
  .table-modern thead th{
    position:sticky;top:0;background:rgba(15,23,42,.75);color:#cbd5e1;
    font-weight:700;text-transform:uppercase;font-size:.75rem;letter-spacing:.06em;border-bottom:1px solid rgba(255,255,255,.12);
  }
  .table-modern tbody tr{transition:background .15s ease}
  .table-modern tbody tr:hover{background:rgba(255,255,255,.05)}
  .pill{display:inline-flex;align-items:center;gap:.35rem;padding:.25rem .6rem;border-radius:999px;font-weight:700;font-size:.85rem}
  .st-open{background:rgba(34,197,94,.12);color:#bbf7d0;border:1px solid rgba(34,197,94,.35)}
  .st-pending{background:rgba(245,158,11,.12);color:#fde68a;border:1px solid rgba(245,158,11,.35)}
  .st-fulfilled,.st-closed{background:rgba(239,68,68,.12);color:#fecaca;border:1px solid rgba(239,68,68,.35)}
</style>

<div class="wrap">
  <div class="page-head">
    <h3>Yêu cầu của tôi</h3>
    <a href="${pageContext.request.contextPath}/recipient/requests/create" class="btn-gradient">
      <i class="bi bi-plus-circle me-1"></i> Tạo yêu cầu mới
    </a>
  </div>

  <div class="glass toolbar">
    <div class="input-group" style="max-width:320px;">
      <span class="input-group-text bg-transparent border-0">
        <svg width="18" height="18" viewBox="0 0 24 24" fill="none"><circle cx="11" cy="11" r="7" stroke="currentColor" stroke-width="1.5"/><path d="m20 20-3.5-3.5" stroke="currentColor" stroke-width="1.5" stroke-linecap="round"/></svg>
      </span>
      <input id="q" class="form-control" placeholder="Tìm theo nhóm máu, vị trí, trạng thái…">
    </div>
    <select id="st" class="form-select" style="max-width:200px">
      <option value="">Trạng thái: Tất cả</option>
      <option value="OPEN">OPEN</option>
      <option value="PENDING">PENDING</option>
      <option value="FULFILLED">FULFILLED</option>
      <option value="CLOSED">CLOSED</option>
    </select>
  </div>

  <div class="glass table-shell">
    <div class="table-responsive">
      <table class="table table-modern align-middle">
        <thead>
          <tr>
            <th style="width:80px">ID</th>
            <th>Nhóm máu</th>
            <th style="width:110px">Đơn vị</th>
            <th>Vị trí</th>
            <th style="width:140px">Trạng thái</th>
            <th style="width:160px"></th>
          </tr>
        </thead>
        <tbody id="rows">
          <c:forEach var="r" items="${requests}">
            <tr data-id="${r.id}"
                data-blood="${fn:escapeXml(r.bloodTypeNeeded)}"
                data-units="${r.unitsNeeded}"
                data-status="${fn:escapeXml(r.status)}"
                data-loc="${fn:escapeXml(r.locationText)}">
              <td class="text-muted fw-semibold">#${r.id}</td>
              <td class="fw-bold">${fn:escapeXml(r.bloodTypeNeeded)}</td>
              <td class="fw-bold">${r.unitsNeeded}</td>
              <td>
                <div class="d-flex flex-column">
                  <span>${fn:escapeXml(r.locationText)}</span>
                  <c:if test="${not empty r.lat and not empty r.lon}">
                    <a class="small text-decoration-underline" target="_blank"
                       href="https://maps.google.com/?q=${r.lat},${r.lon}">
                      Mở bản đồ
                    </a>
                  </c:if>
                </div>
              </td>
              <td>
                <c:set var="stVar" value="${fn:toLowerCase(r.status)}"/>
                <span class="pill
                  <c:if test='${stVar eq "open"}'>st-open</c:if>
                  <c:if test='${stVar eq "pending"}'>st-pending</c:if>
                  <c:if test='${stVar eq "fulfilled" or stVar eq "closed"}'>st-fulfilled</c:if>">
                  ${fn:escapeXml(r.status)}
                </span>
              </td>
              <td class="text-end">
                <a class="btn btn-sm btn-outline-light" href="${pageContext.request.contextPath}/requests?rid=${r.id}">
                  Xem cộng đồng hỗ trợ
                </a>
              </td>
            </tr>
          </c:forEach>

          <c:if test="${empty requests}">
            <tr>
              <td colspan="6" class="text-center text-muted py-4">
                Chưa có yêu cầu nào. Hãy bấm “Tạo yêu cầu mới”.
              </td>
            </tr>
          </c:if>
        </tbody>
      </table>
    </div>
  </div>
</div>

<script>
  const q = document.getElementById('q');
  const st = document.getElementById('st');
  const rows = document.querySelectorAll('#rows tr[data-id]');

  function apply(){
    const text = (q.value||'').toLowerCase().trim();
    const status = (st.value||'').toUpperCase();
    rows.forEach(tr=>{
      const bag = (tr.dataset.id+' '+tr.dataset.blood+' '+tr.dataset.units+' '+tr.dataset.status+' '+tr.dataset.loc).toLowerCase();
      const okText = !text || bag.includes(text);
      const okStatus = !status || tr.dataset.status.toUpperCase()===status;
      tr.style.display = okText && okStatus ? '' : 'none';
    });
  }
  q.addEventListener('input', ()=>{ clearTimeout(q._t); q._t=setTimeout(apply,150); });
  st.addEventListener('change', apply);
  apply();
</script>

<%@ include file="/WEB-INF/views/partials/footer.jsp" %>
