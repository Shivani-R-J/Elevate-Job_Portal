<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="dao.JobDAO, model.Job, model.User" %>

<%
    // ✅ Verify user session
    HttpSession userSession = request.getSession(false);
    if (userSession == null || userSession.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    User user = (User) userSession.getAttribute("user");

    // ✅ Get jobId safely
    String jobIdParam = request.getParameter("jobId");
    int jobId = -1;
    Job job = null;

    if (jobIdParam != null && !jobIdParam.isEmpty()) {
        try {
            jobId = Integer.parseInt(jobIdParam);
            JobDAO dao = new JobDAO();
            job = dao.getJobById(jobId);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // ✅ Handle invalid jobId
    if (job == null) {
        out.println("<h3 style='color:red;text-align:center;margin-top:50px;'>Invalid Job. Please go back and try again.</h3>");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Apply for Job | Elevate</title>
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
            background-color: #f5f6fa;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            color: #333;
        }

        nav {
            background: linear-gradient(to right, #4b6cb7, #182848);
            padding: 10px 40px;
            color: white;
            display: flex;
            align-items: center;
            gap: 12px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }

        .logo-container {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .logo-container img {
            height: 40px;
            width: 40px;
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
            letter-spacing: 1px;
        }

        .tagline {
            font-size: 13px;
            opacity: 0.9;
        }

        .form-wrapper {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 40px 20px;
        }

        .form-container {
            background-color: #fff;
            border-radius: 12px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            padding: 40px 35px;
            width: 100%;
            max-width: 550px;
        }

        .form-header {
            text-align: center;
            margin-bottom: 30px;
        }

        .form-container h2 {
            font-size: 26px;
            margin-bottom: 6px;
            color: #182848;
            font-weight: 700;
        }

        .form-container h3 {
            font-size: 18px;
            color: #4b6cb7;
            margin-bottom: 5px;
            font-weight: 600;
        }

        .subtitle {
            font-size: 14px;
            color: #666;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 6px;
            color: #333;
        }

        input, select {
            width: 100%;
            padding: 12px 14px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 14px;
            background: #fafafa;
            transition: all 0.3s ease;
        }

        input:focus, select:focus {
            border-color: #4b6cb7;
            outline: none;
            background: white;
            box-shadow: 0 2px 8px rgba(75, 108, 183, 0.15);
        }

        button {
            width: 100%;
            padding: 14px;
            background: linear-gradient(to right, #4b6cb7, #182848);
            color: white;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            font-size: 16px;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 10px;
        }

        button:hover {
            opacity: 0.9;
            transform: translateY(-2px);
        }

        .back-link {
            text-align: center;
            margin-top: 20px;
        }

        .back-link a {
            text-decoration: none;
            color: #4b6cb7;
            font-weight: 600;
            font-size: 14px;
            transition: all 0.3s;
        }

        .back-link a:hover {
            color: #182848;
        }

        footer {
            text-align: center;
            background-color: #182848;
            color: white;
            padding: 12px 0;
            font-size: 13px;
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

<!-- Form Section -->
<div class="form-wrapper">
    <div class="form-container">
        <div class="form-header">
            <h2>Apply for Job</h2>
            <h3><%= job.getTitle() %></h3>
            <p class="subtitle">Fill in your details to apply</p>
        </div>

        <form action="ApplyServlet" method="post">
            <!-- ✅ Hidden field to send correct jobId -->
            <input type="hidden" name="jobId" value="<%= job.getJobId() %>">

            <div class="form-group">
                <label>Expected Salary (₹)</label>
                <input type="number" name="expected_salary" step="0.0" placeholder="Enter expected salary" required>
            </div>

            <div class="form-group">
                <label>Availability</label>
                <select name="availability" required>
                    <option value="">-- Select --</option>
                    <option value="Immediate">Immediate</option>
                    <option value="1 Month">1 Month</option>
                    <option value="3 Months">3 Months</option>
                </select>
            </div>

            <div class="form-group">
                <label>Work Experience (Years)</label>
                <input type="number" name="experience_years" min="0" step="0.1" placeholder="Enter total years of experience" required>
            </div>

            <div class="form-group">
                <label>Skills</label>
                <input type="text" name="skills" placeholder="e.g. Java, Spring Boot, MySQL" required>
            </div>

            <button type="submit">Submit Application</button>
        </form>

        <div class="back-link">
            <a href="candidate_dashboard.jsp">← Back to Dashboard</a>
        </div>
    </div>
</div>

<footer>
    © 2025 Elevate | Built with care by Team Elevate
</footer>

</body>
</html>
