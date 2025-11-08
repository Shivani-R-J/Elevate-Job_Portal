package servlets;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;
import dao.ApplicationDAO;
import model.User;

@WebServlet("/ViewCandidatesServlet")
public class ViewCandidatesServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            System.out.println("DEBUG: No session found → redirecting to login.jsp");
            resp.sendRedirect("login.jsp");
            return;
        }

        // ✅ Retrieve recruiter info from session
        User recruiter = (User) session.getAttribute("user");
        int recruiterId = recruiter.getUserId(); // Ensure User class has getUserId()

        System.out.println("DEBUG: Recruiter ID = " + recruiterId);

        // ✅ Get jobId from request
        String jobIdParam = req.getParameter("jobId");
        System.out.println("DEBUG: jobIdParam = " + jobIdParam);

        if (jobIdParam == null || jobIdParam.trim().isEmpty()) {
            System.out.println("DEBUG: jobId missing → redirecting to recruiter_dashboard.jsp");
            resp.sendRedirect("recruiter_dashboard.jsp?error=noJobId");
            return;
        }

        try {
            int jobId = Integer.parseInt(jobIdParam);
            System.out.println("DEBUG: Parsed jobId = " + jobId);

            // ✅ Create DAO object
            ApplicationDAO dao = new ApplicationDAO();

            // ✅ Fetch candidates for this recruiter and job
            List<Map<String, String>> candidates = dao.getCandidatesForJob(jobId, recruiterId);
            System.out.println("DEBUG: Retrieved " + candidates.size() + " candidates");

            // ✅ Set data for JSP
            req.setAttribute("jobId", jobId);
            req.setAttribute("candidates", candidates);

            // ✅ Forward to JSP page for display
            RequestDispatcher rd = req.getRequestDispatcher("view_candidates.jsp");
            rd.forward(req, resp);

        } catch (NumberFormatException e) {
            System.out.println("DEBUG: Invalid jobId format");
            e.printStackTrace();
            resp.sendRedirect("recruiter_dashboard.jsp?error=invalidJobId");

        } catch (SQLException e) {
            System.out.println("DEBUG: Database error in ViewCandidatesServlet → " + e.getMessage());
            e.printStackTrace();
            resp.sendRedirect("recruiter_dashboard.jsp?error=db");
        }
    }
}
