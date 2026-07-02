<%@page contentType="text/html" pageEncoding="UTF-8" isELIgnored="true"%>
<%@page import="jakarta.servlet.http.HttpSession"%>
<%@page import="java.sql.*"%>
<%
    HttpSession hs = request.getSession(false);
    if (hs == null || hs.getAttribute("naam") == null) {
        response.sendRedirect("index.html");
        return;
    }
    String userName = (String) hs.getAttribute("naam");

    // Fetch full user details from DB
    String userEmail = "";
    String userMobile = "";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/cricket", "root", "new_password");
        PreparedStatement ps = cn.prepareStatement("SELECT * FROM team WHERE name = ?");
        ps.setString(1, userName);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            userEmail  = rs.getString("Mail_id");
            userMobile = rs.getString("mobile");
        }
        cn.close();
    } catch (Exception e) {
        // silently continue
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>CricketScore – Profile</title>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Barlow+Condensed:wght@700;800&display=swap" rel="stylesheet">
<style>
  *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

  :root {
    --green:  #00C853; --green-d: #00A845;
    --dark:   #0A0F1E; --surface: #111827; --card: #1A2235;
    --border: rgba(255,255,255,0.08);
    --muted:  #6B7280; --text: #F9FAFB; --sub: #9CA3AF;
    --red: #EF4444;
  }

  body { min-height: 100vh; font-family: 'Inter', sans-serif; background: var(--dark); color: var(--text); }

  nav {
    background: var(--surface); border-bottom: 1px solid var(--border);
    padding: 0 24px; height: 64px;
    display: flex; align-items: center; justify-content: space-between;
    position: sticky; top: 0; z-index: 100;
  }

  .brand { display: flex; align-items: center; gap: 10px; text-decoration: none; }
  .brand-icon { width: 36px; height: 36px; background: var(--green); border-radius: 8px; display: grid; place-items: center; font-size: 18px; }
  .brand-name { font-family: 'Barlow Condensed', sans-serif; font-size: 20px; font-weight: 800; color: var(--text); }
  .brand-name span { color: var(--green); }

  .nav-right { display: flex; align-items: center; gap: 8px; }
  .nav-btn { padding: 8px 16px; border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; font-family: 'Inter', sans-serif; text-decoration: none; transition: all .2s; border: none; }
  .nav-btn-ghost { background: rgba(255,255,255,.05); color: var(--sub); border: 1px solid var(--border); }
  .nav-btn-ghost:hover { background: rgba(255,255,255,.08); color: var(--text); }

  .main { max-width: 760px; margin: 0 auto; padding: 40px 24px; }

  /* ── Profile header ── */
  .profile-header {
    background: var(--card);
    border: 1px solid var(--border);
    border-radius: 20px;
    padding: 36px 40px;
    display: flex; align-items: center; gap: 28px;
    margin-bottom: 24px;
  }

  .avatar-circle {
    width: 80px; height: 80px;
    background: linear-gradient(135deg, var(--green), #00A845);
    border-radius: 50%;
    display: grid; place-items: center;
    font-size: 32px;
    flex-shrink: 0;
    box-shadow: 0 0 0 4px rgba(0,200,83,.2);
  }

  .profile-info h2 { font-size: 24px; font-weight: 700; margin-bottom: 4px; }
  .profile-info p { font-size: 14px; color: var(--sub); }

  /* ── Details card ── */
  .details-card {
    background: var(--card);
    border: 1px solid var(--border);
    border-radius: 16px;
    overflow: hidden;
    margin-bottom: 24px;
  }

  .details-header {
    padding: 18px 24px;
    border-bottom: 1px solid var(--border);
    font-size: 14px; font-weight: 600; color: var(--sub);
    text-transform: uppercase; letter-spacing: .6px;
  }

  .detail-row {
    display: flex; align-items: center; justify-content: space-between;
    padding: 18px 24px;
    border-bottom: 1px solid var(--border);
  }
  .detail-row:last-child { border-bottom: none; }

  .detail-left { display: flex; align-items: center; gap: 12px; }
  .detail-icon { font-size: 18px; }
  .detail-label { font-size: 14px; color: var(--sub); }
  .detail-value { font-size: 15px; font-weight: 600; color: var(--text); margin-top: 2px; }
  .detail-right .badge-verified {
    font-size: 12px; padding: 3px 10px;
    background: rgba(0,200,83,.12); color: var(--green);
    border: 1px solid rgba(0,200,83,.25); border-radius: 20px;
    font-weight: 600;
  }

  /* ── Action buttons ── */
  .actions-grid {
    display: grid; grid-template-columns: 1fr 1fr; gap: 14px;
  }

  .action-card {
    background: var(--card);
    border: 1px solid var(--border);
    border-radius: 14px;
    padding: 20px;
    text-decoration: none;
    display: flex; align-items: center; gap: 14px;
    transition: border-color .2s, transform .2s;
    cursor: pointer;
  }
  .action-card:hover { border-color: rgba(0,200,83,.3); transform: translateY(-2px); }

  .action-icon { font-size: 26px; }
  .action-label { font-size: 15px; font-weight: 600; color: var(--text); }
  .action-desc { font-size: 13px; color: var(--sub); margin-top: 2px; }

  .action-card.danger:hover { border-color: rgba(239,68,68,.3); }
  .action-card.danger .action-label { color: #EF4444; }

  @media (max-width: 600px) {
    .profile-header { flex-direction: column; text-align: center; padding: 24px 20px; }
    .actions-grid { grid-template-columns: 1fr; }
    .main { padding: 20px 16px; }
    nav { padding: 0 16px; }
  }
</style>
</head>
<body>

<nav>
  <a href="Home" class="brand">
    <div class="brand-icon">🏏</div>
    <div class="brand-name">Cricket<span>Score</span></div>
  </a>
  <div class="nav-right">
    <a href="Home" class="nav-btn nav-btn-ghost">🏠 Home</a>
    <a href="LiveScoreServlet" class="nav-btn nav-btn-ghost">📡 Live Scores</a>
    <a href="logout.html" class="nav-btn nav-btn-ghost">Sign Out</a>
  </div>
</nav>

<div class="main">

  <div class="profile-header">
    <div class="avatar-circle">🏏</div>
    <div class="profile-info">
      <h2><%= userName %></h2>
      <p>CricketScore member</p>
    </div>
  </div>

  <div class="details-card">
    <div class="details-header">Account Details</div>

    <div class="detail-row">
      <div class="detail-left">
        <div class="detail-icon">👤</div>
        <div>
          <div class="detail-label">Full Name</div>
          <div class="detail-value"><%= userName %></div>
        </div>
      </div>
    </div>

    <div class="detail-row">
      <div class="detail-left">
        <div class="detail-icon">📧</div>
        <div>
          <div class="detail-label">Email Address</div>
          <div class="detail-value"><%= userEmail.isEmpty() ? "—" : userEmail %></div>
        </div>
      </div>
      <div class="detail-right">
        <span class="badge-verified">✓ Verified</span>
      </div>
    </div>

    <div class="detail-row">
      <div class="detail-left">
        <div class="detail-icon">📱</div>
        <div>
          <div class="detail-label">Mobile Number</div>
          <div class="detail-value"><%= userMobile.isEmpty() ? "—" : userMobile %></div>
        </div>
      </div>
    </div>
  </div>

  <div class="actions-grid">
    <a href="LiveScoreServlet" class="action-card">
      <div class="action-icon">📡</div>
      <div>
        <div class="action-label">Live Scores</div>
        <div class="action-desc">Watch matches in real time</div>
      </div>
    </a>

    <a href="forget.html" class="action-card">
      <div class="action-icon">🔑</div>
      <div>
        <div class="action-label">Change Password</div>
        <div class="action-desc">Update your credentials</div>
      </div>
    </a>

    <a href="Home" class="action-card">
      <div class="action-icon">🏠</div>
      <div>
        <div class="action-label">Dashboard</div>
        <div class="action-desc">Back to home</div>
      </div>
    </a>

    <a href="logout.html" class="action-card danger">
      <div class="action-icon">🚪</div>
      <div>
        <div class="action-label">Sign Out</div>
        <div class="action-desc">End your session</div>
      </div>
    </a>
  </div>

</div>
</body>
</html>
