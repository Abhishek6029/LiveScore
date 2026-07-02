<%@page contentType="text/html" pageEncoding="UTF-8" isELIgnored="true"%>
<%@page import="jakarta.servlet.http.HttpSession"%>
<%@page import="org.apache.hc.client5.http.impl.classic.*"%>
<%@page import="org.apache.hc.client5.http.classic.methods.HttpGet"%>
<%@page import="org.apache.hc.core5.http.io.entity.EntityUtils"%>
<%@page import="org.json.*"%>
<%
    HttpSession hs = request.getSession(false);
    if (hs == null || hs.getAttribute("naam") == null) {
        response.sendRedirect("index.html");
        return;
    }
    String userName = (String) hs.getAttribute("naam");

    // Fetch live scores
    String apiUrl = "https://api.cricapi.com/v1/currentMatches?apikey=e12ced0b-a2d2-45d2-8368-701c447213bc&offset=0";
    JSONArray matchData = new JSONArray();
    String fetchError = null;

    try (CloseableHttpClient client = HttpClients.createDefault()) {
        HttpGet req = new HttpGet(apiUrl);
        String resp = client.execute(req, r -> EntityUtils.toString(r.getEntity()));
        JSONObject json = new JSONObject(resp);
        if (json.has("data")) {
            matchData = json.getJSONArray("data");
        }
    } catch (Exception e) {
        fetchError = e.getMessage();
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>CricketScore – Live Scores</title>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Barlow+Condensed:wght@700;800&display=swap" rel="stylesheet">
<style>
  *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

  :root {
    --green:  #00C853; --green-d: #00A845;
    --dark:   #0A0F1E; --surface: #111827; --card: #1A2235;
    --border: rgba(255,255,255,0.08);
    --muted:  #6B7280; --text: #F9FAFB; --sub: #9CA3AF;
    --red: #EF4444; --amber: #F59E0B; --blue: #3B82F6;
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

  .main { max-width: 1100px; margin: 0 auto; padding: 36px 24px; }

  /* ── Page header ── */
  .page-header {
    display: flex; align-items: center; justify-content: space-between;
    margin-bottom: 28px; flex-wrap: wrap; gap: 12px;
  }

  .page-title {
    display: flex; align-items: center; gap: 10px;
    font-size: 24px; font-weight: 700;
  }

  .live-badge {
    display: inline-flex; align-items: center; gap: 6px;
    background: rgba(239,68,68,.12); border: 1px solid rgba(239,68,68,.3);
    border-radius: 20px; padding: 4px 12px;
    font-size: 12px; font-weight: 600; color: var(--red);
    text-transform: uppercase; letter-spacing: .8px;
  }
  .live-dot { width: 7px; height: 7px; background: var(--red); border-radius: 50%; animation: pulse 1.5s ease-in-out infinite; }
  @keyframes pulse { 0% { opacity:1; } 50% { opacity:.4; } 100% { opacity:1; } }

  .refresh-btn {
    display: flex; align-items: center; gap: 6px;
    padding: 8px 16px; background: rgba(255,255,255,.05);
    border: 1px solid var(--border); border-radius: 8px;
    color: var(--sub); font-size: 14px; font-weight: 500;
    cursor: pointer; font-family: 'Inter', sans-serif;
    text-decoration: none; transition: all .2s;
  }
  .refresh-btn:hover { background: rgba(255,255,255,.08); color: var(--text); }

  /* ── Filter tabs ── */
  .tabs { display: flex; gap: 8px; margin-bottom: 24px; flex-wrap: wrap; }
  .tab {
    padding: 8px 18px; border-radius: 20px; font-size: 14px; font-weight: 600;
    cursor: pointer; border: 1px solid var(--border); background: transparent;
    color: var(--sub); font-family: 'Inter', sans-serif; transition: all .2s;
  }
  .tab:hover { border-color: rgba(0,200,83,.3); color: var(--text); }
  .tab.active { background: var(--green); color: #000; border-color: var(--green); }

  /* ── Match grid ── */
  .matches-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(340px, 1fr));
    gap: 18px;
  }

  .match-card {
    background: var(--card);
    border: 1px solid var(--border);
    border-radius: 18px;
    overflow: hidden;
    transition: border-color .2s, transform .2s;
  }
  .match-card:hover { border-color: rgba(0,200,83,.25); transform: translateY(-3px); }
  .match-card.live-card { border-color: rgba(239,68,68,.2); }
  .match-card.live-card:hover { border-color: rgba(239,68,68,.4); }

  .card-top {
    padding: 16px 20px 14px;
    border-bottom: 1px solid var(--border);
    display: flex; align-items: flex-start; justify-content: space-between; gap: 10px;
  }

  .match-name { font-size: 15px; font-weight: 600; line-height: 1.4; flex: 1; }

  .status-pill {
    display: inline-flex; align-items: center; gap: 5px;
    font-size: 11px; font-weight: 600; padding: 3px 9px; border-radius: 20px;
    white-space: nowrap; flex-shrink: 0;
  }
  .pill-live     { background: rgba(239,68,68,.14); color: #EF4444; border: 1px solid rgba(239,68,68,.3); }
  .pill-result   { background: rgba(107,114,128,.1); color: #9CA3AF; border: 1px solid rgba(107,114,128,.2); }
  .pill-upcoming { background: rgba(59,130,246,.12); color: #3B82F6; border: 1px solid rgba(59,130,246,.25); }

  .card-body { padding: 16px 20px 20px; }

  .status-text {
    font-size: 13px; color: var(--sub); margin-bottom: 14px;
    padding: 8px 12px; background: rgba(255,255,255,.03);
    border-radius: 8px; line-height: 1.5; border: 1px solid var(--border);
  }

  .innings-table { width: 100%; border-collapse: collapse; }
  .innings-table th {
    font-size: 11px; font-weight: 600; color: var(--muted);
    text-transform: uppercase; letter-spacing: .5px;
    padding: 0 0 8px; text-align: left;
  }
  .innings-table th:last-child { text-align: right; }
  .innings-table td {
    padding: 8px 0; border-top: 1px solid var(--border);
    font-size: 14px;
  }
  .innings-table td:first-child { color: var(--sub); }
  .innings-table td:last-child { text-align: right; }
  .score-val { font-weight: 700; color: var(--text); }
  .over-val { font-size: 12px; color: var(--muted); margin-left: 4px; }

  .no-scores { font-size: 13px; color: var(--muted); font-style: italic; }

  /* ── Empty / error ── */
  .empty-state {
    grid-column: 1/-1;
    text-align: center; padding: 60px 20px;
    background: var(--card); border: 1px solid var(--border); border-radius: 16px;
  }
  .empty-state .icon { font-size: 48px; margin-bottom: 16px; }
  .empty-state h3 { font-size: 18px; font-weight: 600; margin-bottom: 8px; }
  .empty-state p { font-size: 14px; color: var(--sub); }

  @media (max-width: 600px) {
    .main { padding: 20px 16px; }
    nav { padding: 0 16px; }
    .matches-grid { grid-template-columns: 1fr; }
    .page-header { flex-direction: column; align-items: flex-start; }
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
    <a href="Profile" class="nav-btn nav-btn-ghost">👤 Profile</a>
    <a href="logout.html" class="nav-btn nav-btn-ghost">Sign Out</a>
  </div>
</nav>

<div class="main">
  <div class="page-header">
    <div class="page-title">
      📡 Live Scores
      <% if (fetchError == null && matchData.length() > 0) { %>
        <span class="live-badge"><span class="live-dot"></span> Live</span>
      <% } %>
    </div>
    <a href="LiveScoreServlet" class="refresh-btn">🔄 Refresh</a>
  </div>

  <div class="tabs">
    <button class="tab active" onclick="filterCards('all', this)">All Matches</button>
    <button class="tab" onclick="filterCards('live', this)">🔴 Live</button>
    <button class="tab" onclick="filterCards('result', this)">✅ Completed</button>
    <button class="tab" onclick="filterCards('upcoming', this)">🕐 Upcoming</button>
  </div>

  <div class="matches-grid" id="grid">
    <% if (fetchError != null) { %>
      <div class="empty-state">
        <div class="icon">⚠️</div>
        <h3>Couldn't fetch scores</h3>
        <p style="color:#EF4444"><%= fetchError %></p>
      </div>
    <% } else if (matchData.length() == 0) { %>
      <div class="empty-state">
        <div class="icon">🏏</div>
        <h3>No live matches right now</h3>
        <p>Check back soon for live scores.</p>
      </div>
    <% } else {
        for (int i = 0; i < matchData.length(); i++) {
            JSONObject match = matchData.getJSONObject(i);
            String name   = match.optString("name", "Unknown Match");
            String status = match.optString("status", "");

            boolean isLive     = status.toLowerCase().contains("live") || status.toLowerCase().contains("progress");
            boolean isResult   = status.toLowerCase().contains("result") || status.toLowerCase().contains("won") || status.toLowerCase().contains("match over");
            String cardClass   = isLive ? "live-card" : "";
            String pillClass   = isLive ? "pill-live" : (isResult ? "pill-result" : "pill-upcoming");
            String pillLabel   = isLive ? "🔴 Live" : (isResult ? "✅ Result" : "🕐 Upcoming");
            String dataFilter  = isLive ? "live" : (isResult ? "result" : "upcoming");
    %>
      <div class="match-card <%= cardClass %>" data-type="<%= dataFilter %>">
        <div class="card-top">
          <div class="match-name"><%= name %></div>
          <span class="status-pill <%= pillClass %>"><%= pillLabel %></span>
        </div>
        <div class="card-body">
          <% if (!status.isEmpty()) { %>
            <div class="status-text"><%= status %></div>
          <% } %>

          <% if (match.has("score")) {
              JSONArray scores = match.getJSONArray("score");
              if (scores.length() > 0) { %>
            <table class="innings-table">
              <tr>
                <th>Innings</th>
                <th style="text-align:right">Score</th>
              </tr>
              <% for (int j = 0; j < scores.length(); j++) {
                  JSONObject s = scores.getJSONObject(j);
                  String inning = s.optString("inning", "Inning " + (j+1));
                  String r = s.optString("r", "0");
                  String w = s.optString("w", "0");
                  String o = s.optString("o", "0");
              %>
              <tr>
                <td><%= inning %></td>
                <td><span class="score-val"><%= r %>/<%= w %></span><span class="over-val">(<%= o %> ov)</span></td>
              </tr>
              <% } %>
            </table>
          <% } else { %>
            <p class="no-scores">Scorecard not available yet</p>
          <% } } else { %>
            <p class="no-scores">Scorecard not available yet</p>
          <% } %>
        </div>
      </div>
    <% } } %>
  </div>
</div>

<script>
  function filterCards(type, btn) {
    document.querySelectorAll('.tab').forEach(t => t.classList.remove('active'));
    btn.classList.add('active');

    document.querySelectorAll('.match-card').forEach(card => {
      if (type === 'all' || card.dataset.type === type) {
        card.style.display = '';
      } else {
        card.style.display = 'none';
      }
    });
  }
</script>
</body>
</html>
