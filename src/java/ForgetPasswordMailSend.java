import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(urlPatterns = {"/ForgetPasswordMailSend"})
public class ForgetPasswordMailSend extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        String to = request.getParameter("mail");
        boolean sent = false;
        String errorMsg = "";

        try {
            String msg = "Click the link below to reset your CricketScore password:\n\n"
                       + "http://localhost:8081/LiveScore/Forget?mailll=" + to + "\n\n"
                       + "If you did not request this, ignore this email.";
            Mailer.send(to, "CricketScore – Password Reset Link", msg);
            sent = true;
        } catch (Exception e) {
            errorMsg = e.getMessage();
        }

        out.println("<!DOCTYPE html><html lang='en'><head>");
        out.println("<meta charset='UTF-8'/><meta name='viewport' content='width=device-width,initial-scale=1'/>");
        out.println("<title>CricketScore – Reset Link Sent</title>");
        out.println("<link href='https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&family=Barlow+Condensed:wght@800&display=swap' rel='stylesheet'>");
        out.println("<style>*{box-sizing:border-box;margin:0;padding:0}:root{--green:#00C853;--dark:#0A0F1E;--card:#111827;--border:rgba(255,255,255,0.08);--text:#F9FAFB;--sub:#9CA3AF;--red:#EF4444;}body{min-height:100vh;font-family:'Inter',sans-serif;background:var(--dark);display:flex;align-items:center;justify-content:center;padding:24px;}.card{background:var(--card);border:1px solid var(--border);border-radius:20px;padding:44px 40px;width:100%;max-width:420px;text-align:center;box-shadow:0 32px 64px rgba(0,0,0,.5);}.brand{display:flex;align-items:center;justify-content:center;gap:10px;margin-bottom:36px;}.brand-icon{width:40px;height:40px;background:var(--green);border-radius:10px;display:grid;place-items:center;font-size:20px;}.brand-name{font-family:'Barlow Condensed',sans-serif;font-size:22px;font-weight:800;color:var(--text);}.brand-name span{color:var(--green);}.icon{font-size:48px;margin-bottom:16px;}h1{font-size:22px;font-weight:700;color:var(--text);margin-bottom:8px;}p{font-size:14px;color:var(--sub);margin-bottom:28px;line-height:1.6;}.email-chip{display:inline-block;background:rgba(0,200,83,.1);border:1px solid rgba(0,200,83,.25);border-radius:8px;padding:6px 14px;font-size:14px;font-weight:600;color:var(--green);margin-bottom:20px;}.btn{display:block;padding:13px;border-radius:10px;font-weight:700;font-size:15px;text-decoration:none;transition:background .2s;}.btn-green{background:var(--green);color:#000;}.btn-green:hover{background:#00A845;}.btn-ghost{background:rgba(255,255,255,.05);color:var(--sub);border:1px solid var(--border);margin-top:10px;}.btn-ghost:hover{background:rgba(255,255,255,.08);color:var(--text);}</style></head><body><div class='card'>");
        out.println("<div class='brand'><div class='brand-icon'>🏏</div><div class='brand-name'>Cricket<span>Score</span></div></div>");

        if (sent) {
            out.println("<div class='icon'>📧</div>");
            out.println("<h1>Check your inbox</h1>");
            out.println("<p>We've sent a password reset link to:</p>");
            out.println("<div class='email-chip'>" + to + "</div>");
            out.println("<p>Click the link in the email to set your new password. It may take a minute to arrive.</p>");
            out.println("<a href='index.html' class='btn btn-green'>Back to Sign In</a>");
        } else {
            out.println("<div class='icon'>❌</div>");
            out.println("<h1>Could not send email</h1>");
            out.println("<p>There was a problem sending the reset link.<br><small style='color:#6B7280'>" + errorMsg + "</small></p>");
            out.println("<a href='forget.html' class='btn btn-green'>Try Again</a>");
            out.println("<a href='index.html' class='btn btn-ghost'>Back to Sign In</a>");
        }

        out.println("</div></body></html>");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException { processRequest(request, response); }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException { processRequest(request, response); }
}
