import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

@WebServlet(urlPatterns = {"/AdminUpdatePassword"})
public class AdminUpdatePassword extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        String email = request.getParameter("mail");
        String pwd   = request.getParameter("pwd");

        boolean success = false;
        String errorMsg = "";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection cn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/cricket", "root", "new_password");

            PreparedStatement ps = cn.prepareStatement(
                "UPDATE admin SET password = ? WHERE Mail_id = ?");
            ps.setString(1, pwd);
            ps.setString(2, email);
            int rows = ps.executeUpdate();
            cn.close();

            success = (rows > 0);
            if (!success) errorMsg = "No admin account found for that email.";

        } catch (Exception ex) {
            errorMsg = "Database error: " + ex.getMessage();
        }

        PrintWriter out = response.getWriter();
        out.println("<!DOCTYPE html><html lang='en'><head>");
        out.println("<meta charset='UTF-8'/><meta name='viewport' content='width=device-width,initial-scale=1'/>");
        out.println("<title>CricketScore – Admin Password Updated</title>");
        out.println("<link href='https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&family=Barlow+Condensed:wght@800&display=swap' rel='stylesheet'>");
        out.println("<style>");
        out.println("*{box-sizing:border-box;margin:0;padding:0}");
        out.println(":root{--amber:#F59E0B;--dark:#0A0F1E;--card:#111827;--border:rgba(255,255,255,0.08);--text:#F9FAFB;--sub:#9CA3AF;--red:#EF4444;}");
        out.println("body{min-height:100vh;font-family:'Inter',sans-serif;background:var(--dark);display:flex;align-items:center;justify-content:center;padding:24px;}");
        out.println(".card{background:var(--card);border:1px solid var(--border);border-radius:20px;padding:44px 40px;width:100%;max-width:400px;text-align:center;box-shadow:0 32px 64px rgba(0,0,0,.5);}");
        out.println(".brand{display:flex;align-items:center;justify-content:center;gap:10px;margin-bottom:28px;}");
        out.println(".brand-icon{width:40px;height:40px;background:var(--amber);border-radius:10px;display:grid;place-items:center;font-size:20px;}");
        out.println(".brand-name{font-family:'Barlow Condensed',sans-serif;font-size:22px;font-weight:800;color:var(--text);}");
        out.println(".brand-name span{color:var(--amber);}");
        out.println(".badge{display:inline-flex;align-items:center;gap:5px;background:rgba(245,158,11,.12);border:1px solid rgba(245,158,11,.3);border-radius:20px;padding:3px 10px;font-size:11px;font-weight:600;color:var(--amber);text-transform:uppercase;letter-spacing:.8px;margin-bottom:20px;}");
        out.println(".icon{font-size:48px;margin-bottom:16px;}");
        out.println("h1{font-size:22px;font-weight:700;color:var(--text);margin-bottom:8px;}");
        out.println("p{font-size:14px;color:var(--sub);margin-bottom:28px;line-height:1.6;}");
        out.println(".btn{display:block;padding:13px;border-radius:10px;font-weight:700;font-size:15px;text-decoration:none;transition:background .2s;}");
        out.println(".btn-amber{background:var(--amber);color:#000;}.btn-amber:hover{background:#D97706;}");
        out.println(".btn-red{background:rgba(239,68,68,.12);color:var(--red);border:1px solid rgba(239,68,68,.3);}.btn-red:hover{background:rgba(239,68,68,.2);}");
        out.println("</style></head><body><div class='card'>");
        out.println("<div class='brand'><div class='brand-icon'>⚙️</div><div class='brand-name'>Cricket<span>Score</span></div></div>");
        out.println("<div class='badge'>🔐 Admin Portal</div>");

        if (success) {
            out.println("<div class='icon'>✅</div>");
            out.println("<h1>Password Updated!</h1>");
            out.println("<p>Admin password changed successfully.<br>Sign in with your new credentials.</p>");
            out.println("<a href='adminlogin.html' class='btn btn-amber'>Sign In Now</a>");
        } else {
            out.println("<div class='icon'>❌</div>");
            out.println("<h1>Update Failed</h1>");
            out.println("<p>" + errorMsg + "</p>");
            out.println("<a href='adminforget.html' class='btn btn-red'>Try Again</a>");
        }

        out.println("</div></body></html>");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Admin update password servlet";
    }
}
