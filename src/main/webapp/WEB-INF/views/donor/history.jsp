<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<jsp:include page="/WEB-INF/includes/header.jspf" />

<style>
  :root{
    --bl-red:#e11d48; --bl-dark:#0b1220; --bl-muted:#64748b; --bl-border:#eef2f7;
  }
  .page-hero{
    background: radial-gradient(1200px 500px at 10% -10%, #ffe1e7 0%, transparent 60%),
                radial-gradient(900px 500px at 100% 0%, #e0e7ff 0%, transparent 55%),
                linear-gradient(180deg,#ffffff 0%, #f8fafc 100%);
    border-bottom:1px solid var(--bl-border);
  }
  .pill{ border-radius:999px }
  .card-soft{
    border:1px solid var(--bl-border); border-radius:16px; background:#fff;
    box-shadow:0 10px 25px rgba(2,8,23,.06);
  }
  .muted{ color:var(--bl-muted) }
  .status-badge{ font-weight:700; }
  .status-PLEDGED{ background:#fff7ed; color:#9a3412; border:1px solid #fed7aa }
  .status-CONFIRMED{ background:#ecfeff; color:#0e7490; border:1px solid #a5f3fc }
  .status-COMPLETED{ background:#ecfdf5; color:#047857; border:1px solid #a7f3d0 }
  .status-CANCELLED{ background:#fef2f2; color:#b91c1c; border:1px solid #fecaca }

  .table thead th{ font-weight:800; border-bottom:1px solid #e5e7eb }
  .table tbody td{ vertical-align: middle }
  .btn-slim{ padding:.35rem .7rem }
</style>

<section class="page-hero py-4">
  <div class="container">
    <div class="d-flex flex-wrap align-items-center justify-content-between gap-3">
      <div>
        <h3 class="fw-bold mb-1">Lịch sử hiến máu</h3>
        <div class="muted">Theo dõi các ca bạn đã nhận, xác nhận và hoàn tất</div>
      </div>
      <div class="d-flex flex-wrap gap-2">
        <span class="badge status-badge status-COMPLETED pill px-3 py-2">
          <i class="bi bi-check-circle me-1"></i> Hoàn tất: <strong><c:out value="${stat_completed}"/></strong>
        </span>
        <span class="badge status-badge status-PLEDGED pill px-3 py-2">
          <i class="bi bi-flag me-1"></i> Đang theo dõi: <strong><c:out value="${stat_active}"/></strong>
        </span>
        <span class="badge status-badge status-CANCELLED pill px-3 py-2">
          <i class="bi bi-x-circle me-1"></i> Đã huỷ: <strong><c:out value="${stat_cancelled}"/></strong>
        </span>
        <span class="badge bg-light text-dark pill px-3 py-2 border">
          <i class="bi bi-list-ul me-1"></i> Tổng: <strong><c:out value="${stat_total}"/></strong>
        </span>
      </div>
    </div>

    <!-- flash -->
    <c:if test="${not empty sessionScope.flash_success}">
      <div class="alert alert-success border mt-3 mb-0">
        <i class="bi bi-check2-circle me-2"></i><c:out value="${sessionScope.flash_success}"/>
      </div>
      <c:remove var="flash_success" scope="session"/>
    </c:if>
    <c:if test="${not empty sessionScope.flash_error}">
      <div class="alert alert-danger border mt-3 mb-0">
        <i class="bi bi-exclamation-triangle me-2"></i><c:out value="${sessionScope.flash_error}"/>
      </div>
      <c:remove var="flash_error" scope="session"/>
    </c:if>
  </div>
</section>

<section class="py-4">
  <div class="container">
    <div class="card-soft p-3 p-md-4">
      <div class="table-responsive">
        <table class="table align-middle">
          <thead>
            <tr>
              <th>#</th>
              <th>Ca khẩn</th>
              <th>Nhóm máu</th>
              <th>Đơn vị</th>
              <th>Địa điểm</th>
              <th>Hạn cần</th>
              <th>Trạng thái</th>
              <th class="text-end">Thao tác</th>
            </tr>
          </thead>
          <tbody>
          <c:choose>
            <c:when test="${empty pledges}">
              <tr><td colspan="8" class="text-center muted py-4">Chưa có lịch sử.</td></tr>
            </c:when>
            <c:otherwise>
              <c:forEach var="p" items="${pledges}" varStatus="st">
                <tr>
                  <td class="text-muted"><c:out value="${st.index + 1}"/></td>
                  <td>
                    <div class="fw-semibold">
                      <i class="bi bi-hospital me-1 text-danger"></i>
                      <c:choose>
                        <c:when test="${not empty p.request.hospitalName}">
                          <c:out value="${p.request.hospitalName}"/>
                        </c:when>
                        <c:otherwise>Ca khẩn #<c:out value="${p.request.id}"/></c:otherwise>
                      </c:choose>
                    </div>
                    <div class="small muted">
                      <i class="bi bi-clock-history me-1"></i>
                      Nhận ca: 
                      <fmt:formatDate value="${p.createdAt}" pattern="dd/MM/yyyy HH:mm" />
                    </div>
                  </td>
                  <td><span class="badge bg-light text-dark border pill px-2"><c:out value="${p.request.bloodTypeNeeded}"/></span></td>
                  <td><c:out value="${p.request.unitsNeeded}"/></td>
                  <td class="small">
                    <i class="bi bi-geo-alt me-1"></i>
                    <c:out value="${p.request.locationText}"/>
                  </td>
                  <td class="small">
                    <i class="bi bi-calendar-event me-1"></i>
                    <fmt:formatDate value="${p.request.needBy}" pattern="dd/MM/yyyy HH:mm" />
                  </td>
                  <td>
                    <c:set var="stName" value="${p.status}"/>
                    <span class="badge status-badge pill px-3 py-2 status-${stName}">
                      <c:choose>
                        <c:when test="${stName == 'PLEDGED'}"><i class="bi bi-flag me-1"></i>Đang nhận</c:when>
                        <c:when test="${stName == 'CONFIRMED'}"><i class="bi bi-patch-check me-1"></i>Đã xác nhận</c:when>
                        <c:when test="${stName == 'COMPLETED'}"><i class="bi bi-check2-circle me-1"></i>Hoàn tất</c:when>
                        <c:when test="${stName == 'CANCELLED'}"><i class="bi bi-x-circle me-1"></i>Đã huỷ</c:when>
                        <c:otherwise><c:out value="${stName}"/></c:otherwise>
                      </c:choose>
                    </span>
                  </td>
                  <td class="text-end">
                    <div class="d-inline-flex gap-2">
                      <a class="btn btn-sm btn-outline-secondary btn-slim pill"
                         href="${pageContext.request.contextPath}/requests?focus=${p.request.id}">
                        <i class="bi bi-eye me-1"></i>Chi tiết
                      </a>
                      <c:if test="${stName == 'PLEDGED'}">
                        <form method="post" action="${pageContext.request.contextPath}/donor/history" onsubmit="return confirm('Huỷ nhận ca này?');">
                          <input type="hidden" name="action" value="cancel">
                          <input type="hidden" name="pledge_id" value="${p.id}">
                          <button class="btn btn-sm btn-outline-danger btn-slim pill">
                            <i class="bi bi-x-lg me-1"></i>Huỷ nhận
                          </button>
                        </form>
                      </c:if>
                    </div>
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
</section>

<jsp:include page="/WEB-INF/includes/footer.jspf" />
