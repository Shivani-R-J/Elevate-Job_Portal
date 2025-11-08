<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Elevate | Register</title>
    <link rel="icon" type="image/png" href="images/elevate_logo.png">
    <style>
        /* Same CSS as before, copy from your original page */
        /* Navbar, hero, form styling, footer etc. */
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }
        body { background-color: #f5f6fa; color: #333; min-height: 100vh; display: flex; flex-direction: column; }
        nav { background-image: linear-gradient(to right, #4b6cb7, #182848); padding: 12px 40px; color: white; display: flex; align-items: center; justify-content: space-between; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        .logo-container { display: flex; align-items: center; gap: 10px; }
        .logo-container img { height: 45px; width: 45px; border-radius: 50%; object-fit: cover; }
        .nav-logo { font-size: 26px; font-weight: 700; letter-spacing: 1px; }
        .tagline { font-size: 13px; opacity: 0.9; }
        .hero { text-align: center; padding: 60px 20px 30px; background-color: white; border-bottom: 1px solid #e0e0e0; }
        .hero h1 { font-size: 36px; color: #2c3e50; margin-bottom: 10px; }
        .hero p { color: #666; font-size: 16px; line-height: 1.6; }
        .form-wrapper { display: flex; justify-content: center; align-items: center; flex: 1; padding: 40px 20px; }
        .form-container { background: white; border-radius: 12px; box-shadow: 0 5px 15px rgba(0,0,0,0.1); padding: 40px 35px; width: 100%; max-width: 400px; }
        .form-container h2 { text-align: center; color: #182848; margin-bottom: 8px; }
        .form-container p { text-align: center; color: #777; font-size: 14px; margin-bottom: 25px; }
        .form-group { margin-bottom: 18px; }
        label { font-size: 14px; font-weight: 500; margin-bottom: 6px; display: block; }
        input { width: 100%; padding: 10px; border: 1.5px solid #ccc; border-radius: 6px; font-size: 14px; transition: border-color 0.2s; }
        input:focus { border-color: #4b6cb7; outline: none; }
        .role-group { display: flex; justify-content: space-between; margin-top: 10px; }
        .role-option { flex: 1; text-align: center; font-size: 14px; }
        .role-option input { margin-right: 5px; }
        .submit-btn { width: 100%; padding: 10px; background-image: linear-gradient(to right, #4b6cb7, #182848); color: white; border: none; border-radius: 6px; cursor: pointer; font-weight: 600; font-size: 15px; transition: opacity 0.3s; }
        .submit-btn:hover { opacity: 0.9; }
        .toggle-container { text-align: center; margin-top: 15px; font-size: 14px; }
        .toggle-container button { background: none; border: none; color: #4b6cb7; cursor: pointer; font-weight: 500; }
        footer { text-align: center; background-color: #182848; color: white; padding: 12px 0; font-size: 13px; }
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

<!-- Hero Section -->
<section class="hero">
    <h1>Welcome to Elevate</h1>
    <p>Join us and take your next big step toward success.</p>
</section>

<!-- Register Form Section -->
<div class="form-wrapper">
    <div class="form-container">
        <h2>Sign Up</h2>
        <p>Create your account</p>

        <form action="RegisterServlet" method="post">
            <div class="form-group">
                <label for="reg-name">Full Name</label>
                <input type="text" id="reg-name" name="name" placeholder="Your name" required>
            </div>

            <div class="form-group">
                <label for="reg-email">Email</label>
                <input type="email" id="reg-email" name="email" placeholder="you@example.com" required>
            </div>

            <div class="form-group">
                <label for="reg-password">Password</label>
                <input type="password" id="reg-password" name="password" placeholder="Create password" required>
            </div>

            <div class="form-group">
                <label>Role</label>
                <div class="role-group">
                    <label class="role-option">
                        <input type="radio" name="role" value="candidate" checked> Candidate
                    </label>
                    <label class="role-option">
                        <input type="radio" name="role" value="recruiter"> Recruiter
                    </label>
                </div>
            </div>

            <button type="submit" class="submit-btn">Register</button>
        </form>

        <div class="toggle-container">
            <p>Already have an account? <a href="login.jsp" style="color:#4b6cb7; text-decoration:none;">Login</a></p>
        </div>
    </div>
</div>

<footer>
    2025 Elevate | Built with care by Team Elevate
</footer>

</body>
</html>
