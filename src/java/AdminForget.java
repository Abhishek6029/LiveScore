import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(urlPatterns = {"/AdminForget"})
public class AdminForget extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        String email = "";
        try {
            email = request.getParameter("mailll");
            if (email == null) email = "";
        } catch (Exception e) { email = ""; }

        out.println("<!DOCTYPE html><html lang='en'><head>");
        out.println("<meta charset='UTF-8'/><meta name='viewport' content='width=device-width,initial-scale=1'/>");
        out.println("<title>CricketScore – Admin Reset Password</title>");
        out.println("<link href='https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Barlow+Condensed:wght@700;800&display=swap' rel='stylesheet'>");
        out.println("<style>");
        out.println("*{box-sizing:border-box;margin:0;padding:0}");
        out.println(":root{--amber:#F59E0B;--amber-d:#D97706;--dark:#0A0F1E;--card:#111827;--border:rgba(255,255,255,0.08);--text:#F9FAFB;--sub:#9CA3AF;--red:#EF4444;--muted:#6B7280;}");
        out.println("body{min-height:100vh;font-family:'Inter',sans-serif;background:var(--dark);display:flex;align-items:center;justify-content:center;padding:24px;position:relative;overflow:hidden;}");
        out.println("body::before{content:'';position:fixed;top:-150px;left:-150px;width:500px;height:500px;border-radius:50%;background:radial-gradient(circle,rgba(245,158,11,.15) 0%,transparent 70%);pointer-events:none;}");
        out.println("body::after{content:'';position:fixed;bottom:-150px;right:-150px;width:400px;height:400px;border-radius:50%;background:radial-gradient(circle,rgba(245,158,11,.08) 0%,transparent 70%);pointer-events:none;}");
        out.println(".card{background:var(--card);border:1px solid var(--border);border-radius:20px;padding:44px 40px;width:100%;max-width:420px;position:relative;z-index:1;box-shadow:0 32px 64px rgba(0,0,0,.5);}");
        out.println(".brand{display:flex;align-items:center;gap:10px;margin-bottom:24px;}.brand-icon{width:40px;height:40px;background:var(--amber);border-radius:10px;display:grid;place-items:center;font-size:20px;}.brand-name{font-family:'Barlow Condensed',sans-serif;font-size:22px;font-weight:800;color:var(--text);}.brand-name span{color:var(--amber);}");
        out.println(".badge{display:inline-flex;align-items:center;gap:6px;background:rgba(245,158,11,.12);border:1px solid rgba(245,158,11,.3);border-radius:20px;padding:4px 12px;font-size:12px;font-weight:600;color:var(--amber);text-transform:uppercase;letter-spacing:.8px;margin-bottom:20px;}");
        out.println(".icon-wrap{width:56px;height:56px;background:rgba(245,158,11,.12);border:1px solid rgba(245,158,11,.25);border-radius:16px;display:grid;place-items:center;font-size:26px;margin-bottom:20px;}");
        out.println("h1{font-size:26px;font-weight:700;color:var(--text);margin-bottom:8px;}");
        out.println(".sub{font-size:14px;color:var(--sub);margin-bottom:32px;line-height:1.6;}");
        out.println(".field{margin-bottom:18px;}");
        out.println("label{display:block;font-size:13px;font-weight:500;color:var(--sub);margin-bottom:7px;text-transform:uppercase;letter-spacing:.6px;}");
        out.println(".input-wrap{position:relative;}");
        out.println("input{width:100%;padding:13px 16px;background:rgba(255,255,255,0.05);border:1px solid var(--border);border-radius:10px;font-size:15px;color:var(--text);font-family:'Inter',sans-serif;transition:border-color .2s,box-shadow .2s;outline:none;}");
        out.println("input:focus{border-color:var(--amber);box-shadow:0 0 0 3px rgba(245,158,11,.15);}");
        out.println("input[readonly]{opacity:.6;cursor:not-allowed;}");
        out.println("input::placeholder{color:#4B5563;}");
        out.println(".eye-btn{position:absolute;right:14px;top:50%;transform:translateY(-50%);background:none;border:none;color:var(--muted);cursor:pointer;font-size:18px;}");
        out.println(".strength-bar{height:3px;border-radius:2px;margin-top:6px;background:var(--border);overflow:hidden;}");
        out.println(".strength-fill{height:100%;width:0;transition:width .3s,background .3s;border-radius:2px;}");
        out.println(".hint{font-size:12px;color:var(--muted);margin-top:4px;min-height:16px;}");
        out.println(".btn-primary{width:100%;padding:14px;background:var(--amber);border:none;border-radius:10px;color:#000;font-weight:700;font-size:16px;cursor:pointer;transition:background .2s,transform .1s;margin-top:8px;font-family:'Inter',sans-serif;}");
        out.println(".btn-primary:hover{background:var(--amber-d);}.btn-primary:active{transform:scale(.98);}");
        out.println(".divider{height:1px;background:var(--border);margin:24px 0;}");
        out.println(".back{text-align:center;font-size:14px;color:var(--sub);}.back a{color:var(--amber);text-decoration:none;font-weight:600;}");
        out.println("</style></head><body><div class='card'>");
        out.println("<div class='brand'><div class='brand-icon'>⚙️</div><div class='brand-name'>Cricket<span>Score</span></div></div>");
        out.println("<div class='badge'>🔐 Admin Portal</div>");
        out.println("<div class='icon-wrap'>🔒</div>");
        out.println("<h1>Set new password</h1>");
        out.println("<p class='sub'>Choose a strong new admin password.</p>");
        out.println("<form action='AdminUpdatePassword' method='post' onsubmit='return valid()'>");
        out.println("<div class='field'><label>Admin Email</label><input type='email' name='mail' value='" + email + "' readonly /></div>");
        out.println("<div class='field'><label>New Password</label><div class='input-wrap'><input type='password' id='pwd1' name='pwd' placeholder='Min. 8 characters' required oninput='checkStrength(this.value)'/><button type='button' class='eye-btn' onclick='togglePwd(\"pwd1\",this)'>👁</button></div><div class='strength-bar'><div class='strength-fill' id='sbar'></div></div><div class='hint' id='shint'></div></div>");
        out.println("<div class='field'><label>Confirm Password</label><div class='input-wrap'><input type='password' id='pwd2' placeholder='Re-enter new password' required /><button type='button' class='eye-btn' onclick='togglePwd(\"pwd2\",this)'>👁</button></div><div class='hint' id='matchhint' style='color:var(--red)'></div></div>");
        out.println("<button type='submit' class='btn-primary'>Update Password</button></form>");
        out.println("<div class='divider'></div><p class='back'><a href='adminlogin.html'>← Back to Admin Login</a></p>");
        out.println("</div>");
        out.println("<script>");
        out.println("function togglePwd(id,btn){const i=document.getElementById(id);i.type=i.type==='password'?'text':'password';btn.textContent=i.type==='password'?'👁':'🙈';}");
        out.println("function checkStrength(v){const b=document.getElementById('sbar'),h=document.getElementById('shint');let s=0;if(v.length>=8)s++;if(/[A-Z]/.test(v))s++;if(/[0-9]/.test(v))s++;if(/[^A-Za-z0-9]/.test(v))s++;const m=[{w:'0%',c:'transparent',t:''},{w:'25%',c:'#EF4444',t:'Weak'},{w:'50%',c:'#F59E0B',t:'Fair'},{w:'75%',c:'#3B82F6',t:'Good'},{w:'100%',c:'#00C853',t:'Strong'}];b.style.width=m[s].w;b.style.background=m[s].c;h.textContent=m[s].t;h.style.color=m[s].c;}");
        out.println("function valid(){const p1=document.getElementById('pwd1').value,p2=document.getElementById('pwd2').value,h=document.getElementById('matchhint');if(p1!==p2){h.textContent='Passwords do not match';return false;}h.textContent='';return true;}");
        out.println("</script></body></html>");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException { processRequest(request, response); }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException { processRequest(request, response); }
}
