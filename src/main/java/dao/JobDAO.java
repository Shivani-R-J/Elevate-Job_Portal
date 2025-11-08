package dao;

import db.DBConnection;
import model.Job;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class JobDAO {

    // ✅ Create a job and return jobId
    public int createJob(int recruiterId, String title, String description,
                         String location, double salary, List<String> skillNames) throws SQLException {

        String insertJob = "INSERT INTO jobs (recruiter_id, title, description, location, salary, status) VALUES (?,?,?,?,?, 'open')";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(insertJob, Statement.RETURN_GENERATED_KEYS)) {

            ps.setInt(1, recruiterId);
            ps.setString(2, title);
            ps.setString(3, description);
            ps.setString(4, location);
            ps.setDouble(5, salary);
            ps.executeUpdate();

            ResultSet rs = ps.getGeneratedKeys();
            if (!rs.next()) {
                throw new SQLException("Failed to create job, no ID obtained.");
            }
            int jobId = rs.getInt(1);

            // ✅ Link skills to the job
            if (skillNames != null && !skillNames.isEmpty()) {
                SkillDAO skillDAO = new SkillDAO();
                String insertSkill = "INSERT INTO job_skills (job_id, skill_id) VALUES (?,?)";
                try (PreparedStatement ps2 = c.prepareStatement(insertSkill)) {
                    for (String skill : skillNames) {
                        int skillId = skillDAO.getOrCreateSkillId(c, skill.trim());
                        ps2.setInt(1, jobId);
                        ps2.setInt(2, skillId);
                        ps2.addBatch();
                    }
                    ps2.executeBatch();
                }
            }

            return jobId;
        }
    }

    // ✅ Get all open jobs for candidates
    public List<Job> listOpenJobs() throws SQLException {
        String sql = "SELECT * FROM jobs WHERE status = 'open'";
        List<Job> jobs = new ArrayList<>();

        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                jobs.add(mapJob(rs));
            }
        }
        return jobs;
    }

    // ✅ Get all jobs posted by a specific recruiter
    public List<Job> getJobsByRecruiter(int recruiterId) throws SQLException {
        List<Job> jobs = new ArrayList<>();
        String sql = "SELECT * FROM jobs WHERE recruiter_id = ? ORDER BY job_id DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, recruiterId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    jobs.add(mapJob(rs));
                }
            }
        }
        return jobs;
    }

    // ✅ Get job by ID
    public Job getJobById(int jobId) throws SQLException {
        Job job = null;
        String sql = """
                SELECT j.job_id, j.recruiter_id, j.title, j.description, j.location, j.salary, j.status,
                       u.name AS recruiter_name
                FROM jobs j
                JOIN users u ON j.recruiter_id = u.user_id
                WHERE j.job_id = ?
                """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, jobId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    job = new Job();
                    job.setJobId(rs.getInt("job_id"));
                    job.setRecruiterId(rs.getInt("recruiter_id"));
                    job.setTitle(rs.getString("title"));
                    job.setDescription(rs.getString("description"));
                    job.setLocation(rs.getString("location"));
                    job.setSalary(rs.getDouble("salary"));
                    job.setStatus(rs.getString("status"));
                    job.setRecruiterName(rs.getString("recruiter_name"));
                }
            }
        }
        return job;
    }

    // ✅ Helper method to map ResultSet → Job
    private Job mapJob(ResultSet rs) throws SQLException {
        Job job = new Job();
        job.setJobId(rs.getInt("job_id"));
        job.setRecruiterId(rs.getInt("recruiter_id"));
        job.setTitle(rs.getString("title"));
        job.setDescription(rs.getString("description"));
        job.setLocation(rs.getString("location"));
        job.setSalary(rs.getDouble("salary"));
        job.setStatus(rs.getString("status"));
        return job;
    }
    public List<Job> listJobsWithStatus(int candidateId) throws SQLException {
        List<Job> jobs = new ArrayList<>();

        String sql = """
        SELECT j.job_id, j.title, j.location, j.salary,
               COALESCE(a.status, 'Not Applied') AS status
        FROM jobs j
        LEFT JOIN applications a 
               ON j.job_id = a.job_id AND a.candidate_id = ?
        WHERE j.status = 'open'
        ORDER BY j.job_id DESC
    """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, candidateId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Job job = new Job();
                    job.setJobId(rs.getInt("job_id"));
                    job.setTitle(rs.getString("title"));
                    job.setLocation(rs.getString("location"));
                    job.setSalary(rs.getDouble("salary"));
                    job.setStatus(rs.getString("status")); // <-- Now shows real recruiter-updated status
                    jobs.add(job);
                }
            }
        }

        return jobs;
    }


}
