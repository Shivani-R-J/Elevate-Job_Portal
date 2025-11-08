package servlets;

import dao.ApplicationDAO;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/ApplyServlet")
public class ApplyServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        HttpSession session = request.getSession(false);

        // ✅ Check if candidate is logged in
        Integer candidateId = (session != null) ? (Integer) session.getAttribute("userId") : null;
        if (candidateId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            // ✅ Get and validate jobId
            String jobIdStr = request.getParameter("jobId");
            if (jobIdStr == null || jobIdStr.trim().isEmpty()) {
                response.sendRedirect("candidate_dashboard.jsp?error=missingJobId");
                return;
            }
            int jobId = Integer.parseInt(jobIdStr.trim());

            // ✅ Collect candidate inputs from form
            String workExperience = request.getParameter("experience_years");
            String skills = request.getParameter("skills");
            String availability = request.getParameter("availability");
            String coverLetter = request.getParameter("cover_letter");
            String expectedSalaryStr = request.getParameter("expected_salary");

            // Default values if null
            if (workExperience == null) workExperience = "";
            if (skills == null) skills = "";
            if (availability == null) availability = "";
            if (coverLetter == null) coverLetter = "";

            double expectedSalary = 0.0;
            if (expectedSalaryStr != null && !expectedSalaryStr.trim().isEmpty()) {
                try {
                    expectedSalary = Double.parseDouble(expectedSalaryStr.trim());
                } catch (NumberFormatException e) {
                    response.sendRedirect("apply_job.jsp?jobId=" + jobId + "&error=invalidSalary");
                    return;
                }
            }

            // ✅ Save application in database
            ApplicationDAO dao = new ApplicationDAO();
            boolean success = dao.applyToJob(candidateId, jobId, expectedSalary, availability, workExperience, skills,coverLetter);

            if (success) {
                // ✅ Redirect back with success message
                response.sendRedirect("candidate_dashboard.jsp?applied=1");
            } else {
                // ⚠ Already applied
                response.sendRedirect("candidate_dashboard.jsp?applied=exists");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("candidate_dashboard.jsp?error=db");
        }
    }
}