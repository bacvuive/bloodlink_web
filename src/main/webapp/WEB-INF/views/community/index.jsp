<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<%@ include file="/WEB-INF/includes/header.jspf" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />

<style>
  :root{
    --bd:#eef2f7; --ink:#0f172a; --muted:#64748b;
    --rose:#e11d48; --rose2:#fb7185; --pri:#6d5efc; --acc:#22d3ee;
  }
  .hero{
    background:
      radial-gradient(1000px 380px at 10% -10%, #ffe4e6 0%, rgba(255,228,230,.35) 45%, transparent 60%),
      radial-gradient(900px 340px at 95% -20%, #e0e7ff 0%, rgba(224,231,255,.3) 50%, transparent 65%),
      #fff;
    border-bottom:1px solid var(--bd);
  }
  .headline{ font-weight:800; letter-spacing:.2px }
  .sub{ color:var(--muted) }
  .pill{ display:inline-flex; align-items:center; gap:.4rem; padding:.35rem .7rem; border-radius:999px; font-weight:700 }
  .pill-primary{ background:linear-gradient(135deg,var(--pri),var(--acc)); color:#fff }
  .pill-rose{ background:linear-gradient(135deg,var(--rose),var(--rose2)); color:#fff }
  .nav-chip a{ text-decoration:none; color:#334155; font-weight:700; border:1px solid var(--bd); padding:.45rem .8rem; border-radius:12px; display:inline-block }
  .nav-chip a.active{ color:#fff; background:linear-gradient(135deg,var(--pri),var(--acc)); border-color:transparent }
  .card-soft{ border:1px solid var(--bd); border-radius:16px; background:#fff; box-shadow:0 8px 28px rgba(2,8,23,.06) }
  .card-soft .card-body{ padding:1rem 1.1rem }
  .section-title{ font-weight:800; }
  /* Chat */
  #chatBox{ height: 380px; overflow: auto; border:1px solid var(--bd); border-radius:14px; padding:10px }
  .msg{ display:flex; gap:10px; margin:.4rem 0 }
  .avatar{ width:36px;height:36px;border-radius:999px; display:grid;place-items:center;font-weight:800; background:#fee2e2;color:#991b1b }
  .bubble{ background:#f8fafc; border:1px solid var(--bd); border-radius:12px; padding:.45rem .65rem; max-width:70% }
  .me{ flex-direction: row-reverse }
  .me .bubble{ background:#ecfeff; border-color:#a5f3fc }
  .meta{ font-size:.78rem; color:#64748b }
  .chan{ display:flex; gap:6px; flex-wrap:wrap }
  .chan a{ border:1px dashed #e2e8f0; padding:.35rem .6rem; border-radius:12px; font-weight:700; color:#334155; text-decoration:none }
  .chan a.active{ background:#ecfeff; border-color:#a5f3fc }
</style>

<section class="hero py-5">
  <div class="container">
    <div class="d-flex align-items-center justify-content-between flex-wrap gap-3">
      <div>
        <h1 class="headline mb-1">Cộng đồng BloodLink</h1>
        <div class="sub">Chat realtime, kênh chuyên đề, sự kiện, tài nguyên, hỏi–đáp và nhiều hơn nữa.</div>
      </div>
      <div class="d-flex gap-2">
        <a class="pill pill-rose" href="${ctx}/requests"><i class="bi bi-megaphone"></i> Ca đang cần</a>
        <a class="pill pill-primary" href="${ctx}/centers"><i class="bi bi-geo-alt"></i> Tìm điểm hiến</a>
      </div>
    </div>

    <div class="mt-3 nav-chip d-flex flex-wrap gap-2">
      <a href="${ctx}/community?tab=chat" class="${param.tab=='chat' || empty param.tab ? 'active':''}">💬 Chat</a>
      <a href="${ctx}/community?tab=channels" class="${param.tab=='channels'?'active':''}"># Kênh</a>
      <a href="${ctx}/community?tab=feed" class="${param.tab=='feed'?'active':''}">📰 Bảng tin</a>
      <a href="${ctx}/community?tab=events" class="${param.tab=='events'?'active':''}">📅 Sự kiện</a>
      <a href="${ctx}/community?tab=resources" class="${param.tab=='resources'?'active':''}">📚 Tài nguyên</a>
      <a href="${ctx}/community?tab=qa" class="${param.tab=='qa'?'active':''}">❓ Hỏi–đáp</a>
      <a href="${ctx}/community?tab=rank" class="${param.tab=='rank'?'active':''}">🏆 BXH</a>
      <a href="${ctx}/community?tab=gallery" class="${param.tab=='gallery'?'active':''}">🖼️ Thư viện</a>
    </div>
  </div>
</section>

<main class="py-4">
  <div class="container">
    <!-- ===== Chat ===== -->
    <c:if test="${tab eq 'chat'}">
      <div class="row g-4">
        <div class="col-lg-8">
          <div class="card-soft">
            <div class="card-body">
              <div class="d-flex align-items-center justify-content-between">
                <h5 class="section-title mb-0">Chat realtime</h5>
                <div class="chan">
                  <a href="#" data-channel="general" class="active">#general</a>
                  <a href="#" data-channel="ha-noi">#ha-noi</a>
                  <a href="#" data-channel="da-nang">#da-nang</a>
                  <a href="#" data-channel="tphcm">#tphcm</a>
                </div>
              </div>

              <div id="chatBox" class="mt-2"></div>

              <form id="chatForm" class="mt-2 d-flex gap-2">
                <input id="chatInput" class="form-control" placeholder="Nhập nội dung và Enter để gửi…">
                <button class="btn btn-danger" type="submit"><i class="bi bi-send"></i></button>
              </form>

              <div class="small text-muted mt-2">
                <i class="bi bi-info-circle"></i> Nội dung chat chỉ minh hoạ (in-memory). Triển khai thật: lưu DB + phân quyền/channel.
              </div>
            </div>
          </div>
        </div>

        <div class="col-lg-4">
          <div class="card-soft mb-3">
            <div class="card-body">
              <h6 class="mb-2">Thành viên nổi bật</h6>
              <div class="d-flex flex-column gap-2">
                <div class="d-flex align-items-center gap-2">
                  <div class="avatar">A</div>
                  <div class="small"><strong>An</strong> • O+ • 12 lần hiến</div>
                </div>
                <div class="d-flex align-items-center gap-2">
                  <div class="avatar" style="background:#dbeafe;color:#1e3a8a">B</div>
                  <div class="small"><strong>Bình</strong> • A− • 9 lần hiến</div>
                </div>
              </div>
            </div>
          </div>

          <div class="card-soft">
            <div class="card-body">
              <h6 class="mb-2">Quy tắc cộng đồng</h6>
              <ul class="small text-muted mb-0">
                <li>Tôn trọng nhau, không spam/quảng cáo.</li>
                <li>Không chia sẻ thông tin nhạy cảm bừa bãi.</li>
                <li>Báo cáo nội dung vi phạm cho quản trị.</li>
              </ul>
            </div>
          </div>
        </div>
      </div>
    </c:if>

    <!-- ===== Kênh ===== -->
    <c:if test="${tab eq 'channels'}">
      <div class="card-soft">
        <div class="card-body">
          <h5 class="section-title">Kênh chuyên đề</h5>
          <div class="row g-3 mt-1">
            <c:set var="channels" value="${fn:split('general,ha-noi,da-nang,tphcm,plasma,kinh-nghiem,hoi-dap', ',')}" />
            <c:forEach var="cname" items="${channels}">
              <div class="col-md-4">
                <div class="border rounded p-3 h-100">
                  <div class="fw-bold">#${cname}</div>
                  <div class="small text-muted">Mô tả kênh #${cname}</div>
                  <a class="btn btn-sm btn-outline-danger mt-2"
                     href="${ctx}/community?tab=chat&channel=${cname}">Vào chat</a>
                </div>
              </div>
            </c:forEach>
          </div>
        </div>
      </div>
    </c:if>

    <!-- ===== Bảng tin ===== -->
    <c:if test="${tab eq 'feed'}">
      <div class="card-soft">
        <div class="card-body">
          <h5 class="section-title">Bảng tin</h5>
          <div class="small text-muted mb-2">Tin bài nổi bật từ cộng đồng (mock)</div>

          <div class="border-top pt-2">
            <div class="d-flex gap-2">
              <div class="avatar">H</div>
              <div>
                <div class="fw-semibold">Hiến máu sáng nay tại Viện HHTM TW rất nhanh gọn ❤️</div>
                <div class="meta">Hoàng Minh • 2 giờ trước</div>
              </div>
            </div>
          </div>

          <div class="border-top pt-2 mt-2">
            <div class="d-flex gap-2">
              <div class="avatar" style="background:#dcfce7;color:#065f46">Q</div>
              <div>
                <div class="fw-semibold">Sau hiến cần nghỉ ngơi và uống đủ nước nhé!</div>
                <div class="meta">Quốc Bảo • 1 ngày trước</div>
              </div>
            </div>
          </div>

          <div class="text-center mt-3">
            <a class="btn btn-outline-secondary btn-sm" href="#">Xem thêm</a>
          </div>
        </div>
      </div>
    </c:if>

    <!-- ===== Sự kiện ===== -->
    <c:if test="${tab eq 'events'}">
      <div class="card-soft">
        <div class="card-body">
          <h5 class="section-title">Sự kiện sắp tới</h5>
          <div class="row g-3 mt-1">
            <div class="col-md-6">
              <div class="border rounded p-3 h-100">
                <div class="fw-bold">Chủ nhật Đỏ – Hà Nội</div>
                <div class="small text-muted">20/10 • 7:30–11:00 • 78 Giải Phóng</div>
                <a class="btn btn-sm btn-outline-danger mt-2" href="${ctx}/centers">Tham gia</a>
              </div>
            </div>
            <div class="col-md-6">
              <div class="border rounded p-3 h-100">
                <div class="fw-bold">Giọt hồng – Đà Nẵng</div>
                <div class="small text-muted">26/10 • 8:00–12:00 • 789 Trần Phú</div>
                <a class="btn btn-sm btn-outline-danger mt-2" href="${ctx}/centers">Tham gia</a>
              </div>
            </div>
          </div>
        </div>
      </div>
    </c:if>

    <!-- ===== Tài nguyên ===== -->
    <c:if test="${tab eq 'resources'}">
      <div class="card-soft">
        <div class="card-body">
          <h5 class="section-title">Tài nguyên hữu ích</h5>
          <ul class="mb-0">
            <li><a href="#">Cẩm nang hiến máu an toàn (PDF)</a></li>
            <li><a href="#">Quy trình hiến máu chuẩn</a></li>
            <li><a href="#">Câu hỏi thường gặp</a></li>
          </ul>
        </div>
      </div>
    </c:if>

    <!-- ===== Hỏi–đáp ===== -->
    <c:if test="${tab eq 'qa'}">
      <div class="card-soft">
        <div class="card-body">
          <h5 class="section-title">Hỏi–đáp</h5>
          <div class="accordion" id="qa">
            <div class="accordion-item">
              <h2 class="accordion-header"><button class="accordion-button" data-bs-toggle="collapse" data-bs-target="#q1">Nhịn ăn trước khi hiến?</button></h2>
              <div id="q1" class="accordion-collapse collapse show" data-bs-parent="#qa">
                <div class="accordion-body">Không, nên ăn nhẹ và uống đủ nước.</div>
              </div>
            </div>
            <div class="accordion-item">
              <h2 class="accordion-header"><button class="accordion-button collapsed" data-bs-toggle="collapse" data-bs-target="#q2">Khoảng cách giữa hai lần hiến?</button></h2>
              <div id="q2" class="accordion-collapse collapse" data-bs-parent="#qa">
                <div class="accordion-body">Thường 12 tuần cho hiến toàn phần.</div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </c:if>

    <!-- ===== BXH ===== -->
    <c:if test="${tab eq 'rank'}">
      <div class="card-soft">
        <div class="card-body">
          <h5 class="section-title">Bảng xếp hạng</h5>
          <div class="row g-2">
            <div class="col-md-6">
              <div class="border rounded p-3 d-flex align-items-center justify-content-between">
                <div><strong>Nguyễn An</strong><div class="small text-muted">O+</div></div>
                <div class="badge bg-success-subtle text-success-emphasis p-2">12 lần</div>
              </div>
            </div>
            <div class="col-md-6">
              <div class="border rounded p-3 d-flex align-items-center justify-content-between">
                <div><strong>Trần Bình</strong><div class="small text-muted">A−</div></div>
                <div class="badge bg-success-subtle text-success-emphasis p-2">10 lần</div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </c:if>

    <!-- ===== Thư viện ===== -->
    <c:if test="${tab eq 'gallery'}">
      <div class="card-soft">
        <div class="card-body">
          <h5 class="section-title">Thư viện hình ảnh</h5>
          <div class="row g-3">
            <div class="col-6 col-md-4"><img class="img-fluid rounded" src="https://picsum.photos/seed/bl1/600/400" alt=""></div>
            <div class="col-6 col-md-4"><img class="img-fluid rounded" src="https://picsum.photos/seed/bl2/600/400" alt=""></div>
            <div class="col-6 col-md-4"><img class="img-fluid rounded" src="https://picsum.photos/seed/bl3/600/400" alt=""></div>
          </div>
        </div>
      </div>
    </c:if>

  </div>
</main>

<%@ include file="/WEB-INF/includes/footer.jspf" %>

<script>
(function(){
  // ====== Chat client ======
  const urlParams = new URLSearchParams(location.search);
  let channel = urlParams.get('channel') || 'general';
  const box = document.getElementById('chatBox');
  const input = document.getElementById('chatInput');
  const form = document.getElementById('chatForm');
  const chanWrap = document.querySelector('.chan');

  if (chanWrap) {
    chanWrap.addEventListener('click', (e)=>{
      const a = e.target.closest('a[data-channel]');
      if (!a) return;
      e.preventDefault();
      channel = a.dataset.channel;
      chanWrap.querySelectorAll('a').forEach(x=>x.classList.remove('active'));
      a.classList.add('active');
      connect(); // đổi kênh = reconnect
    });
  }

  function esc(s){ return String(s).replace(/[&<>"]/g, m=>({"&":"&amp;","<":"&lt;",">":"&gt;"}[m])); }
  function who(){ 
    const n = '${sessionScope.authUser != null ? fn:escapeXml(sessionScope.authUser.fullName) : ""}';
    return n && n.trim() ? n : 'Khách';
  }

  let ws;
  function connect(){
    if (ws && ws.readyState === 1) ws.close();
    box.innerHTML = ''; // clear view mỗi lần đổi kênh

    const proto = location.protocol === 'https:' ? 'wss' : 'ws';
    ws = new WebSocket(proto + '://' + location.host + '${ctx}/ws/community?channel=' + encodeURIComponent(channel));

    ws.onmessage = (ev)=>{
      try{
        const obj = JSON.parse(ev.data);
        if (obj.type === 'system'){
          pushSys(obj.text);
        } else if (obj.type === 'msg'){
          pushMsg(obj.sender || 'Ẩn danh', obj.text || '', obj.ts, (obj.sender||'') === who());
        }
      }catch(e){}
    };
    ws.onopen = ()=> pushSys('Đã kết nối kênh #' + channel);
    ws.onclose = ()=> pushSys('Đã ngắt kết nối.');
  }

  function pushSys(text){
    const d = document.createElement('div');
    d.className = 'meta';
    d.textContent = '• ' + text;
    box.appendChild(d); box.scrollTop = box.scrollHeight;
  }
  function pushMsg(sender, text, ts, isMe){
    const wrap = document.createElement('div');
    wrap.className = 'msg' + (isMe ? ' me' : '');
    wrap.innerHTML = '<div class="avatar">'+esc(sender.charAt(0).toUpperCase())+'</div>'
      + '<div class="bubble"><div><strong>'+esc(sender)+'</strong>'
      + ' <span class="meta">'+(ts? new Date(ts).toLocaleTimeString():'')+'</span></div>'
      + '<div>'+esc(text)+'</div></div>';
    box.appendChild(wrap); box.scrollTop = box.scrollHeight;
  }

  if (form){
    form.addEventListener('submit', (e)=>{
      e.preventDefault();
      const val = input.value.trim(); if (!val || !ws || ws.readyState!==1) return;
      const payload = {type:'msg', channel, sender: who(), text: val};
      ws.send(JSON.stringify(payload));
      input.value=''; input.focus();
    });
  }
  if (document.getElementById('chatBox')) connect();
})();
</script>
