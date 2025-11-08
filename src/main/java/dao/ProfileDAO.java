package dao;

import java.sql.*;
import java.util.Arrays;
import java.util.List;
import db.DBConnection;
import model.CandidateProfile;
import java.util.ArrayList;

// <-- Correct import

public class ProfileDAO {
    public void saveCandidateProfile(int candidateId, String education, int experience, String resumePath, String skillsCSV) throws SQLException {
        try (Connection conn = DBConnection.getConnection()) {

            // Insert profile
            String sql = "INSERT INTO candidate_profile (candidate_id, education, experience_years, resume_url) VALUES (?, ?, ?, ?)";
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setInt(1, candidateId);
                ps.setString(2, education);
                ps.setInt(3, experience);
                ps.setString(4, resumePath);
                ps.executeUpdate();
            }

            // Insert candidate skills
            List<String> skills = Arrays.asList(skillsCSV.split(","));
            for (String s : skills) {
                s = s.trim();
                if (s.isEmpty()) continue;

                int skillId = getOrCreateSkill(conn, s);

                String insertSkill = "INSERT IGNORE INTO candidate_skills (candidate_id, skill_id, skill_level) VALUES (?, ?, 'intermediate')";
                try (PreparedStatement ps2 = conn.prepareStatement(insertSkill)) {
                    ps2.setInt(1, candidateId);
                    ps2.setInt(2, skillId);
                    ps2.executeUpdate();
                }
            }
        }
    }
    public CandidateProfile getCandidateProfile(int candidateId) throws SQLException {
        CandidateProfile profile = null;
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM candidate_profile WHERE candidate_id = ?";
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setInt(1, candidateId);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        profile = new CandidateProfile();
                        profile.setCandidateId(candidateId);
                        profile.setEducation(rs.getString("education"));
                        profile.setExperienceYears(rs.getInt("experience_years"));
                        profile.setResumeUrl(rs.getString("resume_url"));
                        profile.setAddress(rs.getString("address"));
                    }
                }
            }

            // Fetch skills
            if (profile != null) {
                String skillSql = "SELECT s.name FROM candidate_skills cs JOIN skills s ON cs.skill_id = s.skill_id WHERE cs.candidate_id = ?";
                try (PreparedStatement ps = conn.prepareStatement(skillSql)) {
                    ps.setInt(1, candidateId);
                    try (ResultSet rs = ps.executeQuery()) {
                        List<String> skills = new ArrayList<>();
                        while (rs.next()) {
                            skills.add(rs.getString("name"));
                        }
                        profile.setSkills(String.join(", ", skills));
                    }
                }
            }
        }
        return profile;
    }

    // Update candidate profile and skills
    public void updateCandidateProfile(int candidateId, String education, int experience, String resumePath,
                                       String skillsCSV) throws SQLException {
        try (Connection conn = DBConnection.getConnection()) {
            // Update profile
            String sql = "UPDATE candidate_profile SET education=?, experience_years=?, resume_url=?, WHERE candidate_id=?";
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setString(1, education);
                ps.setInt(2, experience);
                ps.setString(3, resumePath);
                ps.setInt(7, candidateId);
                ps.executeUpdate();
            }

            // Delete old skills
            try (PreparedStatement ps = conn.prepareStatement("DELETE FROM candidate_skills WHERE candidate_id=?")) {
                ps.setInt(1, candidateId);
                ps.executeUpdate();
            }

            // Insert new skills
            List<String> skills = Arrays.asList(skillsCSV.split(","));
            for (String s : skills) {
                s = s.trim();
                if (s.isEmpty()) continue;
                int skillId = getOrCreateSkill(conn, s);
                try (PreparedStatement ps2 = conn.prepareStatement("INSERT INTO candidate_skills (candidate_id, skill_id, skill_level) VALUES (?, ?, 'intermediate')")) {
                    ps2.setInt(1, candidateId);
                    ps2.setInt(2, skillId);
                    ps2.executeUpdate();
                }
            }
        }
    }

    // Helper method: get existing skill ID or create new skill
    private int getOrCreateSkill(Connection conn, String skillName) throws SQLException {
        String checkQuery = "SELECT skill_id FROM skills WHERE name = ?";
        try (PreparedStatement check = conn.prepareStatement(checkQuery)) {
            check.setString(1, skillName);
            try (ResultSet rs = check.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("skill_id");
                }
            }
        }

        String insertQuery = "INSERT INTO skills (name) VALUES (?)";
        try (PreparedStatement insert = conn.prepareStatement(insertQuery, Statement.RETURN_GENERATED_KEYS)) {
            insert.setString(1, skillName);
            insert.executeUpdate();
            try (ResultSet keys = insert.getGeneratedKeys()) {
                if (keys.next()) {
                    return keys.getInt(1);
                }
            }
        }
        throw new SQLException("Failed to insert or retrieve skill: " + skillName);
    }
}
