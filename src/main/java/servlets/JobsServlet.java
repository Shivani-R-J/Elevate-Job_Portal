package servlets;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.*;
import dao.JobDAO;
import model.Job;
import model.User;

@WebServlet("/JobsServlet")
public class JobsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        int candidateId = user.getUserId();

        JobDAO jobDAO = new JobDAO();
        try {
            List<Job> jobs = jobDAO.listJobsWithStatus(candidateId);
            request.setAttribute("jobs", jobs);
            RequestDispatcher rd = request.getRequestDispatcher("candidate_dashboard.jsp");
            rd.forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("candidate_dashboard.jsp?error=db");
        }
    }

}
