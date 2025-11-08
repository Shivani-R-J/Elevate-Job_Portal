<%@ page import="dao.ApplicationDAO, java.util.*, model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    User recruiter = (User) session.getAttribute("user");
    Integer recruiterId = (recruiter != null) ? recruiter.getUserId() : null;

    if (recruiterId == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    ApplicationDAO dao = new ApplicationDAO();
    List<Map<String, Object>> apps = dao.getApplicationsByRecruiter(recruiterId);
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Applications Received | Elevate</title>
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
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        }

        .logo-container {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .logo-container img {
            height: 35px;
            width: 35px;
            border-radius: 50%;
            object-fit: cover;
        }

        .nav-text {
            display: flex;
            flex-direction: column;
            color: #fff;
        }

        .nav-logo {
            font-size: 24px;
            font-weight: 700;
            letter-spacing: 1px;
        }

        .tagline {
            font-size: 13px;
            color: rgba(255, 255, 255, 0.85);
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
            font-size: 34px;
            font-weight: 700;
            margin-bottom: 8px;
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
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
        }

        /* No Data */
        .no-data {
            text-align: center;
            padding: 60px 20px;
            color: #555;
        }

        .no-data h3 {
            font-size: 20px;
            font-weight: 600;
            margin-bottom: 10px;
        }

        .no-data p {
            color: #777;
            font-size: 15px;
        }

        /* Table */
        .table-wrapper {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
        }

        th {
            background: linear-gradient(to right, #4b6cb7, #4b6cb7);
            color: #fff;
            padding: 16px 20px;
            text-align: left;
            font-weight: 600;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 0.4px;
        }

        th:first-child { border-radius: 12px 0 0 0; }
        th:last-child { border-radius: 0 12px 0 0; }

        td {
            padding: 18px 20px;
            border-bottom: 1px solid #e0e0e0;
            color: #333;
            font-size: 15px;
        }

        tr:last-child td {
            border-bottom: none;
        }

        tr:hover td {
            background: #f9fafc;
        }

        /* Status Badge */
        .status-badge {
            display: inline-block;
            padding: 6px 14px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 600;
            text-transform: capitalize;
        }

        .status-badge.pending {
            background: #fff3cd;
            color: #856404;
        }

        .status-badge.shortlisted {
            background: #d4edda;
            color: #155724;
        }

        .status-badge.rejected {
            background: #f8d7da;
            color: #721c24;
        }

        /* Buttons */
        .action-buttons {
            display: flex;
            gap: 10px;
            justify-content: center;
        }

        button {
            padding: 8px 16px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
            font-size: 13px;
            transition: all 0.3s ease;
            color: white;
        }

        button[name="status"][value="Shortlisted"] {
            background: #28a745;
        }

        button[name="status"][value="Shortlisted"]:hover {
            background: #218838;
            transform: translateY(-2px);
        }

        button[name="status"][value="Rejected"] {
            background: #dc3545;
        }

        button[name="status"][value="Rejected"]:hover {
            background: #c82333;
            transform: translateY(-2px);
        }

        /* Footer */
        footer {
            text-align: center;
            background: #182848;
            color: white;
            padding: 12px 0;
            font-size: 13px;
        }

        /* Responsive */
        @media (max-width: 768px) {
            nav { padding: 12px 20px; }
            .nav-logo { font-size: 22px; }
            .main-content { padding: 30px 20px; }
            .container { padding: 25px 20px; }
            th, td { padding: 12px 10px; }
            .action-buttons { flex-direction: column; }
            button { width: 100%; }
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
        <h2>Applications Received</h2>
        <p>Review and manage candidate applications</p>
    </div>

    <div class="container">
        <%
            if (apps == null || apps.isEmpty()) {
        %>
        <div class="no-data">
            <h3>No applications received yet.</h3>
            <p>Once candidates apply to your posted jobs, their details will appear here.</p>
        </div>
        <%
        } else {
        %>
        <div class="table-wrapper">
            <table>
                <thead>
                <tr>
                    <th>Candidate Name</th>
                    <th>Job Title</th>
                    <th>Expected Salary</th>
                    <th>Availability</th>
                    <th>Experience (Years)</th>
                    <th>Skills</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <%
                    for (Map<String, Object> app : apps) {
                        String status = app.get("status") != null ? app.get("status").toString().toLowerCase() : "pending";
                %>
                <tr>
                    <td><strong><%= app.get("candidate_name") %></strong></td>
                    <td><%= app.get("job_title") %></td>
                    <td>₹ <%= app.get("expected_salary") %></td>
                    <td><%= app.get("availability") %></td>
                    <td><%= app.get("experience_years") %></td>
                    <td><%= app.get("skills") %></td>
                    <td>
                        <span class="status-badge <%= status %>">
                            <%= app.get("status") %>
                        </span>
                    </td>
                    <td>
                        <form action="UpdateApplicationStatusServlet" method="post" style="display:inline;">
                            <input type="hidden" name="applicationId" value="<%= app.get("application_id") %>">
                            <div class="action-buttons">
                                <button type="submit" name="status" value="Shortlisted">Shortlist</button>
                                <button type="submit" name="status" value="Rejected">Reject</button>
                            </div>
                        </form>
                    </td>
                </tr>
                <%
                    }
                %>
                </tbody>
            </table>
        </div>
        <%
            }
        %>
    </div>
</div>

<footer>
    © 2025 Elevate | Built with care by Team Elevate
</footer>
</body>
</html>
