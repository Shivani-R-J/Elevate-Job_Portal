package servlets;

import dao.ProfileDAO;
import model.CandidateProfile;
import model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.io.File;


@WebServlet("/ViewCandidateProfileServlet")
public class ViewCandidateProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        if (!"candidate".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect("candidate_dashboard.jsp");
            return;
        }

        try {
            ProfileDAO dao = new ProfileDAO();
            CandidateProfile profile = dao.getCandidateProfile(user.getUserId());
            request.setAttribute("profile", profile);
            RequestDispatcher rd = request.getRequestDispatcher("view_profile.jsp");
            rd.forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("candidate_dashboard.jsp?error=db");
        }
    }

    // Handle profile update
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        int candidateId = user.getUserId();

        String education = request.getParameter("education");
        int experience = Integer.parseInt(request.getParameter("experience_years"));
        String skills = request.getParameter("skills");
        String address = request.getParameter("address");
        String resumePath = request.getParameter("resume_url"); // Keep existing resume if no upload

        // Handle new resume upload if any
        Part filePart = request.getPart("resume");
        if (filePart != null && filePart.getSize() > 0) {
            String fileName = filePart.getSubmittedFileName();
            String uploadPath = getServletContext().getRealPath("") + "uploads";
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdir();
            filePart.write(uploadPath + File.separator + fileName);
            resumePath = "uploads/" + fileName;
        }

        try {
            ProfileDAO dao = new ProfileDAO();
            dao.updateCandidateProfile(candidateId, education, experience, resumePath, skills);
            response.sendRedirect("candidate_dashboard.jsp?updated=1");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("view_profile.jsp?error=db");
        }
    }
}
