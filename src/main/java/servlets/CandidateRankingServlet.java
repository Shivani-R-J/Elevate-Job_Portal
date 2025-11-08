package servlets;

import dao.AnalyticsDAO;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;
import java.util.Map;

@WebServlet("/CandidateRankingServlet")
public class CandidateRankingServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String jobIdStr = request.getParameter("jobId");
        if (jobIdStr == null || jobIdStr.trim().isEmpty()) {
            response.sendRedirect("recruiter_dashboard.jsp?error=missingJobId");
            return;
        }

        try {
            int jobId = Integer.parseInt(jobIdStr.trim());

            // ✅ Use AnalyticsDAO to fetch rankings and skill match percentages
            AnalyticsDAO analyticsDAO = new AnalyticsDAO();
            List<Map<String, Object>> ranking = analyticsDAO.getCandidateRankingForJob(jobId);
            List<Map<String, Object>> skillMatch = analyticsDAO.getCandidateSkillMatchPercentage(jobId);

            // ✅ Set attributes for JSP
            request.setAttribute("ranking", ranking);
            request.setAttribute("skillMatch", skillMatch);
            request.setAttribute("selectedJobId", jobId);

            // ✅ Forward to JSP to display ranking
            RequestDispatcher rd = request.getRequestDispatcher("candidate_ranking.jsp");
            rd.forward(request, response);

        } catch (NumberFormatException e) {
            e.printStackTrace();
            response.sendRedirect("recruiter_dashboard.jsp?error=invalidJobId");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("recruiter_dashboard.jsp?error=db");
        }
    }
}
