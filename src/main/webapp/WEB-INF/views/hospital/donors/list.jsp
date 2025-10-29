<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c"  uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="/WEB-INF/includes/header.jspf" %>

<style>
  .card-soft{border:1px solid #eef2f7;border-radius:14px}
  .status-pill{display:inline-block;border-radius:999px;padding:.2rem .55rem;font-weight:700;font-size:.8rem}
  .pill-ok{background:#e8fff3;color:#0f766e;border:1px solid #99f6e4}
  .pill-busy{background:#fff7ed;color:#9a3412;border:1px solid #fdba74}
</style>

<div class="container my-4">
  <div class="d-flex align-items-center justify-content-between mb-3">
    <h3 class="fw-bold m-0">Người hiến</h3>
    <a class="btn btn-outline-secondary" href="${pageContext.request.contextPath}/hospital/requests">← Quay về yêu cầu</a>
  </div>

  <!-- Bộ lọc -->
  <form class="card card-soft mb-3" method="get">
    <div class="card-body row g-2 align-items-end">
      <div class="col-md-4">
        <label class="form-label mb-1">Tìm kiếm</label>
        <input class="form-control" name="q" value="${fn:escapeXml(param.q)}" placeholder="Tên, email, SĐT, địa chỉ…">
      </div>
      <div class="col-md-3">
        <label class="form-label mb-1">Nhóm máu</label>
        <select class="form-select" name="blood">
          <option value="">Tất cả</option>
          <c:forEach var="b" items="${['O+','O-','A+','A-','B+','B-','AB+','AB-']}">
            <option value="${b}" <c:if test="${param.blood==b}">selected</c:if>>${b}</option>
          </c:forEach>
        </select>
      </div>
      <div class="col-md-3">
        <label class="form-label mb-1">Trạng thái</label>
        <select class="form-select" name="avail">
          <option value="">Tất cả</option>
          <option value="AVAILABLE" <c:if test="${param.avail=='AVAILABLE'}">selected</c:if>>Rảnh</option>
          <option value="BUSY" <c:if test="${param.avail=='BUSY'}">selected</c:if>>Đang bận</option>
        </select>
      </div>
      <div class="col-md-2 d-grid d-md-block">
        <button class="btn btn-danger mt-3 mt-md-0">Lọc</button>
      </div>
    </div>
  </form>

  <!-- Bảng -->
  <div class="table-responsive card card-soft">
    <table class="table align-middle m-0">
      <thead class="table-light">
        <tr>
          <th style="width:80px">ID</th>
          <th>Họ tên</th>
          <th>Liên hệ</th>
          <th style="width:90px">Nhóm máu</th>
          <th>Địa chỉ</th>
          <th style="width:120px">Trạng thái</th>
          <th style="width:160px"></th>
        </tr>
      </thead>
      <tbody>
        <c:forEach var="r" items="${donors}">
          <%-- r[]: 0:id,1:name,2:email,3:phone,4:blood,5:address,6:created_at,7:open_pledges --%>
          <tr>
            <td class="text-muted fw-semibold">#${r[0]}</td>
            <td class="fw-bold">${fn:escapeXml(r[1])}</td>
            <td>
              <div><a href="mailto:${fn:escapeXml(r[2])}">${fn:escapeXml(r[2])}</a></div>
              <div class="small text-muted">${fn:escapeXml(r[3])}</div>
            </td>
            <td><span class="badge bg-danger-subtle text-danger fw-bold">${fn:escapeXml(r[4])}</span></td>
            <td>${fn:escapeXml(r[5])}</td>
            <td>
              <c:choose>
                <c:when test="${r[7] == 0}">
                  <span class="status-pill pill-ok">Rảnh</span>
                </c:when>
                <c:otherwise>
                  <span class="status-pill pill-busy">Đang bận (${r[7]})</span>
                </c:otherwise>
              </c:choose>
            </td>
            <td class="text-end">
              <a class="btn btn-sm btn-outline-primary"
                 href="${pageContext.request.contextPath}/hospital/requests-create?pref_blood=${fn:escapeXml(r[4])}&assign_donor=${r[0]}">
                Tạo ca cho người này
              </a>
              <a class="btn btn-sm btn-outline-secondary ms-1"
                 href="${pageContext.request.contextPath}/messages?to=${r[0]}">
                Nhắn tin
              </a>
            </td>
          </tr>
        </c:forEach>

        <c:if test="${empty donors}">
          <tr><td colspan="7" class="text-center text-muted py-4">Không tìm thấy người hiến phù hợp.</td></tr>
        </c:if>
      </tbody>
    </table>
  </div>

  <!-- Phân trang -->
  <c:set var="pages" value="${(total + size - 1) / size}" />
  <c:if test="${pages > 1}">
    <nav class="mt-3">
      <ul class="pagination justify-content-center">
        <c:forEach var="i" begin="1" end="${pages}">
          <li class="page-item ${i == page ? 'active' : ''}">
            <a class="page-link"
               href="?page=${i}&size=${size}&q=${fn:escapeXml(param.q)}&blood=${fn:escapeXml(param.blood)}&avail=${fn:escapeXml(param.avail)}">${i}</a>
          </li>
        </c:forEach>
      </ul>
    </nav>
  </c:if>
</div>

<%@ include file="/WEB-INF/includes/footer.jspf" %>
