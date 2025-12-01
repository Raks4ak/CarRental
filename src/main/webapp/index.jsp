<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Car Rental System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <nav class="navbar">
        <div class="logo">CarRental</div>
        <div class="nav-links">
            <a href="index.jsp">Home</a>
            <a href="login.jsp">Login</a>
            <a href="register.jsp">Register</a>
            <a href="admin/login.jsp">Admin</a>
        </div>
    </nav>

    <div class="container" style="text-align: center; padding: 4rem 0;">
        <h1 style="font-size: 3rem; color: #1A73E8; margin-bottom: 1rem;">Drive Your Dreams</h1>
        <p style="font-size: 1.2rem; color: #666; margin-bottom: 2rem;">Premium car rental service at affordable prices. Choose from our wide range of vehicles.</p>
        <a href="login.jsp" class="btn btn-primary">Browse Cars</a>
    </div>

    <div class="container">
        <h2 style="text-align: center; margin-bottom: 2rem;">Why Choose Us?</h2>
        <div style="display: flex; gap: 2rem; justify-content: center;">
            <div style="background: #fff; padding: 2rem; border-radius: 8px; flex: 1; text-align: center; box-shadow: 0 2px 5px rgba(0,0,0,0.05);">
                <h3>Best Prices</h3>
                <p>We offer the most competitive rates in the market.</p>
            </div>
            <div style="background: #fff; padding: 2rem; border-radius: 8px; flex: 1; text-align: center; box-shadow: 0 2px 5px rgba(0,0,0,0.05);">
                <h3>Wide Selection</h3>
                <p>From economy to luxury, we have it all.</p>
            </div>
            <div style="background: #fff; padding: 2rem; border-radius: 8px; flex: 1; text-align: center; box-shadow: 0 2px 5px rgba(0,0,0,0.05);">
                <h3>24/7 Support</h3>
                <p>We are here to help you anytime, anywhere.</p>
            </div>
        </div>
    </div>

    <footer>
        <p>&copy; 2024 Car Rental System. All rights reserved.</p>
    </footer>
</body>
</html>
