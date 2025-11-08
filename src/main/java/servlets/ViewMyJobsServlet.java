package servlets;

import dao.JobDAO;
import model.Job;
import model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

public class ViewMyJobsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        int recruiterId = user.getUserId();

        try {
            JobDAO jobDAO = new JobDAO();
            List<Job> jobs = jobDAO.getJobsByRecruiter(recruiterId);

            request.setAttribute("jobs", jobs);
            RequestDispatcher rd = request.getRequestDispatcher("my_jobs.jsp");
            rd.forward(request, response);

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "⚠️ Error fetching your jobs: " + e.getMessage());
            RequestDispatcher rd = request.getRequestDispatcher("my_jobs.jsp");
            rd.forward(request, response);
        }
    }
}
