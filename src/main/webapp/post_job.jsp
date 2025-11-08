<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Post Job | Elevate</title>
    <link rel="icon" type="image/png" href="images/elevate_logo.png">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }

        body { background: #f5f6fa; min-height: 100vh; display: flex; flex-direction: column; }

        /* Navbar */
        nav {
            background: linear-gradient(to right, #4b6cb7, #182848);
            padding: 15px 50px;
            display: flex;
            align-items: center;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }

        .logo-container { display: flex; align-items: center; gap: 12px; }
        .logo-container img { height: 45px; width: 45px; border-radius: 50%; object-fit: cover; }
        .nav-text { display: flex; flex-direction: column; }
        .nav-logo { font-size: 26px; font-weight: 700; color: #ffffff; letter-spacing: 1px; }
        .tagline { font-size: 13px; color: rgba(255, 255, 255, 0.9); }

        /* Main Content */
        .main-content { flex: 1; display: flex; align-items: center; justify-content: center; padding: 40px 20px; }

        .container {
            max-width: 700px; width: 100%; margin: 0 auto;
            padding: 50px 45px; background: #ffffff; border-radius: 12px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }

        .page-header { text-align: center; margin-bottom: 40px; }
        .container h2 { color: #2c3e50; font-size: 32px; font-weight: 700; margin-bottom: 8px; }
        .container .subtitle { color: #666; font-size: 15px; font-weight: 300; }

        .form-group { margin-bottom: 25px; }
        label {
            display: block; font-size: 14px; font-weight: 600; margin-bottom: 8px; color: #333;
        }

        input[type="text"], input[type="number"], textarea {
            width: 100%; padding: 14px 16px; border: 2px solid #e0e0e0;
            border-radius: 12px; font-size: 15px; transition: all 0.3s ease; background: #fafafa;
        }

        input:focus, textarea:focus {
            border-color: #4b6cb7; outline: none; background: white;
            box-shadow: 0 4px 12px rgba(75, 108, 183, 0.15); transform: translateY(-2px);
        }

        input::placeholder, textarea::placeholder { color: #aaa; }
        textarea { min-height: 120px; resize: vertical; }

        input[type="number"] {
            -moz-appearance: textfield;
        }
        input[type="number"]::-webkit-outer-spin-button,
        input[type="number"]::-webkit-inner-spin-button {
            -webkit-appearance: none; margin: 0;
        }

        button {
            width: 100%; padding: 15px; background: linear-gradient(to right, #4b6cb7, #182848);
            color: white; border: none; border-radius: 12px; cursor: pointer;
            font-weight: 600; font-size: 16px; transition: all 0.3s ease; margin-top: 10px;
        }
        button:hover { opacity: 0.9; transform: translateY(-2px); }

        .back-link { text-align: center; margin-top: 25px; }
        .back-link a {
            text-decoration: none; color: #4b6cb7; font-weight: 600; font-size: 15px;
            transition: all 0.3s; display: inline-block;
        }
        .back-link a:hover { color: #182848; transform: translateX(-5px); }

        /* Footer */
        footer { text-align: center; background: #182848; color: white; padding: 12px 0; font-size: 13px; }

        /* Responsive */
        @media (max-width: 768px) {
            nav { padding: 12px 20px; }
            .nav-logo { font-size: 24px; }
            .container { padding: 40px 30px; max-width: 95%; }
            .container h2 { font-size: 28px; }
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
    <div class="container">
        <div class="page-header">
            <h2>Post a Job</h2>
            <p class="subtitle">Find the perfect candidate for your team</p>
        </div>

        <form action="PostJobServlet" method="post">
            <div class="form-group">
                <label>Job Title</label>
                <input type="text" name="title" placeholder="e.g. Senior Java Developer" required>
            </div>

            <div class="form-group">
                <label>Job Description</label>
                <textarea name="description" placeholder="Describe the role, responsibilities, and requirements..."></textarea>
            </div>

            <div class="form-group">
                <label>Location</label>
                <input type="text" name="location" placeholder="e.g. Bangalore, Karnataka">
            </div>

            <div class="form-group">
                <label>Salary (₹)</label>
                <input type="number" name="salary" step="0.01" placeholder="Enter monthly salary">
            </div>

            <div class="form-group">
                <label>Required Skills (comma separated)</label>
                <input type="text" name="skills" placeholder="Java, MySQL, HTML, Spring Boot">
            </div>

            <button type="submit">Post Job</button>
        </form>

        <div class="back-link">
            <a href="recruiter_dashboard.jsp">← Back to Dashboard</a>
        </div>
    </div>
</div>

<footer>
    © 2025 Elevate | Built with care by Team Elevate
</footer>

</body>
</html>
