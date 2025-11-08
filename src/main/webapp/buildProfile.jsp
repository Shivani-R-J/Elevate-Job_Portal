<%@ page contentType="text/html;charset=UTF-8" %>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Build Your Profile | Elevate</title>
    <link rel="icon" type="image/png" href="images/elevate_logo.png">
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

        /* Navbar */
        nav {
            background-image: linear-gradient(to right, #4b6cb7, #182848);
            padding: 12px 40px;
            color: white;
            display: flex;
            align-items: center;
            justify-content: space-between;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }

        .logo-container {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .logo-container img {
            height: 45px;
            width: 45px;
            border-radius: 50%;
            object-fit: cover;
        }

        .nav-logo {
            font-size: 26px;
            font-weight: 700;
            letter-spacing: 1px;
        }

        .tagline {
            font-size: 13px;
            opacity: 0.9;
        }

        /* Hero Section */
        .hero {
            text-align: center;
            padding: 40px 20px 20px;
        }

        .hero h1 {
            font-size: 32px;
            color: #2c3e50;
            margin-bottom: 8px;
        }

        .hero p {
            font-size: 15px;
            color: #666;
        }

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
            max-width: 450px;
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

        .form-group {
            margin-bottom: 18px;
        }

        label {
            font-size: 14px;
            font-weight: 500;
            margin-bottom: 6px;
            display: block;
        }

        input, textarea {
            width: 100%;
            padding: 10px;
            border: 1.5px solid #ccc;
            border-radius: 6px;
            font-size: 14px;
            transition: border-color 0.2s;
        }

        input:focus, textarea:focus {
            border-color: #4b6cb7;
            outline: none;
        }

        textarea {
            resize: vertical;
            min-height: 80px;
        }

        .submit-btn {
            width: 100%;
            padding: 10px;
            background-image: linear-gradient(to right, #4b6cb7, #182848);
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-weight: 600;
            font-size: 15px;
            transition: opacity 0.3s;
        }

        .submit-btn:hover {
            opacity: 0.9;
        }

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
    <h1>Build Your Profile</h1>
    <p>Provide details to strengthen your professional presence.</p>
</section>

<!-- Form -->
<div class="form-wrapper">
    <div class="form-container">
        <form action="BuildProfileServlet" method="post" enctype="multipart/form-data">
            <div class="form-group">
                <label>Education</label>
                <input type="text" name="education" placeholder="e.g. B.Tech in CSE" required>
            </div>

            <div class="form-group">
                <label>Experience (years)</label>
                <input type="number" name="experience_years" min="0" placeholder="Enter years of experience" required>
            </div>

            <div class="form-group">
                <label>Upload Resume (PDF only)</label>
                <input type="file" name="resume" accept=".pdf" required>
            </div>

            <div class="form-group">
                <label>Skills (comma separated)</label>
                <input type="text" name="skills" placeholder="e.g. Java, HTML, MySQL">
            </div>

            <button type="submit" class="submit-btn">Save Profile</button>
        </form>
    </div>
</div>

<footer>
    2025 Elevate | Built with care by Team Elevate
</footer>

</body>
</html>
