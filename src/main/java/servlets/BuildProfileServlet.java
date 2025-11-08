package servlets;

import dao.ProfileDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.File;
import java.io.IOException;

@WebServlet("/BuildProfileServlet")
@MultipartConfig
public class BuildProfileServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");

        if (userId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String education = request.getParameter("education");
        int experience = Integer.parseInt(request.getParameter("experience_years"));
        String skills = request.getParameter("skills");

        // Handle resume upload
        Part filePart = request.getPart("resume");
        String fileName = filePart.getSubmittedFileName();
        String uploadPath = getServletContext().getRealPath("") + "uploads";
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdir();
        filePart.write(uploadPath + File.separator + fileName);
        String resumePath = "uploads/" + fileName;

        try {
            ProfileDAO dao = new ProfileDAO();
            dao.saveCandidateProfile(userId, education, experience, resumePath, skills);
            response.sendRedirect("candidate_dashboard.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error saving profile: " + e.getMessage());
        }
    }
}

