package dao;

import db.DBConnection;
import java.sql.*;
import java.util.*;

public class AnalyticsDAO {

    // ✅ Top 5 jobs with applicant count and average experience
    public List<Map<String, Object>> getJobAnalytics() throws SQLException {
        List<Map<String, Object>> analytics = new ArrayList<>();

        String sql = "SELECT j.title, COUNT(a.app_id) AS num_applicants, " +
                "AVG(cp.experience_years) AS avg_experience " +
                "FROM jobs j " +
                "LEFT JOIN applications a ON j.job_id = a.job_id " +
                "LEFT JOIN candidate_profile cp ON a.candidate_id = cp.candidate_id " +
                "GROUP BY j.job_id " +
                "ORDER BY num_applicants DESC " +
                "LIMIT 5";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Map<String, Object> map = new HashMap<>();
                map.put("title", rs.getString("title"));
                map.put("num_applicants", rs.getInt("num_applicants"));
                map.put("avg_experience", rs.getDouble("avg_experience"));
                analytics.add(map);
            }
        }

        return analytics;
    }

    // ✅ Get candidate ranking for a specific job
    public List<Map<String, Object>> getCandidateRankingForJob(int jobId) throws SQLException {
        List<Map<String, Object>> rankings = new ArrayList<>();

        String sql = "SELECT u.user_id, u.name, u.email, cp.experience_years, " +
                "COUNT(cs.skill_id) AS matching_skills " +
                "FROM applications a " +
                "JOIN users u ON a.candidate_id = u.user_id " +
                "LEFT JOIN candidate_profile cp ON u.user_id = cp.candidate_id " +
                "LEFT JOIN candidate_skills cs ON u.user_id = cs.candidate_id " +
                "JOIN job_skills js ON js.skill_id = cs.skill_id AND js.job_id = ? " +
                "WHERE a.job_id = ? " +
                "GROUP BY u.user_id, u.name, u.email, cp.experience_years " +
                "ORDER BY matching_skills DESC, cp.experience_years DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, jobId);
            ps.setInt(2, jobId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> candidate = new HashMap<>();
                    candidate.put("userId", rs.getInt("user_id"));
                    candidate.put("name", rs.getString("name"));
                    candidate.put("email", rs.getString("email"));
                    candidate.put("experience_years", rs.getInt("experience_years"));
                    candidate.put("matching_skills", rs.getInt("matching_skills"));
                    rankings.add(candidate);
                }
            }
        }

        return rankings;
    }

    // ✅ Get candidate skill match percentage for a job
    public List<Map<String, Object>> getCandidateSkillMatchPercentage(int jobId) throws SQLException {
        List<Map<String, Object>> results = new ArrayList<>();

        String sql = "SELECT u.user_id, u.name, u.email, cp.experience_years, " +
                "COUNT(cs.skill_id) AS matching_skills, " +
                "(SELECT COUNT(*) FROM job_skills WHERE job_id = ?) AS total_job_skills " +
                "FROM applications a " +
                "JOIN users u ON a.candidate_id = u.user_id " +
                "LEFT JOIN candidate_profile cp ON u.user_id = cp.candidate_id " +
                "LEFT JOIN candidate_skills cs ON u.user_id = cs.candidate_id " +
                "JOIN job_skills js ON js.skill_id = cs.skill_id AND js.job_id = ? " +
                "WHERE a.job_id = ? " +
                "GROUP BY u.user_id, u.name, u.email, cp.experience_years";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, jobId);
            ps.setInt(2, jobId);
            ps.setInt(3, jobId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> candidate = new HashMap<>();
                    int matchingSkills = rs.getInt("matching_skills");
                    int totalSkills = rs.getInt("total_job_skills");
                    double matchPercentage = totalSkills > 0 ? ((double) matchingSkills / totalSkills) * 100 : 0;

                    candidate.put("userId", rs.getInt("user_id"));
                    candidate.put("name", rs.getString("name"));
                    candidate.put("email", rs.getString("email"));
                    candidate.put("experience_years", rs.getInt("experience_years"));
                    candidate.put("matching_skills", matchingSkills);
                    candidate.put("total_job_skills", totalSkills);
                    candidate.put("skill_match_percentage", Math.round(matchPercentage * 100.0) / 100.0);

                    results.add(candidate);
                }
            }
        }

        return results;
    }
}
