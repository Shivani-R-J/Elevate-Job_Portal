package servlets;

import dao.ApplicationDAO;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/UpdateApplicationStatusServlet")
public class UpdateApplicationStatusServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String appIdParam = request.getParameter("applicationId");
        String status = request.getParameter("status");

        // ✅ Validate parameters before parsing
        if (appIdParam == null || appIdParam.trim().isEmpty() || status == null) {
            System.out.println("❌ Missing parameter: applicationId or status");
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing parameters");
            return;
        }

        try {
            int applicationId = Integer.parseInt(appIdParam);
            ApplicationDAO dao = new ApplicationDAO();
            dao.updateApplicationStatus(applicationId, status);

            response.sendRedirect("recruiter_applications.jsp?updated=1");
        } catch (NumberFormatException e) {
            System.out.println("❌ Invalid applicationId format: " + appIdParam);
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid applicationId format");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("recruiter_applications.jsp?error=db");
        }
    }
}
