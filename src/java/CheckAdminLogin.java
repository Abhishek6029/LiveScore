import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(urlPatterns = {"/CheckAdminLogin"})
public class CheckAdminLogin extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        String email    = request.getParameter("mail");
        String password = request.getParameter("pwd");

        // Hardcoded admin credentials (replace with DB lookup for production)
        String adminEmail    = "vaibhav9893125@gmail.com";
        String adminPassword = "123";
        String adminName     = "Admin";

        if (adminEmail.equals(email) && adminPassword.equals(password)) {
            HttpSession hs = request.getSession(true);
            hs.setAttribute("adminName", adminName);
            response.sendRedirect("AdminHome");
        } else {
            // Show a styled error page
            PrintWriter out = response.getWriter();
            out.println("<!DOCTYPE html><html lang='en'><head>");
            out.println("<meta charset='UTF-8'/><meta name='viewport' content='width=device-width,initial-scale=1'/>");
            out.println("<title>CricketScore – Login Failed</title>");
            out.println("<link href='https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&family=Barlow+Condensed:wght@800&display=swap' rel='stylesheet'>");
            out.println("<style>");
            out.println("*{box-sizing:border-box;margin:0;padding:0}");
            out.println(":root{--amber:#F59E0B;--dark:#0A0F1E;--card:#111827;--border:rgba(255,255,255,0.08);--text:#F9FAFB;--sub:#9CA3AF;}");
            out.println("body{min-height:100vh;font-family:'Inter',sans-serif;background:var(--dark);display:flex;align-items:center;justify-content:center;padding:24px;}");
            out.println(".card{background:var(--card);border:1px solid var(--border);border-radius:20px;padding:44px 40px;width:100%;max-width:400px;text-align:center;box-shadow:0 32px 64px rgba(0,0,0,.5);}");
            out.println(".icon{font-size:48px;margin-bottom:16px;}");
            out.println("h1{font-size:22px;font-weight:700;color:var(--text);margin-bottom:8px;}");
            out.println("p{font-size:14px;color:var(--sub);margin-bottom:28px;line-height:1.6;}");
            out.println(".btn{display:block;padding:13px;background:var(--amber);border-radius:10px;color:#000;font-weight:700;font-size:15px;text-decoration:none;transition:background .2s;}");
            out.println(".btn:hover{background:#D97706;}");
            out.println("</style></head><body>");
            out.println("<div class='card'>");
            out.println("<div class='icon'>🔐</div>");
            out.println("<h1>Login Failed</h1>");
            out.println("<p>Invalid admin email or password.<br>Please check your credentials and try again.</p>");
            out.println("<a href='adminlogin.html' class='btn'>← Try Again</a>");
            out.println("</div></body></html>");
        }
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
        return "Admin login check servlet";
    }
}
