<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    List<Map<String, String>> candidatesList = (List<Map<String, String>>) request.getAttribute("candidates");
    String jobIdStr = request.getParameter("jobId");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Candidates | Elevate</title>
    <link rel="icon" type="image/png" href="images/elevate_logo.png">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <style>
        * {
            margin: 0; padding: 0; box-sizing: border-box;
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
            height: 30px;
            width: 30px;
            border-radius: 50%;
            object-fit: cover;
        }

        .nav-text {
            display: flex;
            flex-direction: column;
        }

        .nav-logo {
            font-size: 24px;
            font-weight: 700;
            color: #ffffff;
            letter-spacing: 1px;
        }

        .tagline {
            font-size: 13px;
            color: rgba(255, 255, 255, 0.9);
        }

        /* Main Content */
        .main-content {
            flex: 1;
            padding: 40px 50px;
        }

        .page-header {
            text-align: center;
            margin-bottom: 35px;
        }

        .page-header h2 {
            color: #2c3e50;
            font-size: 36px;
            font-weight: 700;
            margin-bottom: 10px;
        }

        .page-header p {
            color: #666;
            font-size: 16px;
        }

        /* Container */
        .container {
            background: #ffffff;
            border-radius: 12px;
            padding: 40px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }

        /* No Candidates */
        .no-data {
            text-align: center;
            padding: 60px 20px;
        }

        .no-data p {
            font-size: 18px;
            color: #666;
            margin-bottom: 25px;
        }

        /* Candidate Cards */
        .candidates-list {
            display: flex;
            flex-direction: column;
            gap: 25px;
        }

        .candidate-card {
            background: #ffffff;
            border: 2px solid #e0e0e0;
            border-radius: 12px;
            padding: 25px;
            transition: all 0.3s ease;
        }

        .candidate-card:hover {
            border-color: #4b6cb7;
            box-shadow: 0 8px 20px rgba(75, 108, 183, 0.15);
        }

        .candidate-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 2px solid #f0f0f0;
        }

        .candidate-name-section {
            flex: 1;
        }

        .candidate-name {
            font-size: 22px;
            font-weight: 700;
            color: #2c3e50;
            margin-bottom: 5px;
        }

        .candidate-email {
            font-size: 14px;
            color: #666;
        }

        .status-badge {
            padding: 8px 16px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 600;
            text-transform: uppercase;
        }

        .status-badge.pending { background: #fff3cd; color: #856404; }
        .status-badge.shortlisted { background: #d4edda; color: #155724; }
        .status-badge.rejected { background: #f8d7da; color: #721c24; }

        .candidate-details {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 15px;
            margin-bottom: 20px;
        }

        .detail-item {
            display: flex;
            align-items: flex-start;
            gap: 10px;
        }

        .detail-label {
            font-size: 12px;
            color: #888;
            font-weight: 500;
            text-transform: uppercase;
            margin-bottom: 3px;
        }

        .detail-value {
            font-size: 15px;
            color: #333;
            font-weight: 500;
        }

        .detail-value.highlight {
            color: #4b6cb7;
            font-weight: 600;
        }

        /* Resume Link */
        .resume-link {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 8px 16px;
            background: #f0f0f0;
            color: #333;
            text-decoration: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 500;
            margin-bottom: 15px;
            transition: all 0.3s ease;
        }

        .resume-link:hover {
            background: #e0e0e0;
            transform: translateY(-2px);
        }

        /* Action Buttons */
        .action-buttons {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
        }

        .status-btn {
            padding: 10px 20px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
            font-size: 14px;
            transition: all 0.3s ease;
        }

        .status-btn.shortlist { background: #28a745; color: white; }
        .status-btn.shortlist:hover { background: #218838; transform: translateY(-2px); }

        .status-btn.reject { background: #dc3545; color: white; }
        .status-btn.reject:hover { background: #c82333; transform: translateY(-2px); }

        /* Back Button */
        .back-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 12px 24px;
            background: linear-gradient(to right, #4b6cb7, #182848);
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-weight: 600;
            font-size: 15px;
            transition: all 0.3s ease;
            margin-top: 30px;
        }

        .back-btn:hover { opacity: 0.9; transform: translateY(-2px); }

        .back-btn-container { text-align: center; }

        footer {
            text-align: center;
            background: #182848;
            color: white;
            padding: 12px 0;
            font-size: 13px;
        }

        /* Responsive */
        @media (max-width: 768px) {
            nav { padding: 12px 20px; flex-direction: column; gap: 15px; }
            .nav-logo { font-size: 22px; }
            .main-content { padding: 30px 20px; }
            .page-header h2 { font-size: 28px; }
            .container { padding: 25px 20px; }
            .candidate-header { flex-direction: column; align-items: flex-start; gap: 15px; }
            .candidate-details { grid-template-columns: 1fr; }
            .action-buttons { flex-direction: column; }
            .status-btn { width: 100%; }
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
</nav>

<!-- Main Content -->
<div class="main-content">
    <div class="page-header">
        <h2>Candidate Applications</h2>
        <p>Job ID: <%= jobIdStr %></p>
    </div>

    <div class="container">
        <% if (candidatesList == null || candidatesList.isEmpty()) { %>
        <div class="no-data">
            <p>No candidates have applied for this position yet.</p>
            <a href="recruiter_dashboard.jsp" class="back-btn">Back to Dashboard</a>
        </div>
        <% } else { %>

        <div class="candidates-list">
            <% for (Map<String, String> app : candidatesList) {
                String status = app.get("status");
                String statusClass = "pending";
                if ("shortlisted".equalsIgnoreCase(status)) statusClass = "shortlisted";
                else if ("rejected".equalsIgnoreCase(status)) statusClass = "rejected";
            %>
            <div class="candidate-card">
                <div class="candidate-header">
                    <div class="candidate-name-section">
                        <div class="candidate-name"><%= app.get("name") %></div>
                        <div class="candidate-email"><%= app.get("email") %></div>
                    </div>
                    <span class="status-badge <%= statusClass %>">
                        <%= status != null ? status : "Pending" %>
                    </span>
                </div>

                <div class="candidate-details">
                    <div>
                        <div class="detail-label">Expected Salary</div>
                        <div class="detail-value highlight">₹ <%= app.get("expected_salary") %></div>
                    </div>
                    <div>
                        <div class="detail-label">Availability</div>
                        <div class="detail-value"><%= app.get("availability") %></div>
                    </div>
                    <div>
                        <div class="detail-label">Experience</div>
                        <div class="detail-value"><%= app.get("experience_years") %> years</div>
                    </div>
                    <div>
                        <div class="detail-label">Skills</div>
                        <div class="detail-value"><%= app.get("skills") %></div>
                    </div>
                </div>

                <% if (app.get("resume_url") != null && !app.get("resume_url").isEmpty()) { %>
                <a href="<%= app.get("resume_url") %>" target="_blank" class="resume-link">View Resume</a>
                <% } %>

                <form action="UpdateApplicationStatusServlet" method="post">
                    <input type="hidden" name="applicationId" value="<%= app.get("app_id") %>">
                    <div class="action-buttons">
                        <button type="submit" name="status" value="shortlisted" class="status-btn shortlist">Shortlist</button>
                        <button type="submit" name="status" value="rejected" class="status-btn reject">Reject</button>
                    </div>
                </form>
            </div>
            <% } %>
        </div>

        <div class="back-btn-container">
            <a href="recruiter_dashboard.jsp" class="back-btn">Back to Dashboard</a>
        </div>
        <% } %>
    </div>
</div>

<footer>
    © 2025 Elevate | Built with care by Team Elevate
</footer>

</body>
</html>
