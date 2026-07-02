import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import org.apache.hc.client5.http.impl.classic.CloseableHttpClient;
import org.apache.hc.client5.http.classic.methods.HttpGet;
import org.apache.hc.client5.http.impl.classic.HttpClients;
import org.apache.hc.core5.http.io.entity.EntityUtils;

import org.json.*;

@WebServlet("/LiveScoreServlet")
public class LiveScoreServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Session check
        HttpSession hs = req.getSession(false);
        if (hs == null || hs.getAttribute("naam") == null) {
            resp.sendRedirect("index.html");
            return;
        }

        String userName = (String) hs.getAttribute("naam");

        resp.setContentType("text/html;charset=UTF-8");
        PrintWriter out = resp.getWriter();

        String apiUrl = "https://api.cricapi.com/v1/currentMatches?apikey=e12ced0b-a2d2-45d2-8368-701c447213bc&offset=0";

        // Fetch data
        JSONArray matchData = new JSONArray();
        String fetchError = null;

        try (CloseableHttpClient client = HttpClients.createDefault()) {
            HttpGet request = new HttpGet(apiUrl);
            String response = client.execute(request, httpResponse ->
                    EntityUtils.toString(httpResponse.getEntity())
            );
            JSONObject json = new JSONObject(response);
            if (json.has("data")) {
                matchData = json.getJSONArray("data");
            }
        } catch (Exception e) {
            fetchError = e.getMessage();
        }

        // ── HTML OUTPUT ──
        out.println("<!DOCTYPE html>");
        out.println("<html lang='en'><head>");
        out.println("<meta charset='UTF-8'/>");
        out.println("<meta name='viewport' content='width=device-width,initial-scale=1'/>");
        out.println("<title>LiveScore - Live Scores</title>");
        out.println("<link href='https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Barlow+Condensed:wght@700;800&display=swap' rel='stylesheet'>");
        out.println("<style>");
        out.println("*,*::before,*::after{box-sizing:border-box;margin:0;padding:0}");
        out.println(":root{--green:#00C853;--green-d:#00A845;--dark:#0A0F1E;--surface:#111827;--card:#1A2235;--border:rgba(255,255,255,0.08);--muted:#6B7280;--text:#F9FAFB;--sub:#9CA3AF;--red:#EF4444;--amber:#F59E0B;--blue:#3B82F6;}");
        out.println("body{min-height:100vh;font-family:'Inter',sans-serif;background:var(--dark);color:var(--text);}");
        out.println("nav{background:var(--surface);border-bottom:1px solid var(--border);padding:0 24px;height:64px;display:flex;align-items:center;justify-content:space-between;position:sticky;top:0;z-index:100;}");
        out.println(".brand{display:flex;align-items:center;gap:10px;text-decoration:none;}");
        out.println(".brand-icon{width:36px;height:36px;background:var(--green);border-radius:8px;display:grid;place-items:center;font-size:18px;}");
        out.println(".brand-name{font-family:'Barlow Condensed',sans-serif;font-size:20px;font-weight:800;color:var(--text);}");
        out.println(".brand-name span{color:var(--green);}");
        out.println(".nav-right{display:flex;align-items:center;gap:8px;}");
        out.println(".nav-btn{padding:8px 16px;border-radius:8px;font-size:14px;font-weight:600;cursor:pointer;font-family:'Inter',sans-serif;text-decoration:none;transition:all .2s;border:none;}");
        out.println(".nav-ghost{background:rgba(255,255,255,.05);color:var(--sub);border:1px solid var(--border);}");
        out.println(".nav-ghost:hover{background:rgba(255,255,255,.08);color:var(--text);}");
        out.println(".main{max-width:1100px;margin:0 auto;padding:32px 24px;}");
        out.println(".page-header{display:flex;align-items:center;justify-content:space-between;margin-bottom:24px;flex-wrap:wrap;gap:12px;}");
        out.println(".page-title{font-size:22px;font-weight:700;display:flex;align-items:center;gap:10px;}");
        out.println(".live-badge{display:inline-flex;align-items:center;gap:6px;background:rgba(239,68,68,.12);border:1px solid rgba(239,68,68,.3);border-radius:20px;padding:4px 12px;font-size:12px;font-weight:600;color:#EF4444;text-transform:uppercase;letter-spacing:.8px;}");
        out.println(".live-dot{width:7px;height:7px;background:#EF4444;border-radius:50%;animation:pulse 1.5s ease-in-out infinite;}");
        out.println("@keyframes pulse{0%{opacity:1}50%{opacity:.3}100%{opacity:1}}");
        out.println(".tabs{display:flex;gap:8px;margin-bottom:24px;flex-wrap:wrap;}");
        out.println(".tab{padding:8px 18px;border-radius:20px;font-size:14px;font-weight:600;cursor:pointer;border:1px solid var(--border);background:transparent;color:var(--sub);font-family:'Inter',sans-serif;transition:all .2s;}");
        out.println(".tab:hover{border-color:rgba(0,200,83,.3);color:var(--text);}");
        out.println(".tab.active{background:var(--green);color:#000;border-color:var(--green);}");
        out.println(".grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(340px,1fr));gap:18px;}");
        out.println(".match-card{background:var(--card);border:1px solid var(--border);border-radius:18px;overflow:hidden;transition:border-color .2s,transform .2s;}");
        out.println(".match-card:hover{border-color:rgba(0,200,83,.25);transform:translateY(-3px);}");
        out.println(".match-card.live-card{border-color:rgba(239,68,68,.2);}");
        out.println(".card-top{padding:16px 20px 14px;border-bottom:1px solid var(--border);display:flex;align-items:flex-start;justify-content:space-between;gap:10px;}");
        out.println(".match-name{font-size:15px;font-weight:600;line-height:1.4;flex:1;}");
        out.println(".pill{display:inline-flex;align-items:center;gap:5px;font-size:11px;font-weight:600;padding:3px 9px;border-radius:20px;white-space:nowrap;flex-shrink:0;}");
        out.println(".pill-live{background:rgba(239,68,68,.14);color:#EF4444;border:1px solid rgba(239,68,68,.3);}");
        out.println(".pill-result{background:rgba(107,114,128,.1);color:#9CA3AF;border:1px solid rgba(107,114,128,.2);}");
        out.println(".pill-upcoming{background:rgba(59,130,246,.12);color:#3B82F6;border:1px solid rgba(59,130,246,.25);}");
        out.println(".card-body{padding:16px 20px 20px;}");
        out.println(".status-text{font-size:13px;color:var(--sub);margin-bottom:14px;padding:8px 12px;background:rgba(255,255,255,.03);border-radius:8px;line-height:1.5;border:1px solid var(--border);}");
        out.println(".inn-table{width:100%;border-collapse:collapse;}");
        out.println(".inn-table th{font-size:11px;font-weight:600;color:var(--muted);text-transform:uppercase;letter-spacing:.5px;padding:0 0 8px;text-align:left;}");
        out.println(".inn-table th:last-child{text-align:right;}");
        out.println(".inn-table td{padding:8px 0;border-top:1px solid var(--border);font-size:14px;}");
        out.println(".inn-table td:first-child{color:var(--sub);}");
        out.println(".inn-table td:last-child{text-align:right;}");
        out.println(".score-val{font-weight:700;color:var(--text);}");
        out.println(".over-val{font-size:12px;color:var(--muted);margin-left:4px;}");
        out.println(".no-score{font-size:13px;color:var(--muted);font-style:italic;}");
        out.println(".empty{grid-column:1/-1;text-align:center;padding:60px 20px;background:var(--card);border:1px solid var(--border);border-radius:16px;}");
        out.println(".empty .icon{font-size:48px;margin-bottom:16px;}");
        out.println(".empty h3{font-size:18px;font-weight:600;margin-bottom:8px;}");
        out.println(".empty p{font-size:14px;color:var(--sub);}");
        out.println("@media(max-width:600px){.main{padding:20px 16px;}nav{padding:0 16px;}.grid{grid-template-columns:1fr;}}");
        out.println("</style></head><body>");

        // ── NAVBAR ──
        out.println("<nav>");
        out.println("  <a href='Home' class='brand'>");
        out.println("    <div class='brand-icon'>&#127955;</div>");
        out.println("    <div class='brand-name'>Live<span>Score</span></div>");
        out.println("  </a>");
        out.println("  <div class='nav-right'>");
        out.println("    <a href='Home' class='nav-btn nav-ghost'>Home</a>");
        out.println("    <a href='Profile' class='nav-btn nav-ghost'>Profile</a>");
        out.println("    <a href='logout.html' class='nav-btn nav-ghost'>Sign Out</a>");
        out.println("  </div>");
        out.println("</nav>");

        // ── MAIN ──
        out.println("<div class='main'>");
        out.println("  <div class='page-header'>");
        out.println("    <div class='page-title'>");
        out.println("      Live Scores");
        if (fetchError == null && matchData.length() > 0) {
            out.println("      <span class='live-badge'><span class='live-dot'></span> Live</span>");
        }
        out.println("    </div>");
        out.println("    <a href='LiveScoreServlet' class='nav-btn nav-ghost'>&#8635; Refresh</a>");
        out.println("  </div>");

        // ── TABS ──
        out.println("  <div class='tabs'>");
        out.println("    <button class='tab active' onclick='filter(\"all\",this)'>All Matches</button>");
        out.println("    <button class='tab' onclick='filter(\"live\",this)'>&#128308; Live</button>");
        out.println("    <button class='tab' onclick='filter(\"result\",this)'>&#9989; Completed</button>");
        out.println("    <button class='tab' onclick='filter(\"upcoming\",this)'>&#128336; Upcoming</button>");
        out.println("  </div>");

        // ── MATCH CARDS ──
        out.println("  <div class='grid' id='grid'>");

        if (fetchError != null) {
            out.println("    <div class='empty'><div class='icon'>&#9888;</div><h3>Could not fetch scores</h3><p style='color:#EF4444'>" + fetchError + "</p></div>");
        } else if (matchData.length() == 0) {
            out.println("    <div class='empty'><div class='icon'>&#127955;</div><h3>No matches right now</h3><p>Check back soon for live scores.</p></div>");
        } else {
            for (int i = 0; i < matchData.length(); i++) {
                JSONObject match = matchData.getJSONObject(i);
                String name   = match.optString("name", "Unknown Match");
                String status = match.optString("status", "");

                boolean isLive   = status.toLowerCase().contains("live") || status.toLowerCase().contains("progress");
                boolean isResult = status.toLowerCase().contains("result") || status.toLowerCase().contains("won") || status.toLowerCase().contains("match over");

                String cardClass  = isLive ? "match-card live-card" : "match-card";
                String pillClass  = isLive ? "pill pill-live" : (isResult ? "pill pill-result" : "pill pill-upcoming");
                String pillLabel  = isLive ? "&#128308; Live" : (isResult ? "&#9989; Result" : "&#128336; Upcoming");
                String dataType   = isLive ? "live" : (isResult ? "result" : "upcoming");

                out.println("    <div class='" + cardClass + "' data-type='" + dataType + "'>");
                out.println("      <div class='card-top'>");
                out.println("        <div class='match-name'>" + name + "</div>");
                out.println("        <span class='" + pillClass + "'>" + pillLabel + "</span>");
                out.println("      </div>");
                out.println("      <div class='card-body'>");

                if (!status.isEmpty()) {
                    out.println("        <div class='status-text'>" + status + "</div>");
                }

                if (match.has("score")) {
                    JSONArray scores = match.getJSONArray("score");
                    if (scores.length() > 0) {
                        out.println("        <table class='inn-table'>");
                        out.println("          <tr><th>Innings</th><th>Score</th></tr>");
                        for (int j = 0; j < scores.length(); j++) {
                            JSONObject s = scores.getJSONObject(j);
                            String inning = s.optString("inning", "Inning " + (j + 1));
                            String r = s.optString("r", "0");
                            String w = s.optString("w", "0");
                            String o = s.optString("o", "0");
                            out.println("          <tr>");
                            out.println("            <td>" + inning + "</td>");
                            out.println("            <td><span class='score-val'>" + r + "/" + w + "</span><span class='over-val'>(" + o + " ov)</span></td>");
                            out.println("          </tr>");
                        }
                        out.println("        </table>");
                    } else {
                        out.println("        <p class='no-score'>Scorecard not available yet</p>");
                    }
                } else {
                    out.println("        <p class='no-score'>Scorecard not available yet</p>");
                }

                out.println("      </div></div>");
            }
        }

        out.println("  </div>"); // grid
        out.println("</div>"); // main

        // ── JS ──
        out.println("<script>");
        out.println("function filter(type, btn) {");
        out.println("  document.querySelectorAll('.tab').forEach(function(t){t.classList.remove('active');});");
        out.println("  btn.classList.add('active');");
        out.println("  document.querySelectorAll('.match-card').forEach(function(c){");
        out.println("    c.style.display = (type==='all' || c.dataset.type===type) ? '' : 'none';");
        out.println("  });");
        out.println("}");
        out.println("</script>");
        out.println("</body></html>");

        out.close();
    }
}
