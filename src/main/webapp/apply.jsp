<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="dao.JobDAO, model.Job" %>
<%
    int jobId = Integer.parseInt(request.getParameter("jobId"));
    JobDAO dao = new JobDAO();
    Job job = dao.getJobById(jobId);
%>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Apply for <%= job.getTitle() %> | Elevate</title>
    <link rel="icon" type="image/png" href="images/elevate_logo.png">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }

        body {
            background-color: #f5f6fa;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            color: #333;
        }

        /* Navbar */
        nav {
            background-image: linear-gradient(to right, #4b6cb7, #182848);
            padding: 8px 25px;
            color: white;
            display: flex;
            align-items: center;
            justify-content: space-between;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }


        .logo-container { display: flex; align-items: center; gap: 10px; }
        .logo-container img { height: 35px; width: 35px; border-radius: 50%; object-fit: cover; }
        .nav-logo { font-size: 26px; font-weight: 700; letter-spacing: 1px; }
        .tagline { font-size: 13px; opacity: 0.9; }

        /* Hero Section */
        .hero {
            text-align: center;
            padding: 40px 20px 20px;
        }
        .hero h1 { font-size: 32px; color: #2c3e50; margin-bottom: 8px; }
        .hero p { font-size: 15px; color: #666; }

        /* Form Section */
        .form-wrapper {
            display: flex;
            justify-content: center;
            align-items: center;
            flex: 1;
            padding: 30px 20px;
        }

        .form-container {
            background: white;
            border-radius: 12px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            padding: 35px 30px;
            width: 100%;
            max-width: 500px;
        }

        .form-container h2 {
            text-align: center;
            color: #182848;
            margin-bottom: 8px;
        }

        .form-container p {
            text-align: center;
            color: #777;
            font-size: 14px;
            margin-bottom: 25px;
        }

        .job-header {
            background: #f0f0f0;
            color: #333;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 25px;
        }

        .job-header h3 { font-size: 20px; font-weight: 600; margin-bottom: 5px; }
        .job-header p { font-size: 14px; opacity: 0.8; }

        .form-group { margin-bottom: 18px; }
        label { display: block; font-size: 14px; font-weight: 500; margin-bottom: 6px; }
        input, select, textarea {
            width: 100%;
            padding: 10px;
            border: 1.5px solid #ccc;
            border-radius: 6px;
            font-size: 14px;
            transition: border-color 0.2s;
        }
        input:focus, select:focus, textarea:focus {
            border-color: #4b6cb7;
            outline: none;
        }
        textarea { min-height: 80px; resize: vertical; }
        select { cursor: pointer; }

        .checkbox-wrapper {
            display: flex;
            align-items: center;
            gap: 10px;
            margin: 15px 0;
        }
        .checkbox-wrapper input { transform: scale(1.2); accent-color: #4b6cb7; }
        .checkbox-wrapper label { font-weight: 500; }

        .submit-btn {
            width: 100%;
            padding: 12px;
            background-image: linear-gradient(to right, #4b6cb7, #182848);
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-weight: 600;
            font-size: 15px;
            transition: opacity 0.3s;
        }
        .submit-btn:hover { opacity: 0.9; }

        footer {
            text-align: center;
            background-color: #182848;
            color: white;
            padding: 12px 0;
            font-size: 13px;
        }

        @media (max-width: 768px) {
            nav { padding: 12px 20px; }
            .nav-logo { font-size: 22px; }
            .form-container { padding: 25px 20px; max-width: 95%; }
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav>
    <div class="logo-container">
        <img src="images/elevate_logo.png" alt="Elevate Logo">
        <div>
            <div class="nav-logo">ELEVATE</div>
            <div class="tagline">Raise Higher</div>
        </div>
    </div>
</nav>

<!-- Hero -->
<section class="hero">
    <h1>Apply for Job</h1>
    <p>Fill in your details to submit your application.</p>
</section>

<!-- Form -->
<div class="form-wrapper">
    <div class="form-container">
        <div class="job-header">
            <h3><%= job.getTitle() %></h3>
            <p>Recruiter: <%= job.getRecruiterName() %></p>
        </div>

        <form action="ApplyServlet" method="post">
            <input type="hidden" name="jobId" value="<%= jobId %>">

            <div class="form-group">
                <label>Expected Salary</label>
                <input type="number" name="expected_salary" placeholder="Enter expected salary" required>
            </div>

            <div class="form-group">
                <label>Availability</label>
                <select name="availability" required>
                    <option value="">Select availability</option>
                    <option>Immediate</option>
                    <option>15 days</option>
                    <option>30 days</option>
                    <option>45 days</option>
                </select>
            </div>


            <div class="checkbox-wrapper">
                <input type="checkbox" id="attach_resume" name="attach_resume" checked>
                <label for="attach_resume">Attach my profile & resume</label>
            </div>

            <button type="submit" class="submit-btn">Submit Application</button>
        </form>
    </div>
</div>

<footer>
    2025 Elevate | Built with care by Team Elevate
</footer>

</body>
</html>
