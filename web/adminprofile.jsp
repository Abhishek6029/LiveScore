<%@page contentType="text/html" pageEncoding="UTF-8" isELIgnored="true"%>
<%@page import="jakarta.servlet.http.HttpSession"%>
<%
    HttpSession hs = request.getSession(false);
    if (hs == null) {
        response.sendRedirect("adminlogin.html");
        return;
    }
    String adminName = (String) hs.getAttribute("adminName");
    if (adminName == null) adminName = "Admin";
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>CricketScore - Admin Dashboard</title>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Barlow+Condensed:wght@700;800&display=swap" rel="stylesheet">
<style>
  *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

  :root {
    --amber:  #F59E0B;
    --amber-d:#D97706;
    --dark:   #0A0F1E;
    --surface:#111827;
    --card:   #1A2235;
    --border: rgba(255,255,255,0.08);
    --muted:  #6B7280;
    --text:   #F9FAFB;
    --sub:    #9CA3AF;
    --green:  #00C853;
    --red:    #EF4444;
    --blue:   #3B82F6;
  }

  body { min-height:100vh; font-family:'Inter',sans-serif; background:var(--dark); color:var(--text); }

  nav {
    background:var(--surface);
    border-bottom:1px solid var(--border);
    padding:0 24px; height:64px;
    display:flex; align-items:center; justify-content:space-between;
    position:sticky; top:0; z-index:100;
  }

  .brand { display:flex; align-items:center; gap:10px; text-decoration:none; }
  .brand-icon { width:36px; height:36px; background:var(--amber); border-radius:8px; display:grid; place-items:center; font-size:18px; }
  .brand-name { font-family:'Barlow Condensed',sans-serif; font-size:20px; font-weight:800; color:var(--text); }
  .brand-name span { color:var(--amber); }

  .badge {
    display:inline-flex; align-items:center; gap:5px;
    background:rgba(245,158,11,.12); border:1px solid rgba(245,158,11,.3);
    border-radius:20px; padding:3px 10px;
    font-size:11px; font-weight:600; color:var(--amber);
    text-transform:uppercase; letter-spacing:.8px;
  }

  .nav-right { display:flex; align-items:center; gap:8px; }
  .nav-btn { padding:8px 16px; border-radius:8px; font-size:14px; font-weight:600; cursor:pointer; font-family:'Inter',sans-serif; text-decoration:none; transition:all .2s; border:none; }
  .nav-btn-ghost { background:rgba(255,255,255,.05); color:var(--sub); border:1px solid var(--border); }
  .nav-btn-ghost:hover { background:rgba(255,255,255,.08); color:var(--text); }

  .main { max-width:1100px; margin:0 auto; padding:36px 24px; }

  .hero {
    background:linear-gradient(135deg,#1a1200 0%,#0A0F1E 60%);
    border:1px solid rgba(245,158,11,.15);
    border-radius:20px; padding:36px 40px; margin-bottom:32px;
    position:relative; overflow:hidden;
  }
  .hero h1 { font-size:26px; font-weight:700; margin-bottom:6px; }
  .hero h1 span { color:var(--amber); }
  .hero p { color:var(--sub); font-size:15px; }

  .stats-grid {
    display:grid;
    grid-template-columns:repeat(auto-fill,minmax(200px,1fr));
    gap:14px; margin-bottom:32px;
  }
  .stat-card { background:var(--card); border:1px solid var(--border); border-radius:14px; padding:20px 22px; }
  .stat-label { font-size:12px; color:var(--sub); text-transform:uppercase; letter-spacing:.5px; font-weight:500; margin-bottom:8px; }
  .stat-value { font-size:28px; font-weight:700; color:var(--text); }
  .stat-sub { font-size:12px; color:var(--sub); margin-top:4px; }

  .section-title {
    font-size:16px; font-weight:700; color:var(--sub);
    text-transform:uppercase; letter-spacing:.6px; margin-bottom:14px;
  }

  .actions-grid {
    display:grid;
    grid-template-columns:repeat(auto-fill,minmax(240px,1fr));
    gap:14px; margin-bottom:32px;
  }

  .action-card {
    background:var(--card); border:1px solid var(--border);
    border-radius:14px; padding:22px;
    text-decoration:none; display:flex; align-items:flex-start; gap:14px;
    transition:border-color .2s, transform .2s;
  }
  .action-card:hover { border-color:rgba(245,158,11,.35); transform:translateY(-2px); }

  .action-icon {
    width:44px; height:44px;
    background:rgba(245,158,11,.1); border-radius:10px;
    display:grid; place-items:center; font-size:20px; flex-shrink:0;
  }
  .action-label { font-size:15px; font-weight:600; color:var(--text); margin-bottom:4px; }
  .action-desc { font-size:13px; color:var(--sub); line-height:1.5; }

  .action-card.green .action-icon { background:rgba(0,200,83,.1); }
  .action-card.red .action-icon   { background:rgba(239,68,68,.1); }
  .action-card.red:hover { border-color:rgba(239,68,68,.3); }
  .action-card.red .action-label  { color:#EF4444; }

  .live-link {
    background:var(--card); border:1px solid rgba(0,200,83,.2);
    border-radius:14px; padding:20px 24px;
    display:flex; align-items:center; justify-content:space-between;
    text-decoration:none; transition:border-color .2s;
  }
  .live-link:hover { border-color:rgba(0,200,83,.4); }
  .live-link-left { display:flex; align-items:center; gap:12px; }
  .live-dot { width:10px; height:10px; background:var(--red); border-radius:50%; animation:pulse 1.5s ease-in-out infinite; }
  @keyframes pulse { 0%{opacity:1} 50%{opacity:.3} 100%{opacity:1} }
  .live-link-text { font-size:15px; font-weight:600; color:var(--text); }
  .live-link-sub  { font-size:13px; color:var(--sub); margin-top:2px; }
  .live-link-arrow { font-size:20px; color:var(--green); }

  @media(max-width:600px) {
    .main { padding:20px 16px; }
    nav { padding:0 16px; }
    .hero { padding:24px 20px; }
    .hero h1 { font-size:20px; }
  }
</style>
</head>
<body>

<nav>
  <a href="AdminHome" class="brand">
    <div class="brand-icon">&#9881;</div>
    <div class="brand-name">Cricket<span>Score</span></div>
  </a>
  <div class="nav-right">
    <span class="badge">Admin</span>
    <a href="adminlogout.html" class="nav-btn nav-btn-ghost" style="margin-left:8px;">Sign Out</a>
  </div>
</nav>

<div class="main">

  <div class="hero">
    <h1>Welcome, <span><%= adminName %></span></h1>
    <p>Manage the CricketScore platform from this panel.</p>
  </div>

  <div class="stats-grid">
    <div class="stat-card">
      <div class="stat-label">Panel Status</div>
      <div class="stat-value" style="color:var(--green)">Active</div>
      <div class="stat-sub">All systems online</div>
    </div>
    <div class="stat-card">
      <div class="stat-label">Live API</div>
      <div class="stat-value" style="color:var(--amber)">CricAPI</div>
      <div class="stat-sub">cricapi.com v1</div>
    </div>
    <div class="stat-card">
      <div class="stat-label">Session</div>
      <div class="stat-value" style="color:var(--blue)">Secure</div>
      <div class="stat-sub">Admin session active</div>
    </div>
  </div>

  <div class="section-title">Quick Actions</div>

  <div class="actions-grid">

    <a href="LiveScoreServlet" class="action-card green">
      <div class="action-icon">&#128225;</div>
      <div>
        <div class="action-label">Live Scores</div>
        <div class="action-desc">View the live cricket score feed.</div>
      </div>
    </a>

    <a href="adminforget.html" class="action-card">
      <div class="action-icon">&#128273;</div>
      <div>
        <div class="action-label">Reset Password</div>
        <div class="action-desc">Send a password reset link to admin email.</div>
      </div>
    </a>

    <a href="adminlogout.html" class="action-card red">
      <div class="action-icon">&#128682;</div>
      <div>
        <div class="action-label">Sign Out</div>
        <div class="action-desc">End the current admin session securely.</div>
      </div>
    </a>

  </div>

  <a href="LiveScoreServlet" class="live-link">
    <div class="live-link-left">
      <div class="live-dot"></div>
      <div>
        <div class="live-link-text">Live Match Feed</div>
        <div class="live-link-sub">Real-time scores from all ongoing matches</div>
      </div>
    </div>
    <div class="live-link-arrow">&#8594;</div>
  </a>

</div>
</body>
</html>
