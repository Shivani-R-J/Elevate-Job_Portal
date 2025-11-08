package dao;

import java.sql.*;

public class SkillDAO {
    public int getOrCreateSkillId(Connection c, String skillName) throws SQLException {
        String find = "SELECT skill_id FROM skills WHERE name = ?";
        try (PreparedStatement ps = c.prepareStatement(find)) {
            ps.setString(1, skillName);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        }

        String insert = "INSERT INTO skills (name) VALUES (?)";
        try (PreparedStatement ps = c.prepareStatement(insert, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, skillName);
            ps.executeUpdate();
            ResultSet rs = ps.getGeneratedKeys();
            rs.next();
            return rs.getInt(1);
        }
    }
}
