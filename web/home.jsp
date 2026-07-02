<%@page contentType="text/html" pageEncoding="UTF-8" isELIgnored="true"%>
<%@page import="jakarta.servlet.http.HttpSession"%>
<%
    HttpSession hs = request.getSession(false);
    if (hs == null || hs.getAttribute("naam") == null) {
        response.sendRedirect("index.html");
        return;
    }
    String userName = (String) hs.getAttribute("naam");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>LiveScore - Home</title>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Barlow+Condensed:wght@700;800&display=swap" rel="stylesheet">
<style>
  *, *::before, *::after { box-sizing:border-box; margin:0; padding:0; }
  :root {
    --green:#00C853; --green-d:#00A845;
    --dark:#0A0F1E; --surface:#111827; --card:#1A2235;
    --border:rgba(255,255,255,0.08);
    --muted:#6B7280; --text:#F9FAFB; --sub:#9CA3AF;
    --red:#EF4444; --amber:#F59E0B; --blue:#3B82F6;
  }
  body { min-height:100vh; font-family:'Inter',sans-serif; background:var(--dark); color:var(--text); }

  /* NAV */
  nav {
    background:var(--surface); border-bottom:1px solid var(--border);
    padding:0 24px; height:64px;
    display:flex; align-items:center; justify-content:space-between;
    position:sticky; top:0; z-index:100;
  }
  .brand { display:flex; align-items:center; gap:12px; text-decoration:none; }
  .brand-icon { width:40px; height:40px; background:var(--green); border-radius:10px; display:flex; align-items:center; justify-content:center; box-shadow:0 4px 12px rgba(0,200,83,.4); flex-shrink:0; }
  .brand-name { font-family:'Barlow Condensed',sans-serif; font-size:22px; font-weight:800; color:var(--text); }
  .brand-name span { color:var(--green); }
  .nav-right { display:flex; align-items:center; gap:8px; }
  .nav-greeting { font-size:14px; color:var(--sub); margin-right:8px; }
  .nav-greeting strong { color:var(--text); }
  .nav-btn { padding:8px 16px; border-radius:8px; font-size:14px; font-weight:600; cursor:pointer; font-family:'Inter',sans-serif; text-decoration:none; transition:all .2s; border:none; }
  .nav-ghost { background:rgba(255,255,255,.05); color:var(--sub); border:1px solid var(--border); }
  .nav-ghost:hover { background:rgba(255,255,255,.08); color:var(--text); }
  .nav-green { background:var(--green); color:#000; }
  .nav-green:hover { background:var(--green-d); }

  /* MAIN */
  .main { max-width:1200px; margin:0 auto; padding:32px 24px; }

  /* HERO */
  .hero { background:linear-gradient(135deg,#0d1f14 0%,#0A0F1E 60%); border:1px solid rgba(0,200,83,.15); border-radius:20px; padding:36px 40px; margin-bottom:28px; }
  .hero h1 { font-size:28px; font-weight:700; margin-bottom:6px; }
  .hero h1 span { color:var(--green); }
  .hero p { color:var(--sub); font-size:15px; }
  .hero-actions { display:flex; gap:12px; margin-top:20px; flex-wrap:wrap; }
  .btn-primary { padding:11px 22px; background:var(--green); border:none; border-radius:10px; color:#000; font-weight:700; font-size:15px; cursor:pointer; font-family:'Inter',sans-serif; text-decoration:none; transition:background .2s; display:inline-block; }
  .btn-primary:hover { background:var(--green-d); }
  .btn-outline { padding:11px 22px; background:rgba(255,255,255,.08); border:1px solid var(--border); border-radius:10px; color:var(--text); font-weight:700; font-size:15px; text-decoration:none; display:inline-block; }

  /* STATS */
  .stats-row { display:grid; grid-template-columns:repeat(3,1fr); gap:14px; margin-bottom:28px; }
  .stat-card { background:var(--card); border:1px solid var(--border); border-radius:14px; padding:18px 20px; display:flex; align-items:center; gap:14px; }
  .stat-icon { font-size:26px; flex-shrink:0; }
  .stat-label { font-size:12px; color:var(--sub); font-weight:500; text-transform:uppercase; letter-spacing:.5px; }
  .stat-value { font-size:22px; font-weight:700; color:var(--text); margin-top:2px; }

  /* SECTION HEADER */
  .section-header { display:flex; align-items:center; justify-content:space-between; margin-bottom:16px; }
  .section-title { font-size:18px; font-weight:700; color:var(--text); display:flex; align-items:center; gap:8px; }
  .live-dot { width:8px; height:8px; background:var(--red); border-radius:50%; animation:blink 1.5s ease-in-out infinite; }
  @keyframes blink { 0%{opacity:1} 50%{opacity:.3} 100%{opacity:1} }

  /* TABLE */
  .matches-table-wrap {
    background:var(--card);
    border:1px solid var(--border);
    border-radius:16px;
    overflow:hidden;
  }

  table.matches-table {
    width:100%;
    border-collapse:collapse;
  }

  table.matches-table thead tr {
    background:rgba(255,255,255,.04);
    border-bottom:1px solid var(--border);
  }

  table.matches-table thead th {
    padding:14px 20px;
    font-size:12px;
    font-weight:600;
    color:var(--sub);
    text-transform:uppercase;
    letter-spacing:.6px;
    text-align:left;
  }

  table.matches-table thead th:nth-child(2),
  table.matches-table thead th:nth-child(3),
  table.matches-table thead th:nth-child(4) {
    text-align:center;
  }

  table.matches-table tbody tr {
    border-bottom:1px solid var(--border);
    transition:background .2s;
  }
  table.matches-table tbody tr:last-child { border-bottom:none; }
  table.matches-table tbody tr:hover { background:rgba(255,255,255,.03); }

  table.matches-table tbody td {
    padding:16px 20px;
    font-size:14px;
    color:var(--text);
    vertical-align:middle;
  }

  /* Match name cell */
  .match-name-cell { font-weight:600; color:var(--text); line-height:1.4; max-width:280px; }
  .match-type { font-size:12px; color:var(--sub); margin-top:3px; font-weight:400; }

  /* Status pill */
  .td-center { text-align:center; }
  .pill { display:inline-flex; align-items:center; gap:4px; font-size:11px; font-weight:600; padding:4px 10px; border-radius:20px; white-space:nowrap; }
  .pill-live { background:rgba(239,68,68,.14); color:#EF4444; border:1px solid rgba(239,68,68,.3); }
  .pill-result { background:rgba(0,200,83,.1); color:#00C853; border:1px solid rgba(0,200,83,.25); }
  .pill-upcoming { background:rgba(59,130,246,.12); color:#3B82F6; border:1px solid rgba(59,130,246,.25); }

  /* Score cell */
  .score-cell { text-align:center; }
  .score-line { font-size:13px; font-weight:700; color:var(--text); white-space:nowrap; }
  .score-overs { font-size:11px; color:var(--sub); margin-top:2px; }
  .score-team { font-size:11px; color:var(--sub); margin-bottom:1px; }

  /* Result cell */
  .result-cell { font-size:13px; color:var(--sub); max-width:200px; line-height:1.5; text-align:center; }

  /* Empty / loading */
  .table-empty { text-align:center; padding:60px 20px; }
  .table-empty h3 { font-size:16px; font-weight:600; color:var(--text); margin-bottom:6px; }
  .table-empty p { font-size:14px; color:var(--sub); }
  .spinner { width:36px; height:36px; border:3px solid var(--border); border-top-color:var(--green); border-radius:50%; animation:spin .8s linear infinite; margin:0 auto 14px; }
  @keyframes spin { to { transform:rotate(360deg); } }

  @media(max-width:768px) {
    .stats-row { grid-template-columns:1fr; }
    .hero { padding:24px 20px; }
    .main { padding:20px 16px; }
    nav { padding:0 16px; }
    .nav-greeting { display:none; }
    table.matches-table thead th:nth-child(4),
    table.matches-table tbody td:nth-child(4) { display:none; }
  }
</style>
</head>
<body>

<nav>
  <a href="Home" class="brand">
    <div class="brand-icon"><svg width="22" height="22" viewBox="0 0 28 28" fill="none" xmlns="http://www.w3.org/2000/svg">
        <rect x="4" y="3" width="8" height="18" rx="3" fill="white"/>
        <rect x="6.5" y="20" width="3" height="6" rx="1.5" fill="white"/>
        <circle cx="20" cy="20" r="5" fill="white" opacity="0.85"/>
        <path d="M17.5 18 Q20 20 17.5 22" stroke="#00C853" stroke-width="1" fill="none"/>
        <path d="M22.5 18 Q20 20 22.5 22" stroke="#00C853" stroke-width="1" fill="none"/>
      </svg></div>
    <div class="brand-name">Live<span>Score</span></div>
  </a>
  <div class="nav-right">
    <span class="nav-greeting">Hey, <strong><%= userName %></strong></span>
    <a href="Profile" class="nav-btn nav-ghost">Profile</a>
    <a href="LiveScoreServlet" class="nav-btn nav-green">Live Scores</a>
    <a href="logout.html" class="nav-btn nav-ghost">Sign Out</a>
  </div>
</nav>

<div class="main">

  <div class="hero">
    <h1>Welcome back, <span><%= userName %></span></h1>
    <p>Follow live cricket matches, check scores, and stay updated in real time.</p>
    <div class="hero-actions">
      <a href="LiveScoreServlet" class="btn-primary">Live Scores</a>
      <a href="Profile" class="btn-outline">My Profile</a>
    </div>
  </div>

  <div class="stats-row">
    <div class="stat-card">
      <div class="stat-icon">&#127942;</div>
      <div><div class="stat-label">Matches Today</div><div class="stat-value" id="matchCount">-</div></div>
    </div>
    <div class="stat-card">
      <div class="stat-icon">&#128308;</div>
      <div><div class="stat-label">Live Now</div><div class="stat-value" id="liveCount">-</div></div>
    </div>
    <div class="stat-card">
      <div class="stat-icon">&#9989;</div>
      <div><div class="stat-label">Completed</div><div class="stat-value" id="doneCount">-</div></div>
    </div>
  </div>

  <div class="section-header">
    <div class="section-title">
      <div class="live-dot"></div>
      Live &amp; Recent Matches
    </div>
    <a href="LiveScoreServlet" style="color:var(--green);font-size:14px;font-weight:600;text-decoration:none;">See full view</a>
  </div>

  <div class="matches-table-wrap">
    <div id="tableContainer">
      <div class="table-empty">
        <div class="spinner"></div>
        <p style="color:var(--sub);font-size:14px;">Fetching live scores...</p>
      </div>
    </div>
  </div>

</div>

<script>
function loadScores() {
  var xhr = new XMLHttpRequest();
  xhr.open('GET', 'LiveScoreServlet', true);
  xhr.onload = function() {
    if (xhr.status === 200) {
      parseAndRender(xhr.responseText);
    } else {
      showError();
    }
  };
  xhr.onerror = function() { showError(); };
  xhr.send();
}

function showError() {
  document.getElementById('tableContainer').innerHTML =
    '<div class="table-empty"><h3>Could not load scores</h3><p>Please <a href="LiveScoreServlet" style="color:var(--green)">view directly</a>.</p></div>';
}

function parseAndRender(html) {
  var parser = new DOMParser();
  var doc = parser.parseFromString(html, 'text/html');
  var cards = doc.querySelectorAll('.match-card');
  var container = document.getElementById('tableContainer');

  if (!cards || cards.length === 0) {
    container.innerHTML = '<div class="table-empty"><h3>No matches right now</h3><p>Check back soon for live scores.</p></div>';
    updateStats(0, 0, 0);
    return;
  }

  var total = 0, live = 0, done = 0;

  var tableHtml = '<table class="matches-table">';
  tableHtml += '<thead><tr>';
  tableHtml += '<th>Match</th>';
  tableHtml += '<th style="text-align:center">Status</th>';
  tableHtml += '<th style="text-align:center">Team 1 Score</th>';
  tableHtml += '<th style="text-align:center">Team 2 Score</th>';
  tableHtml += '<th style="text-align:center">Result</th>';
  tableHtml += '</tr></thead><tbody>';

  for (var i = 0; i < cards.length; i++) {
    var card = cards[i];
    total++;

    var dataType = card.getAttribute('data-type') || 'upcoming';
    if (dataType === 'live') live++;
    if (dataType === 'result') done++;

    // Match name
    var nameEl = card.querySelector('.match-name');
    var matchName = nameEl ? nameEl.textContent.trim() : 'Unknown Match';

    // Trim name to remove series info - keep first 2 parts
    var nameParts = matchName.split(',');
    var shortName = nameParts[0] ? nameParts[0].trim() : matchName;
    var matchType = nameParts[1] ? nameParts[1].trim() : '';

    // Status pill
    var pillClass = 'pill-upcoming';
    var pillLabel = '&#128336; Upcoming';
    if (dataType === 'live') { pillClass = 'pill-live'; pillLabel = '&#128308; Live'; }
    else if (dataType === 'result') { pillClass = 'pill-result'; pillLabel = '&#9989; Result'; }

    // Innings/scores
    var inningRows = card.querySelectorAll('.inning-row');
    var score1 = '-', score2 = '-', team1 = '', team2 = '';

    if (inningRows.length >= 1) {
      var nameEl1 = inningRows[0].querySelector('.inning-name');
      var scoreEl1 = inningRows[0].querySelector('.inning-score');
      team1 = nameEl1 ? nameEl1.textContent.trim() : '';
      score1 = scoreEl1 ? scoreEl1.textContent.trim() : '-';
    }
    if (inningRows.length >= 2) {
      var nameEl2 = inningRows[1].querySelector('.inning-name');
      var scoreEl2 = inningRows[1].querySelector('.inning-score');
      team2 = nameEl2 ? nameEl2.textContent.trim() : '';
      score2 = scoreEl2 ? scoreEl2.textContent.trim() : '-';
    }

    // Result/status text
    var statusEl = card.querySelector('.status-text, div[style*="font-size:13px"]');
    var resultText = statusEl ? statusEl.textContent.trim() : '-';

    tableHtml += '<tr>';

    // Match name
    tableHtml += '<td>';
    tableHtml += '<div class="match-name-cell">' + shortName + '</div>';
    if (matchType) tableHtml += '<div class="match-type">' + matchType + '</div>';
    tableHtml += '</td>';

    // Status
    tableHtml += '<td class="td-center"><span class="pill ' + pillClass + '">' + pillLabel + '</span></td>';

    // Score 1
    tableHtml += '<td class="score-cell">';
    if (team1) tableHtml += '<div class="score-team">' + team1 + '</div>';
    tableHtml += '<div class="score-line">' + score1 + '</div>';
    tableHtml += '</td>';

    // Score 2
    tableHtml += '<td class="score-cell">';
    if (team2) tableHtml += '<div class="score-team">' + team2 + '</div>';
    tableHtml += '<div class="score-line">' + score2 + '</div>';
    tableHtml += '</td>';

    // Result
    tableHtml += '<td class="result-cell">' + (resultText !== '-' ? resultText : '-') + '</td>';

    tableHtml += '</tr>';
  }

  tableHtml += '</tbody></table>';
  container.innerHTML = tableHtml;
  updateStats(total, live, done);
}

function updateStats(total, live, done) {
  document.getElementById('matchCount').textContent = total || '0';
  document.getElementById('liveCount').textContent  = live  || '0';
  document.getElementById('doneCount').textContent  = done  || '0';
}

loadScores();
</script>
</body>
</html>