<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*, model.Job, model.User" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Recruiter Dashboard | Elevate</title>
    <link rel="icon" type="image/png" href="images/elevate_logo.png">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }

        body { background: #f5f6fa; min-height: 100vh; display: flex; flex-direction: column; }

        nav {
            background: linear-gradient(to right, #4b6cb7, #182848);
            padding: 15px 50px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }

        .logo-container { display: flex; align-items: center; gap: 12px; }
        .logo-container img { height: 45px; width: 45px; border-radius: 50%; object-fit: cover; }

        .nav-text { display: flex; flex-direction: column; }
        .nav-logo { font-size: 26px; font-weight: 700; color: #ffffff; letter-spacing: 1px; }
        .tagline { font-size: 13px; color: rgba(255, 255, 255, 0.9); }

        .nav-actions { display: flex; align-items: center; gap: 12px; }
        .nav-btn {
            padding: 10px 20px; border-radius: 8px; text-decoration: none;
            font-weight: 600; font-size: 14px; transition: all 0.3s ease;
            border: none; cursor: pointer; display: inline-flex; align-items: center; gap: 8px;
        }
        .profile-btn { background: #ffffff; color: #4b6cb7; border: 2px solid #ffffff; }
        .profile-btn:hover { background: #f0f0f0; transform: translateY(-2px); }
        .refresh-btn { background: rgba(255, 255, 255, 0.15); color: white; border: 2px solid rgba(255, 255, 255, 0.3); }
        .refresh-btn:hover { background: rgba(255, 255, 255, 0.25); transform: translateY(-2px); }
        .logout-btn { background: rgba(220, 53, 69, 0.9); color: white; border: 2px solid transparent; }
        .logout-btn:hover { background: rgba(200, 35, 51, 1); transform: translateY(-2px); }

        .main-content { flex: 1; padding: 40px 50px; }
        .dashboard-header { text-align: center; margin-bottom: 35px; }
        .dashboard-header h2 { color: #2c3e50; font-size: 36px; font-weight: 700; margin-bottom: 10px; }
        .dashboard-header p { color: #666; font-size: 16px; }

        .jobs-container {
            background: #ffffff;
            border-radius: 12px;
            padding: 40px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }

        .no-jobs { text-align: center; padding: 60px 20px; }
        .no-jobs p { font-size: 18px; color: #666; margin-bottom: 20px; }
        .no-jobs a {
            display: inline-block; padding: 12px 30px;
            background: linear-gradient(to right, #4b6cb7, #182848);
            color: white; text-decoration: none;
            border-radius: 8px; font-weight: 600; transition: all 0.3s ease;
        }
        .no-jobs a:hover { opacity: 0.9; transform: translateY(-2px); }

        .table-wrapper { overflow-x: auto; }
        table { width: 100%; border-collapse: separate; border-spacing: 0; }
        th {
            background: linear-gradient(to right, #4b6cb7,#4b6cb7);
            color: white; padding: 18px 20px; text-align: left;
            font-weight: 600; font-size: 14px; letter-spacing: 0.5px;
        }
        th:first-child { border-radius: 12px 0 0 0; }
        th:last-child { border-radius: 0 12px 0 0; }

        td { padding: 20px; border-bottom: 1px solid #e0e0e0; font-size: 15px; color: #333; }
        tr:last-child td { border-bottom: none; }
        tr:hover td { background: #f8f9fa; }

        .action-btn {
            padding: 10px 24px;
            background: linear-gradient(to right, #4b6cb7, #182848);
            color: white; border: none; border-radius: 8px;
            cursor: pointer; font-weight: 600; font-size: 14px;
            transition: all 0.3s ease;
        }
        .action-btn:hover { opacity: 0.9; transform: translateY(-2px); }

        .applicant-badge {
            display: inline-block; background: #4b6cb7;
            color: white; padding: 4px 10px; border-radius: 20px;
            font-weight: 600; font-size: 13px;
        }

        footer { text-align: center; background: #182848; color: white; padding: 12px 0; font-size: 13px; }

        @media (max-width: 768px) {
            nav { padding: 12px 20px; flex-direction: column; gap: 15px; }
            .nav-actions { width: 100%; justify-content: center; flex-wrap: wrap; }
            .main-content { padding: 30px 20px; }
            .dashboard-header h2 { font-size: 28px; }
            .jobs-container { padding: 25px 20px; }
            table { font-size: 14px; }
            th, td { padding: 12px 10px; }
        }
    </style>
</head>
<body>

<%
    User recruiter = (User) session.getAttribute("user");
    if (recruiter == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Job> jobs = (List<Job>) request.getAttribute("jobs");
    Map<Integer, Integer> applicantCounts = (Map<Integer, Integer>) request.getAttribute("applicantCounts");
%>

<nav>
    <div class="logo-container">
        <img src="images/elevate_logo.png" alt="Elevate Logo">
        <div class="nav-text">
            <div class="nav-logo">ELEVATE</div>
            <div class="tagline">Raise Higher</div>
        </div>
    </div>
    <div class="nav-actions">
        <a href="post_job.jsp" class="nav-btn profile-btn">Post Job</a>
        <a href="JobAnalyticsServlet" class="nav-btn refresh-btn">Job Analytics</a>
        <a href="logout.jsp" class="nav-btn logout-btn">Logout</a>
    </div>
</nav>

<div class="main-content">
    <div class="dashboard-header">
        <h2>Recruiter Dashboard</h2>
        <p>Manage your job postings and review applicants</p>
    </div>

    <div class="jobs-container">
        <% if (jobs == null || jobs.isEmpty()) { %>
        <div class="no-jobs">
            <p>You haven't posted any jobs yet.</p>
            <a href="post_job.jsp">Post Your First Job</a>
        </div>
        <% } else { %>
        <div class="table-wrapper">
            <table>
                <thead>
                <tr>
                    <th>Job Title</th>
                    <th>Location</th>
                    <th>Salary</th>
                    <th>Applicants</th>
                    <th>Action</th>
                </tr>
                </thead>
                <tbody>
                <% for (Job job : jobs) { %>
                <tr>
                    <td><%= job.getTitle() %></td>
                    <td><%= job.getLocation() %></td>
                    <td>₹ <%= job.getSalary() %></td>
                    <td><span class="applicant-badge"><%= applicantCounts.getOrDefault(job.getJobId(), 0) %></span></td>
                    <td>
                        <a href="<%= request.getContextPath() %>/ViewCandidatesServlet?jobId=<%= job.getJobId() %>" class="action-btn">View Candidates</a>
                    </td>
                </tr>
                <% } %>
                </tbody>
            </table>
        </div>
        <% } %>
    </div>
</div>

<footer>
    © 2025 Elevate | Built with care by Team Elevate
</footer>

</body>
</html>
