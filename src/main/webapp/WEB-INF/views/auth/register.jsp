<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="/WEB-INF/includes/header.jspf" %>

<style>
  .auth-section{padding:56px 0}
  .card-soft{border:1px solid #eef2f7;border-radius:18px;box-shadow:0 10px 25px rgba(2,8,23,.06)}
  .form-label{font-weight:600}
  .pill{border-radius:999px}
</style>

<section class="auth-section">
  <div class="container">
    <div class="row justify-content-center">
      <div class="col-xl-8 col-lg-9">
        <div class="card card-soft">
          <div class="card-body p-4 p-md-5">

            <h3 class="fw-bold mb-2">Đăng ký tài khoản</h3>
            <p class="text-muted mb-4">Điền đầy đủ thông tin bên dưới để tham gia BloodLink.</p>

            <c:if test="${not empty error}">
              <div class="alert alert-danger" role="alert">${error}</div>
            </c:if>
            <c:if test="${not empty success}">
              <div class="alert alert-success" role="alert">${success}</div>
            </c:if>

            <form method="post" action="${pageContext.request.contextPath}/register" class="row g-3" autocomplete="on">
              <div class="col-md-6">
                <label class="form-label" for="fullName">Họ và tên *</label>
                <input id="fullName" name="fullName" class="form-control" value="${form.fullName}" required>
              </div>
              <div class="col-md-6">
                <label class="form-label" for="email">Email *</label>
                <input id="email" type="email" name="email" class="form-control" value="${form.email}" required>
              </div>

              <div class="col-md-6">
                <label class="form-label" for="password">Mật khẩu *</label>
                <input id="password" type="password" name="password" class="form-control" minlength="6" required>
              </div>
              <div class="col-md-6">
                <label class="form-label" for="confirmPassword">Xác nhận mật khẩu *</label>
                <input id="confirmPassword" type="password" name="confirmPassword" class="form-control" minlength="6" required>
              </div>

              <div class="col-md-6">
                <label class="form-label" for="phone">Số điện thoại</label>
                <input id="phone" name="phone" class="form-control" placeholder="VD: 0912345678" value="${form.phone}">
              </div>
              <div class="col-md-6">
                <label class="form-label" for="bloodType">Nhóm máu</label>
                <select id="bloodType" name="bloodType" class="form-select">
                  <option value="">Chọn nhóm máu (tùy chọn)</option>
                  <option value="O-" ${form.bloodType == 'O-' ? 'selected' : ''}>O-</option><option value="O+" ${form.bloodType == 'O+' ? 'selected' : ''}>O+</option>
                  <option value="A-" ${form.bloodType == 'A-' ? 'selected' : ''}>A-</option><option value="A+" ${form.bloodType == 'A+' ? 'selected' : ''}>A+</option>
                  <option value="B-" ${form.bloodType == 'B-' ? 'selected' : ''}>B-</option><option value="B+" ${form.bloodType == 'B+' ? 'selected' : ''}>B+</option>
                  <option value="AB-" ${form.bloodType == 'AB-' ? 'selected' : ''}>AB-</option><option value="AB+" ${form.bloodType == 'AB+' ? 'selected' : ''}>AB+</option>
                </select>
              </div>

              <!-- Giữ tham số next nếu có -->
              <c:if test="${not empty param.next}">
                <input type="hidden" name="next" value="${fn:escapeXml(param.next)}">
              </c:if>

              <div class="col-12">
                <div class="form-check">
                  <input class="form-check-input" type="checkbox" id="agree" name="agree" value="1" required>
                  <label class="form-check-label" for="agree">
                    Tôi đồng ý với điều khoản sử dụng và chính sách bảo mật
                  </label>
                </div>
              </div>

              <div class="col-12 pt-2">
                <button class="btn btn-danger pill w-100 py-2" type="submit">
                  Đăng ký tài khoản
                </button>
              </div>

              <div class="col-12 text-center">
                <small class="text-muted">Đã có tài khoản?
                  <a href="${pageContext.request.contextPath}/login">Đăng nhập ngay</a>
                </small>
              </div>
            </form>

          </div>
        </div>
      </div>
    </div>
  </div>
</section>

<%@ include file="/WEB-INF/includes/footer.jspf" %>
