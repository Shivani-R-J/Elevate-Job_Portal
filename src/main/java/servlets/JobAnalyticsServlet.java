package servlets;

import dao.AnalyticsDAO;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;

@WebServlet("/JobAnalyticsServlet")
public class JobAnalyticsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        AnalyticsDAO dao = new AnalyticsDAO();
        try {
            // Fetch top 5 most applied jobs and average experience
            List<Map<String, Object>> analytics = dao.getJobAnalytics();

            // Store data in request scope
            request.setAttribute("analytics", analytics);

            // Forward to JSP for display
            RequestDispatcher rd = request.getRequestDispatcher("job_analytics.jsp");
            rd.forward(request, response);

        } catch (SQLException e) {
            e.printStackTrace();
            response.getWriter().println("❌ Error fetching job analytics: " + e.getMessage());
        }
    }
}
