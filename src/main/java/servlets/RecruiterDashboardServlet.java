package servlets;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.*;

import dao.JobDAO;
import dao.ApplicationDAO;
import model.Job;
import model.User;

@WebServlet("/RecruiterDashboardServlet")
public class RecruiterDashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        User recruiter = (User) session.getAttribute("user");

        // Ensure only recruiters can access
        if (!"recruiter".equalsIgnoreCase(recruiter.getRole())) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        int recruiterId = recruiter.getUserId();
        JobDAO jobDAO = new JobDAO();
        ApplicationDAO applicationDAO = new ApplicationDAO();

        try {
            // ✅ 1. Fetch all jobs posted by this recruiter
            List<Job> jobs = jobDAO.getJobsByRecruiter(recruiterId);

            // ✅ 2. Map jobId → applicant count
            Map<Integer, Integer> applicantCounts = new HashMap<>();
            for (Job job : jobs) {
                int count = applicationDAO.getApplicantCountForJob(job.getJobId());
                applicantCounts.put(job.getJobId(), count);
            }

            // ✅ 3. Get counts by application status (Map<jobId, count>)
            Map<Integer, Integer> shortlistedCounts = applicationDAO.getCountByStatus(recruiterId, "Shortlisted");
            Map<Integer, Integer> rejectedCounts = applicationDAO.getCountByStatus(recruiterId, "Rejected");
            Map<Integer, Integer> pendingCounts = applicationDAO.getCountByStatus(recruiterId, "Pending");

            // ✅ 4. Pass data to JSP
            req.setAttribute("jobs", jobs);
            req.setAttribute("applicantCounts", applicantCounts);
            req.setAttribute("shortlistedCounts", shortlistedCounts);
            req.setAttribute("rejectedCounts", rejectedCounts);
            req.setAttribute("pendingCounts", pendingCounts);

            RequestDispatcher rd = req.getRequestDispatcher("recruiter_dashboard.jsp");
            rd.forward(req, resp);

        } catch (SQLException e) {
            e.printStackTrace();
            resp.sendRedirect("recruiter_dashboard.jsp?error=db");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int applicationId = Integer.parseInt(req.getParameter("applicationId"));
        String status = req.getParameter("status");

        ApplicationDAO applicationDAO = new ApplicationDAO();

        try {
            // ✅ Update candidate’s application status
            applicationDAO.updateApplicationStatus(applicationId, status);
            resp.sendRedirect("RecruiterDashboardServlet?updated=1");
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("RecruiterDashboardServlet?error=db");
        }
    }
}
