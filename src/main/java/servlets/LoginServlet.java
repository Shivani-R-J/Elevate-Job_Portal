package servlets;

import dao.UserDAO;
import model.User;
import org.mindrot.jbcrypt.BCrypt;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        try {
            UserDAO dao = new UserDAO();
            User u = dao.findByEmail(email);

            if (u != null && BCrypt.checkpw(password, u.getPasswordHash())) {
                // ✅ Invalidate any previous session before starting a new one
                HttpSession oldSession = req.getSession(false);
                if (oldSession != null) {
                    oldSession.invalidate();
                }

                // ✅ Create a fresh session for the new user
                HttpSession newSession = req.getSession(true);
                newSession.setAttribute("user", u);
                newSession.setAttribute("userId", u.getUserId());
                newSession.setAttribute("role", u.getRole());

                System.out.println("✅ Login successful for: " + u.getEmail() +
                        " | Role: " + u.getRole() +
                        " | UserID: " + u.getUserId());

                // ✅ Redirect based on role
                if ("recruiter".equalsIgnoreCase(u.getRole())) {
                    resp.sendRedirect("RecruiterDashboardServlet");
                } else if ("candidate".equalsIgnoreCase(u.getRole())) {
                    resp.sendRedirect("candidate_dashboard.jsp");
                } else {
                    resp.sendRedirect("login.jsp?error=unknownrole");
                }

            } else {
                // ❌ Invalid login credentials
                System.out.println("❌ Invalid login attempt for email: " + email);
                resp.sendRedirect("login.jsp?error=invalid");
            }

        } catch (SQLException e) {
            e.printStackTrace();
            throw new ServletException("Database error during login", e);
        }
    }
}
