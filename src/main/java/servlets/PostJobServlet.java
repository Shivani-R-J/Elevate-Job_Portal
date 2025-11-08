package servlets;

import dao.JobDAO;
import model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.SQLException;
import java.util.*;
import java.util.stream.Collectors;

@WebServlet("/PostJobServlet")
public class PostJobServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Get current session
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        // Get logged-in user
        User user = (User) session.getAttribute("user");
        if (!"recruiter".equals(user.getRole())) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN, "Only recruiters can post jobs.");
            return;
        }

        // Get form parameters
        String title = req.getParameter("title");
        String description = req.getParameter("description");
        String location = req.getParameter("location");
        String salaryStr = req.getParameter("salary");
        String skillsCsv = req.getParameter("skills");

        // Debug logging to ensure servlet is hit
        System.out.println("===== PostJobServlet =====");
        System.out.println("User: " + user.getName() + ", role: " + user.getRole());
        System.out.println("Received job data -> Title: " + title + ", Description: " + description +
                ", Location: " + location + ", Salary: " + salaryStr + ", Skills: " + skillsCsv);

        // Validate mandatory fields
        if (title == null || title.trim().isEmpty()) {
            resp.sendRedirect("post_job.jsp?error=title");
            return;
        }

        // Parse salary
        double salary = 0.0;
        try {
            if (salaryStr != null && !salaryStr.trim().isEmpty()) {
                salary = Double.parseDouble(salaryStr.trim());
            }
        } catch (NumberFormatException e) {
            resp.sendRedirect("post_job.jsp?error=salary");
            return;
        }

        // Parse skills
        List<String> skills = (skillsCsv == null || skillsCsv.trim().isEmpty()) ?
                new ArrayList<>() :
                Arrays.stream(skillsCsv.split(","))
                        .map(String::trim)
                        .filter(s -> !s.isEmpty())
                        .collect(Collectors.toList());

        // Create job in DB
        JobDAO jobDAO = new JobDAO();
        try {
            int jobId = jobDAO.createJob(user.getUserId(), title, description, location, salary, skills);
            System.out.println("Job created successfully with jobId: " + jobId);
            resp.sendRedirect("RecruiterDashboardServlet?posted=1");
        } catch (SQLException e) {
            e.printStackTrace(); // Print full stack trace in server logs
            resp.sendRedirect("post_job.jsp?error=db");
        }
    }
}