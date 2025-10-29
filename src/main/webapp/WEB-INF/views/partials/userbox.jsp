<%@ page import="com.bloodlink.model.User" %>
<%
  User u = (User) session.getAttribute("authUser");
  String display = null;
  if (u != null) {
    display = (u.getFullName() != null && !u.getFullName().trim().isEmpty()) ? u.getFullName().trim() : u.getEmail();
  }
  String initials = "BL";
  if (display != null) {
    String[] parts = display.trim().split("\\s+");
    if (parts.length == 1) {
      initials = parts[0].substring(0, Math.min(2, parts[0].length())).toUpperCase();
    } else {
      String first = parts[0];
      String last  = parts[parts.length - 1];
      initials = (first.substring(0,1) + last.substring(0,1)).toUpperCase();
    }
  }
%>

<style>
  /* ===== Userbox Styles (scoped by .bl-userbox) ===== */
  .bl-userbox .btn-ghost{
    border:1px solid rgba(255,255,255,.18);
    background: rgba(255,255,255,.08);
    color: var(--bs-body-color);
    border-radius: 999px;
    padding: .45rem .9rem;
    font-weight: 700;
    transition: transform .15s ease, filter .2s ease, box-shadow .2s ease;
    box-shadow: 0 6px 14px rgba(0,0,0,.15);
  }
  .bl-userbox .btn-ghost:hover{ transform: translateY(-1px); filter: brightness(1.05); }

  .bl-userbox .btn-gradient{
    border:0; color:#fff; font-weight:800; border-radius:999px;
    padding:.48rem 1rem;
    background: linear-gradient(135deg, #6d5efc, #22d3ee);
    box-shadow: 0 8px 20px rgba(109,94,252,.35);
    transition: transform .15s ease, filter .2s ease;
  }
  .bl-userbox .btn-gradient:hover{ transform: translateY(-1px); filter: brightness(1.06); }

  .bl-userbox .avatar{
    width:36px; height:36px; border-radius:50%;
    background: radial-gradient(90px 90px at 20% 20%, #22d3ee55, transparent 60%),
                linear-gradient(135deg, #6d5efc, #22d3ee);
    color:#fff; font-weight:800; font-size:.9rem;
    display:grid; place-items:center;
    box-shadow: 0 6px 16px rgba(109,94,252,.35);
  }
  .bl-userbox .dropdown-menu{
    border-radius:16px; border:1px solid rgba(255,255,255,.2);
    background: rgba(255,255,255,.9);
    backdrop-filter: blur(10px);
  }
  [data-bs-theme="dark"] .bl-userbox .dropdown-menu{
    background: rgba(15,23,42,.85);
    color:#e5e7eb;
  }
  .bl-userbox .dropdown-item{
    display:flex; align-items:center; gap:.5rem;
    font-weight:600;
  }
  .bl-userbox .dropdown-item svg{ opacity:.8; }
  .bl-userbox .hello{
    color: var(--bs-secondary-color);
    font-weight: 600;
  }
  @media (max-width: 576px){
    .bl-userbox .btn-ghost, .bl-userbox .btn-gradient{ padding:.4rem .8rem; }
  }
</style>

<div class="bl-userbox d-flex align-items-center gap-2">
  <ul class="navbar-nav flex-row align-items-center gap-2 mb-0">
  <% if (u == null) { %>
    <!-- Ch?a ??ng nh?p -->
    <li class="nav-item">
      <a class="btn btn-ghost" href="${pageContext.request.contextPath}/login" title="??ng nh?p">
        ??ng nh?p
      </a>
    </li>
    <li class="nav-item">
      <a class="btn btn-gradient" href="${pageContext.request.contextPath}/register" title="??ng ký">
        ??ng ký
      </a>
    </li>
  <% } else { %>
    <!-- ?ã ??ng nh?p -->
    <li class="nav-item dropdown">
      <a class="nav-link dropdown-toggle d-flex align-items-center gap-2" href="#" id="userMenu"
         role="button" data-bs-toggle="dropdown" aria-expanded="false">
        <span class="avatar"><%= initials %></span>
        <span class="hello d-none d-md-inline">Xin chào,</span>
        <span class="fw-bold d-none d-md-inline"><%= display %></span>
      </a>
      <ul class="dropdown-menu dropdown-menu-end shadow-lg" aria-labelledby="userMenu">
        <li>
          <h6 class="dropdown-header">
            <div class="d-flex align-items-center gap-2">
              <span class="avatar" style="width:28px;height:28px;font-size:.8rem;"><%= initials %></span>
              <span><%= display %></span>
            </div>
          </h6>
        </li>
        <li><hr class="dropdown-divider"></li>
        <li>
          <a class="dropdown-item" href="${pageContext.request.contextPath}/profile">
            <!-- user icon -->
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none"><path d="M12 12a4 4 0 1 0-4-4 4 4 0 0 0 4 4Zm0 2c-4 0-7 2-7 4v2h14v-2c0-2-3-4-7-4Z" stroke="currentColor" stroke-width="1.5"/></svg>
            H? s?
          </a>
        </li>
        <li>
          <a class="dropdown-item" href="${pageContext.request.contextPath}/settings">
            <!-- settings icon -->
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none"><path d="M12 8.5a3.5 3.5 0 1 1 0 7 3.5 3.5 0 0 1 0-7Z" stroke="currentColor" stroke-width="1.5"/><path d="M19 12a7 7 0 0 0-.11-1.2l2.06-1.6-2-3.46-2.46.8A7 7 0 0 0 14 5.1L13.6 3h-3.2L10 5.1A7 7 0 0 0 7.51 6.5l-2.46-.8-2 3.46 2.06 1.6A7 7 0 0 0 5 12c0 .41.04.81.11 1.2l-2.06 1.6 2 3.46 2.46-.8A7 7 0 0 0 10 18.9L10.4 21h3.2L14 18.9a7 7 0 0 0 2.49-1.4l2.46.8 2-3.46-2.06-1.6c.07-.39.11-.79.11-1.2Z" stroke="currentColor" stroke-width="1.5"/></svg>
            Cài ??t
          </a>
        </li>
        <li><hr class="dropdown-divider"></li>
        <li>
          <form method="post" action="${pageContext.request.contextPath}/logout" class="px-2">
            <%-- <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"> --%>
            <button class="btn btn-outline-danger w-100" type="submit">??ng xu?t</button>
          </form>
        </li>
      </ul>
    </li>
  <% } %>
  </ul>
</div>
