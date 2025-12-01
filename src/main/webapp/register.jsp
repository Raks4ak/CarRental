<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>Register - Car Rental System</title>
        <link rel="stylesheet" href="css/style.css">
    </head>

    <body>
        <nav class="navbar">
            <div class="logo">CarRental</div>
            <div class="nav-links">
                <a href="index.jsp">Home</a>
                <a href="login.jsp">Login</a>
            </div>
        </nav>

        <div class="container">
            <div class="form-container">
                <h2 style="text-align: center; margin-bottom: 2rem;">Register</h2>

                <% if(request.getParameter("error") !=null) { %>
                    <div class="alert alert-danger">
                        <%= request.getParameter("error") %>
                    </div>
                    <% } %>

                        <form action="auth" method="post">
                            <input type="hidden" name="action" value="register">
                            <div class="form-group">
                                <label>Full Name</label>
                                <input type="text" name="name" required>
                            </div>
                            <div class="form-group">
                                <label>Email</label>
                                <input type="email" name="email" required>
                            </div>
                            <div class="form-group">
                                <label>Password</label>
                                <input type="password" name="password" required>
                            </div>
                            <div class="form-group">
                                <label>Phone</label>
                                <input type="tel" name="phone" required>
                            </div>
                            <div class="form-group">
                                <label>Address</label>
                                <textarea name="address" rows="3" required></textarea>
                            </div>
                            <button type="submit" class="btn btn-primary" style="width: 100%;">Register</button>
                        </form>
                        <p style="text-align: center; margin-top: 1rem;">
                            Already have an account? <a href="login.jsp" style="color: #1A73E8;">Login here</a>
                        </p>
            </div>
        </div>
    </body>

    </html>