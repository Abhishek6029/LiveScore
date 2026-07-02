import jakarta.servlet.RequestDispatcher;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.*;

@WebServlet(urlPatterns = {"/Register"})
public class Register extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        String name   = request.getParameter("n");
        String email  = request.getParameter("mail");
        String mobile = request.getParameter("mob");
        String pwd    = request.getParameter("pwd");

        boolean success = false;
        String errorMsg = "";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection cn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/cricket", "root", "new_password");

            PreparedStatement ps = cn.prepareStatement(
                "INSERT INTO team (name, Mail_id, mobile, password) VALUES (?,?,?,?)");
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, mobile);
            ps.setString(4, pwd);
            ps.execute();
            cn.close();
            success = true;
        } catch (SQLIntegrityConstraintViolationException e) {
            errorMsg = "An account with this email already exists.";
        } catch (Exception ex) {
            errorMsg = "Registration failed: " + ex.getMessage();
        }

        PrintWriter out = response.getWriter();
        out.println("<!DOCTYPE html><html lang='en'><head>");
        out.println("<meta charset='UTF-8'/><meta name='viewport' content='width=device-width,initial-scale=1'/>");
        out.println("<title>CricketScore – Registration</title>");
        out.println("<link href='https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&family=Barlow+Condensed:wght@800&display=swap' rel='stylesheet'>");
        out.println("<style>*{box-sizing:border-box;margin:0;padding:0}:root{--green:#00C853;--dark:#0A0F1E;--card:#111827;--border:rgba(255,255,255,0.08);--text:#F9FAFB;--sub:#9CA3AF;--red:#EF4444;}body{min-height:100vh;font-family:'Inter',sans-serif;background:var(--dark);display:flex;align-items:center;justify-content:center;padding:24px;}.card{background:var(--card);border:1px solid var(--border);border-radius:20px;padding:44px 40px;width:100%;max-width:420px;text-align:center;box-shadow:0 32px 64px rgba(0,0,0,.5);}.brand{display:flex;align-items:center;justify-content:center;gap:10px;margin-bottom:36px;}.brand-icon{width:40px;height:40px;background:var(--green);border-radius:10px;display:grid;place-items:center;font-size:20px;}.brand-name{font-family:'Barlow Condensed',sans-serif;font-size:22px;font-weight:800;color:var(--text);}.brand-name span{color:var(--green);}.icon{font-size:48px;margin-bottom:16px;}h1{font-size:22px;font-weight:700;color:var(--text);margin-bottom:8px;}p{font-size:14px;color:var(--sub);margin-bottom:28px;line-height:1.6;}.btn{display:block;padding:13px;border-radius:10px;font-weight:700;font-size:15px;text-decoration:none;transition:background .2s;}.btn-green{background:var(--green);color:#000;}.btn-green:hover{background:#00A845;}.btn-ghost{background:rgba(255,255,255,.05);color:var(--sub);border:1px solid var(--border);margin-top:10px;}.btn-ghost:hover{background:rgba(255,255,255,.08);color:var(--text);}</style></head><body><div class='card'>");
        out.println("<div class='brand'><div class='brand-icon'>🏏</div><div class='brand-name'>Cricket<span>Score</span></div></div>");

        if (success) {
            out.println("<div class='icon'>🎉</div>");
            out.println("<h1>Welcome aboard!</h1>");
            out.println("<p>Your account has been created successfully.<br>Sign in to start following live cricket scores.</p>");
            out.println("<a href='index.html' class='btn btn-green'>Sign In Now</a>");
        } else {
            out.println("<div class='icon'>❌</div>");
            out.println("<h1>Registration Failed</h1>");
            out.println("<p>" + errorMsg + "</p>");
            out.println("<a href='register.html' class='btn btn-green'>Try Again</a>");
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
