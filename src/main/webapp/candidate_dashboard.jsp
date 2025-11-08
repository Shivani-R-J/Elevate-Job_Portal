<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Job" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Candidate Dashboard | Elevate</title>
    <link rel="icon" type="image/png" href="images/elevate_logo.png">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            background: #f5f6fa;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* Navbar */
        nav {
            background: linear-gradient(to right, #4b6cb7, #182848);
            padding: 15px 50px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }

        .logo-container {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .logo-container img {
            height: 45px;
            width: 45px;
            border-radius: 50%;
            object-fit: cover;
        }

        .nav-text { display: flex; flex-direction: column; }
        .nav-logo { font-size: 26px; font-weight: 700; color: #ffffff; letter-spacing: 1px; }
        .tagline { font-size: 13px; color: rgba(255, 255, 255, 0.9); }

        .nav-actions {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .nav-btn {
            padding: 10px 20px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            font-size: 14px;
            transition: all 0.3s ease;
            border: none;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .profile-btn {
            background: #ffffff;
            color: #4b6cb7;
            border: 2px solid #ffffff;
        }
        .profile-btn:hover { background: #f0f0f0; transform: translateY(-2px); }

        .refresh-btn {
            background: rgba(255, 255, 255, 0.15);
            color: white;
            border: 2px solid rgba(255, 255, 255, 0.3);
        }
        .refresh-btn:hover { background: rgba(255, 255, 255, 0.25); transform: translateY(-2px); }

        .logout-btn {
            background: rgba(220, 53, 69, 0.9);
            color: white;
            border: 2px solid transparent;
        }
        .logout-btn:hover { background: rgba(200, 35, 51, 1); transform: translateY(-2px); }

        /* Main Content */
        .main-content { flex: 1; padding: 40px 50px; }
        .dashboard-header { text-align: center; margin-bottom: 35px; }
        .dashboard-header h2 { color: #2c3e50; font-size: 36px; font-weight: 700; margin-bottom: 10px; }
        .dashboard-header p { color: #666; font-size: 16px; }

        /* Alerts */
        .alert {
            padding: 15px 20px;
            border-radius: 12px;
            margin-bottom: 25px;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 12px;
            animation: slideDown 0.4s ease;
        }

        @keyframes slideDown {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .alert.success { background: #d4edda; color: #155724; border: 1px solid #c3e6cb; }
        .alert.warning { background: #fff3cd; color: #856404; border: 1px solid #ffeeba; }
        .alert.error { background: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; }

        /* Jobs Container */
        .jobs-container {
            background: #ffffff;
            border-radius: 12px;
            padding: 40px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }

        .no-jobs { text-align: center; padding: 60px 20px; }
        .no-jobs p { font-size: 18px; color: #666; margin-bottom: 20px; }
        .no-jobs a {
            display: inline-block;
            padding: 12px 30px;
            background: linear-gradient(to right, #4b6cb7, #182848);
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        .no-jobs a:hover { opacity: 0.9; transform: translateY(-2px); }

        /* Table */
        .table-wrapper { overflow-x: auto; }
        table { width: 100%; border-collapse: separate; border-spacing: 0; }
        th {
            background: linear-gradient(to right, #4b6cb7, #4b6cb7);
            color: white;
            padding: 18px 20px;
            text-align: left;
            font-weight: 600;
            font-size: 14px;
            letter-spacing: 0.5px;
        }
        th:first-child { border-radius: 12px 0 0 0; }
        th:last-child { border-radius: 0 12px 0 0; }
        td { padding: 20px; border-bottom: 1px solid #e0e0e0; font-size: 15px; color: #333; }
        tr:last-child td { border-bottom: none; }
        tr:hover td { background: #f8f9fa; }

        /* Buttons */
        .apply-btn {
            padding: 10px 24px;
            background: linear-gradient(to right, #4b6cb7, #4b6cb7);
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
            font-size: 14px;
            transition: all 0.3s ease;
        }
        .apply-btn:hover { opacity: 0.9; transform: translateY(-2px); }

        /* Status badges */
        .status-badge {
            display: inline-block;
            padding: 6px 14px;
            border-radius: 20px;
            font-weight: 600;
            font-size: 13px;
            text-transform: capitalize;
        }
        .status-applied { background: #ffeeba; color: #856404; }
        .status-shortlisted { background: #d4edda; color: #155724; }
        .status-rejected { background: #f8d7da; color: #721c24; }

        /* Footer */
        footer { text-align: center; background: #182848; color: white; padding: 12px 0; font-size: 13px; }

        /* Responsive */
        @media (max-width: 768px) {
            nav { padding: 12px 20px; flex-direction: column; gap: 15px; }
            .main-content { padding: 30px 20px; }
            .dashboard-header h2 { font-size: 28px; }
            table { font-size: 14px; }
            th, td { padding: 12px 10px; }
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav>
    <div class="logo-container">
        <img src="images/elevate_logo.png" alt="Elevate Logo">
        <div class="nav-text">
            <div class="nav-logo">ELEVATE</div>
            <div class="tagline">Raise Higher</div>
        </div>
    </div>
    <div class="nav-actions">
        <a href="ViewCandidateProfileServlet" class="nav-btn profile-btn">View/Edit Profile</a>
        <a href="JobsServlet" class="nav-btn refresh-btn">Refresh Jobs</a>
        <a href="logout.jsp" class="nav-btn logout-btn">Logout</a>
    </div>
</nav>

<!-- Main Content -->
<div class="main-content">
    <div class="dashboard-header">
        <h2>Candidate Dashboard</h2>
        <p>Explore opportunities and take the next step in your career</p>
    </div>

    <%-- Feedback messages --%>
    <%
        String appliedMsg = request.getParameter("Applied");
        String errorMsg = request.getParameter("error");
        if ("1".equals(appliedMsg)) {
    %>
    <div class="alert success">Applied successfully! The recruiter will review your application.</div>
    <% } else if ("exists".equals(appliedMsg)) { %>
    <div class="alert warning">You have already applied to this job.</div>
    <% } if ("db".equals(errorMsg)) { %>
    <div class="alert error">Database error. Please try again later.</div>
    <% } %>

    <div class="jobs-container">
        <%
            List<Job> jobs = (List<Job>) request.getAttribute("jobs");
            if (jobs == null || jobs.isEmpty()) {
        %>
        <div class="no-jobs">
            <p>No jobs loaded yet.</p>
            <a href="JobsServlet">Load Available Jobs</a>
        </div>
        <% } else { %>
        <div class="table-wrapper">
            <table>
                <thead>
                <tr>
                    <th>Job Title</th>
                    <th>Location</th>
                    <th>Salary</th>
                    <th>Status</th>
                </tr>
                </thead>
                <tbody>
                <% for (Job j : jobs) { %>
                <tr>
                    <td><strong><%= j.getTitle() %></strong></td>
                    <td><%= j.getLocation() %></td>
                    <td>₹ <%= j.getSalary() %></td>
                    <td>
                        <% if ("Not Applied".equalsIgnoreCase(j.getStatus())) { %>
                        <form action="apply_job.jsp" method="get" style="display:inline;">
                            <input type="hidden" name="jobId" value="<%= j.getJobId() %>">
                            <button type="submit" class="apply-btn">Apply Now</button>
                        </form>
                        <% } else {
                            String status = j.getStatus();
                            String badgeClass =
                                    "Shortlisted".equalsIgnoreCase(status) ? "status-shortlisted" :
                                            "Rejected".equalsIgnoreCase(status) ? "status-rejected" :
                                                    "Applied".equalsIgnoreCase(status) ? "status-applied" : "";
                        %>
                        <span class="status-badge <%= badgeClass %>"><%= status %></span>
                        <% } %>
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
