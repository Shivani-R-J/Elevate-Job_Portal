package dao;

import java.sql.*;
import java.util.*;
import db.DBConnection;
import model.Application;

public class ApplicationDAO {

    // ✅ Count applicants per job
    public int getApplicantCountForJob(int jobId) throws SQLException {
        String sql = "SELECT COUNT(*) AS total FROM applications WHERE job_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, jobId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("total");
                }
            }
        }
        return 0;
    }

    // ✅ Get all candidates for a job
    public List<Map<String, String>> getCandidatesForJob(int jobId, int recruiterId) throws SQLException {
        List<Map<String, String>> candidates = new ArrayList<>();

        String sql = "SELECT a.app_id, u.name, u.email, a.status, a.resume_url, "
                + "a.skills, a.experience_years, a.expected_salary, a.availability "
                + "FROM applications a "
                + "JOIN users u ON a.candidate_id = u.user_id "
                + "JOIN jobs j ON a.job_id = j.job_id "
                + "WHERE a.job_id = ? AND j.recruiter_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, jobId);
            stmt.setInt(2, recruiterId);

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Map<String, String> candidate = new HashMap<>();
                    candidate.put("app_id", rs.getString("app_id"));
                    candidate.put("name", rs.getString("name"));
                    candidate.put("email", rs.getString("email"));
                    candidate.put("status", rs.getString("status"));
                    candidate.put("resume_url", rs.getString("resume_url"));
                    candidate.put("expected_salary", rs.getString("expected_salary"));
                    candidate.put("availability", rs.getString("availability"));
                    candidate.put("experience_years", rs.getString("experience_years"));
                    candidate.put("skills", rs.getString("skills"));
                    candidates.add(candidate);
                }
            }

            System.out.println("DEBUG: Retrieved " + candidates.size() + " candidates for jobId=" + jobId + ", recruiterId=" + recruiterId);

        } catch (SQLException e) {
            System.out.println("DEBUG: Database error in getCandidatesForJob → " + e.getMessage());
            throw e; // rethrow for servlet to handle
        }

        return candidates;
    }






    // ✅ Apply to job (for candidate)
    public boolean applyToJob(int candidateId, int jobId, double expectedSalary, String availability,
                              String experienceYears, String skills, String coverLetter) throws SQLException {

        Connection conn = DBConnection.getConnection();

        // Check if already applied
        String checkSql = "SELECT * FROM applications WHERE candidate_id = ? AND job_id = ?";
        PreparedStatement checkStmt = conn.prepareStatement(checkSql);
        checkStmt.setInt(1, candidateId);
        checkStmt.setInt(2, jobId);
        ResultSet rs = checkStmt.executeQuery();
        if (rs.next()) return false; // Already applied

        // Insert new record (without cover_letter)
        String sql = "INSERT INTO applications (candidate_id, job_id, expected_salary, availability, experience_years, skills) VALUES (?, ?, ?, ?, ?, ?)";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, candidateId);
        ps.setInt(2, jobId);
        ps.setDouble(3, expectedSalary);
        ps.setString(4, availability);
        ps.setString(5, experienceYears);
        ps.setString(6, skills);

        return ps.executeUpdate() > 0;
    }

    public Map<Integer, Integer> getCountByStatus(int recruiterId, String status) {
        Map<Integer, Integer> counts = new HashMap<>();
        String sql = "SELECT j.job_id, COUNT(a.app_id) AS total " +
                "FROM applications a " +
                "JOIN jobs j ON a.job_id = j.job_id " +
                "WHERE j.recruiter_id = ? AND a.status = ? " +
                "GROUP BY j.job_id";


        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, recruiterId);
            stmt.setString(2, status);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                counts.put(rs.getInt("job_id"), rs.getInt("total"));
            }
        } catch (SQLException e) {
            System.out.println("Error in getCountByStatus(): " + e.getMessage());
        }
        return counts;
    }

    public void updateApplicationStatus(int appId, String newStatus) throws SQLException {
        String sql = "UPDATE applications SET status = ? WHERE app_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, newStatus.toLowerCase());
            stmt.setInt(2, appId);
            stmt.executeUpdate();
        }
    }

    // ✅ Get all applications for a given recruiter
    public List<Map<String, Object>> getApplicationsByRecruiter(int recruiterId) throws SQLException {
        List<Map<String, Object>> apps = new ArrayList<>();

        String sql = """
        SELECT a.app_id, u.name AS candidate_name, j.title AS job_title, 
               a.status, a.expected_salary, a.availability, 
               a.experience_years, a.skills
        FROM applications a
        JOIN users u ON a.candidate_id = u.user_id
        JOIN jobs j ON a.job_id = j.job_id
        WHERE j.recruiter_id = ?
        ORDER BY a.app_id DESC
    """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, recruiterId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Map<String, Object> app = new HashMap<>();
                app.put("application_id", rs.getInt("app_id"));
                app.put("candidate_name", rs.getString("candidate_name"));
                app.put("job_title", rs.getString("job_title"));
                app.put("status", rs.getString("status"));
                app.put("expected_salary", rs.getString("expected_salary"));
                app.put("availability", rs.getString("availability"));
                app.put("experience_years", rs.getString("experience_years"));
                app.put("skills", rs.getString("skills"));
                apps.add(app);
            }
        }
        return apps;
    }


    // ✅ Get applications for a candidate (used in candidate dashboard)
    public List<Map<String, Object>> getApplicationsByCandidate(int candidateId) throws SQLException {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT a.app_id, j.title AS job_title, a.status, a.expected_salary, a.availability " +
                "FROM applications a " +
                "JOIN jobs j ON a.job_id = j.job_id " +
                "WHERE a.candidate_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, candidateId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                Map<String, Object> row = new HashMap<>();
                row.put("application_id", rs.getInt("app_id"));
                row.put("job_title", rs.getString("job_title"));
                row.put("status", rs.getString("status"));
                row.put("expected_salary", rs.getDouble("expected_salary"));
                row.put("availability", rs.getString("availability"));
                list.add(row);
            }
        }
        return list;
    }


}