<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c"  uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<%@ include file="/WEB-INF/includes/header.jspf" %>

<style>
  :root{ --border:#eef2f7; --muted:#64748b; --pri:#6d5efc; --acc:#22d3ee; --red:#ef4444; }
  .page-head{ display:flex; align-items:center; justify-content:space-between; gap:12px; margin:18px 0; }
  .page-head h3{ margin:0; font-weight:800; letter-spacing:.2px; }
  .toolbar{ background:#fff; border:1px solid var(--border); border-radius:16px; padding:12px; display:flex; gap:10px; flex-wrap:wrap; align-items:center; box-shadow:0 6px 22px rgba(2,8,23,.06); }
  .toolbar .form-control,.toolbar .form-select{ border-radius:12px; }
  .blood-badge{ display:inline-grid; place-items:center; min-width:46px; padding:.25rem .55rem; border-radius:999px; font-weight:800; color:#fff; background:linear-gradient(135deg,#ef4444,#f59e0b); }
  .status-pill{ display:inline-flex; align-items:center; gap:.4rem; padding:.25rem .6rem; border-radius:999px; font-weight:700; font-size:.85rem; border:1px solid #e5e7eb; }
  .status-open{ background:#e7f8ef; color:#0a6b3e; border-color:#b6eccf; }
  .status-pending{ background:#fff6e6; color:#915f00; border-color:#ffe1ae; }
  .status-fulfilled{ background:#fce7e7; color:#a11616; border-color:#ffc6c6; }
  .status-closed{ background:#e9edf7; color:#1e3a8a; border-color:#c8d4f3; }
  .table-shell{ background:#fff; border:1px solid var(--border); border-radius:16px; overflow:hidden; box-shadow:0 10px 28px rgba(2,8,23,.06); }
  .table thead th{ background:#fafbfc; }
</style>

<div class="container my-4">
  <div class="page-head">
    <h3>Yêu cầu máu (Bệnh viện)</h3>
    <div class="d-flex gap-2">
      <a class="btn btn-danger" href="${pageContext.request.contextPath}/hospital/requests-create">
        <i class="bi bi-plus-lg me-1"></i> Tạo yêu cầu
      </a>
      <a class="btn btn-outline-secondary" href="${pageContext.request.contextPath}/hospital/requests-create">
        <i class="bi bi-rocket me-1"></i> Tạo nhanh
      </a>
    </div>
  </div>

  <!-- FILTER -->
  <form class="toolbar" method="get">
    <div class="input-group" style="max-width:360px;">
      <span class="input-group-text bg-white border-end-0"><i class="bi bi-search"></i></span>
      <input name="q" value="${fn:escapeXml(param.q)}" class="form-control border-start-0" placeholder="Tìm theo ID...">
    </div>

    <select name="blood" class="form-select" style="max-width:160px;">
      <c:set var="b" value="${fn:toUpperCase(param.blood)}"/>
      <option value="">Nhóm máu (tất cả)</option>
      <c:forEach var="opt" items="${['A+','A-','B+','B-','AB+','AB-','O+','O-']}">
        <option value="${opt}" ${b==opt ? 'selected' : ''}>${opt}</option>
      </c:forEach>
    </select>

    <select name="status" class="form-select" style="max-width:200px;">
      <c:set var="s" value="${fn:toUpperCase(param.status)}"/>
      <option value="">Trạng thái (tất cả)</option>
      <c:forEach var="opt" items="${['PENDING','ACCEPTED','REJECTED','COMPLETED']}">
        <option value="${opt}" ${s==opt ? 'selected' : ''}>${opt}</option>
      </c:forEach>
    </select>

    <button class="btn btn-primary"><i class="bi bi-funnel me-1"></i>Lọc</button>
    <a class="btn btn-outline-secondary" href="${pageContext.request.contextPath}/hospital/requests">
      <i class="bi bi-x-circle me-1"></i> Xóa lọc
    </a>

    <div class="ms-auto text-muted small">
      <c:if test="${not empty total}">${total} kết quả</c:if>
    </div>
  </form>

  <!-- LIST -->
  <div class="table-shell mt-3">
    <div class="table-responsive">
      <table class="table align-middle mb-0">
        <thead>
          <tr>
            <th style="width:90px;">ID</th>
            <th style="width:110px;">Nhóm</th>
            <th style="width:110px;">Đơn vị</th>
            <th style="width:130px;">Thành phần</th>
            <th>Từ BV</th>
            <th style="width:160px;">Trạng thái</th>
            <th style="width:240px;">Thao tác</th>
          </tr>
        </thead>
        <tbody>
        <c:forEach var="r" items="${requests}">
          <tr>
            <td class="text-muted fw-semibold">#${r.requestId}</td>
            <td><span class="blood-badge">${fn:escapeXml(r.bloodGroup)}</span></td>
            <td><span class="fw-bold">${r.quantity}</span></td>
            <td><span class="badge text-bg-light">${fn:escapeXml(r.component)}</span></td>
            <td>${r.fromHospitalId}</td>
            <td>
              <c:set var="st" value="${fn:toLowerCase(r.status)}"/>
              <span class="status-pill
                ${st=='pending' ? 'status-pending' : '' }
                ${st=='accepted' ? 'status-open' : '' }
                ${(st=='rejected') ? 'status-fulfilled' : '' }
                ${(st=='completed') ? 'status-closed' : '' }
              ">${fn:escapeXml(r.status)}</span>
            </td>
            <td>
              <!-- Hành động nhanh -->
              <div class="btn-group">
                <!-- Cập nhật qua API -->
                <button class="btn btn-sm btn-outline-primary act-btn" data-action="accept" data-id="${r.requestId}">Accept</button>
              </div>
              <!-- Duyệt / Từ chối / Hoàn tất qua API -->
              <div class="btn-group ms-1">
                <button type="button" class="btn btn-sm btn-outline-success act-btn" data-action="accept" data-id="${r.requestId}">Accept</button>
                <button type="button" class="btn btn-sm btn-outline-warning act-btn" data-action="reject" data-id="${r.requestId}">Reject</button>
                <button type="button" class="btn btn-sm btn-outline-secondary act-btn" data-action="complete" data-id="${r.requestId}">Complete</button>
              </div>

            </td>
          </tr>
        </c:forEach>

        <c:if test="${empty requests}">
          <tr><td colspan="6" class="text-center text-muted py-4">Chưa có yêu cầu nào.</td></tr>
        </c:if>
        </tbody>
      </table>
    </div>
  </div>

  <!-- INCOMING FROM OTHER HOSPITALS -->
  <div class="table-shell mt-4">
    <div class="p-3 border-bottom"><strong>Yêu cầu đến bệnh viện của bạn</strong></div>
    <div class="table-responsive">
      <table class="table align-middle mb-0" id="incomingTbl">
        <thead>
          <tr>
            <th style="width:90px;">ID</th>
            <th style="width:110px;">Nhóm</th>
            <th style="width:110px;">Đơn vị</th>
            <th style="width:130px;">Thành phần</th>
            <th>Từ bệnh viện</th>
            <th style="width:160px;">Trạng thái</th>
            <th style="width:240px;">Thao tác</th>
          </tr>
        </thead>
        <tbody></tbody>
      </table>
    </div>
  </div>
 
  <!-- PAGINATION -->
  <c:if test="${total gt size}">
    <nav class="mt-3">
      <ul class="pagination">
        <c:set var="p" value="${page}" />
        <li class="page-item ${p<=1?'disabled':''}">
          <a class="page-link"
             href="?q=${fn:escapeXml(param.q)}&blood=${fn:escapeXml(param.blood)}&status=${fn:escapeXml(param.status)}&page=${p-1}">
            «
          </a>
        </li>
        <li class="page-item active"><span class="page-link">${p}</span></li>
        <li class="page-item ${(p*size)>=total?'disabled':''}">
          <a class="page-link"
             href="?q=${fn:escapeXml(param.q)}&blood=${fn:escapeXml(param.blood)}&status=${fn:escapeXml(param.status)}&page=${p+1}">
            »
          </a>
        </li>
      </ul>
    </nav>
  </c:if>
</div>

<!-- Toast flash message -->
<c:if test="${not empty sessionScope.flash}">
  <div class="position-fixed bottom-0 end-0 p-3" style="z-index:1080;">
    <div id="blToast" class="toast align-items-center text-bg-dark border-0 show" role="alert">
      <div class="d-flex">
        <div class="toast-body">
          ${sessionScope.flash}
        </div>
        <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast"></button>
      </div>
    </div>
  </div>
  <c:remove var="flash" scope="session"/>
</c:if>

<%@ include file="/WEB-INF/includes/footer.jspf" %>

<!-- Modal hành động yêu cầu -->
<div class="modal fade" id="reqActionModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="reqActionTitle">Cập nhật yêu cầu</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">
        <form id="reqActionForm">
          <input type="hidden" name="id" id="reqId">
          <input type="hidden" name="action" id="reqAction">
          <div class="mb-3 d-none" id="toHospWrap">
            <label class="form-label">Bệnh viện nhận (ID)</label>
            <input type="number" class="form-control" id="toHospitalId" placeholder="Nhập hospital_id nếu cần">
          </div>
          <div class="mb-3">
            <label class="form-label">Ghi chú</label>
            <textarea class="form-control" id="reqNote" rows="3" placeholder="Ghi chú cho nhật ký"></textarea>
          </div>
        </form>
        <div class="small text-muted">Hành động sẽ được ghi vào audit trail.</div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Huỷ</button>
        <button type="button" class="btn btn-primary" onclick="submitReqAction()">Xác nhận</button>
      </div>
    </div>
  </div>
</div>

<%-- Safely export actor user id for JS below --%>
<c:set var="actorId" value="${empty sessionScope.authUser ? null : sessionScope.authUser.id}"/>
<div id="actorData" data-actor="${actorId == null ? '' : actorId}"></div>

<script>
  const actorEl = document.getElementById('actorData');
  const actorUserId = (actorEl && actorEl.dataset.actor) ? parseInt(actorEl.dataset.actor, 10) : null;
  let reqModal, reqModalEl;
  document.addEventListener('DOMContentLoaded', function(){
    reqModalEl = document.getElementById('reqActionModal');
    if (window.bootstrap) reqModal = new bootstrap.Modal(reqModalEl);
    // Delegate action buttons
    document.body.addEventListener('click', function(e){
      const btn = e.target.closest('.act-btn');
      if (!btn) return;
      const action = btn.getAttribute('data-action');
      const id = btn.getAttribute('data-id');
      openActionModal(action, id);
    });
  });
  function openActionModal(action, id){
    document.getElementById('reqId').value = id;
    document.getElementById('reqAction').value = action;
    document.getElementById('reqNote').value = '';
    const toWrap = document.getElementById('toHospWrap');
    const title = document.getElementById('reqActionTitle');
    toWrap.classList.toggle('d-none', action !== 'accept');
    title.textContent = (action==='accept'?'Chấp nhận':'') || (action==='reject'?'Từ chối':'') || 'Hoàn tất';
    if (reqModal) reqModal.show();
  }
  async function submitReqAction(){
    const id = document.getElementById('reqId').value;
    const action = document.getElementById('reqAction').value;
    const note = document.getElementById('reqNote').value;
    const toHospitalId = document.getElementById('toHospitalId').value || '';
    if (!actorUserId){ alert('Chưa đăng nhập.'); return; }
    const params = new URLSearchParams();
    params.set('action', action);
    params.set('id', id);
    params.set('actor', actorUserId);
    if (note) params.set('note', note);
    if (action === 'accept' && toHospitalId) params.set('toHospitalId', toHospitalId);
    try{
      const res = await fetch(`${window.location.origin}${'${pageContext.request.contextPath}'}\/api\/blood-requests`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
        body: params.toString()
      });
      if (!res.ok){ throw new Error('HTTP '+res.status); }
      // Reload để cập nhật danh sách
      window.location.reload();
    }catch(e){
      console.error(e);
      alert('Thao tác thất bại: '+e.message);
    }
  }

  // Tải danh sách yêu cầu đến
  (async function loadIncoming(){
    try{
      const actor = actorUserId;
      const toHospitalId = null; // Không có hospitalId trên User tối giản; có thể truyền qua server nếu cần
      const ctx = '${pageContext.request.contextPath}';
      const url = new URL(ctx + '/api/blood-requests', window.location.origin);
      url.searchParams.set('action','incoming');
      if (toHospitalId) url.searchParams.set('toHospitalId', toHospitalId);
      const res = await fetch(url);
      if(!res.ok) return;
      const data = await res.json();
      const tbody = document.querySelector('#incomingTbl tbody');
      tbody.innerHTML = '';
      data.forEach(r => {
        const tr = document.createElement('tr');
        tr.innerHTML = `
          <td class="text-muted fw-semibold">#${'${'}r.requestId}</td>
          <td><span class="blood-badge">${'${'}r.bloodGroup}</span></td>
          <td><span class="fw-bold">${'${'}r.quantity}</span></td>
          <td><span class="badge text-bg-light">${'${'}r.component}</span></td>
          <td>${'${'}r.fromHospitalId}</td>
          <td><span class="status-pill">${'${'}r.status}</span></td>
          <td>
            <div class="btn-group">
              <button class="btn btn-sm btn-outline-success act-btn" data-action="accept" data-id="${'${'}r.requestId}">Accept</button>
              <button class="btn btn-sm btn-outline-warning act-btn" data-action="reject" data-id="${'${'}r.requestId}">Reject</button>
            </div>
          </td>`;
        tbody.appendChild(tr);
      });
    }catch(e){ console.warn(e); }
  })();
</script>
