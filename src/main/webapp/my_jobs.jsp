<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*, model.Job" %>
<%
    if (session == null || session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Job> jobs = (List<Job>) request.getAttribute("jobs");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Posted Jobs | Recruiter Dashboard</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 30px;
            background: #f9f9f9;
        }
        h2 {
            color: #333;
            text-align: center;
        }
        table {
            border-collapse: collapse;
            width: 90%;
            margin: 20px auto;
            background: white;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        th, td {
            padding: 12px 15px;
            text-align: left;
        }
        th {
            background-color: #2d89ef;
            color: white;
        }
        tr:nth-child(even) {
            background-color: #f2f2f2;
        }
        .no-jobs {
            text-align: center;
            color: #888;
            margin-top: 50px;
        }
        a.btn {
            display: inline-block;
            padding: 8px 12px;
            background: #2d89ef;
            color: white;
            border-radius: 4px;
            text-decoration: none;
        }
        a.btn:hover {
            background: #1c64d1;
        }
    </style>
</head>
<body>

<h2>📋 My Posted Jobs</h2>

<% if (request.getAttribute("error") != null) { %>
<p style="color:red; text-align:center;"><%= request.getAttribute("error") %></p>
<% } %>

<% if (jobs == null || jobs.isEmpty()) { %>
<p class="no-jobs">You haven’t posted any jobs yet. <a href="post_job.jsp" class="btn">Post a Job</a></p>
<% } else { %>
<table>
    <tr>
        <th>Job ID</th>
        <th>Title</th>
        <th>Location</th>
        <th>Salary (₹)</th>
        <th>Status</th>
    </tr>

    <% for (Job job : jobs) { %>
    <tr>
        <td><%= job.getJobId() %></td>
        <td><%= job.getTitle() %></td>
        <td><%= job.getLocation() %></td>
        <td><%= job.getSalary() %></td>
        <td><%= job.getStatus() %></td>
        <td>
            <a href="ViewCandidatesServlet?jobId=<%= job.getJobId() %>" class="btn">View Applicants</a>
        </td>
    </tr>
    <% } %>
</table>
<% } %>
</body>
</html>
