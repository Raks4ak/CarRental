<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>Login - Car Rental System</title>
        <link rel="stylesheet" href="css/style.css">
    </head>

    <body>
        <nav class="navbar">
            <div class="logo">CarRental</div>
            <div class="nav-links">
                <a href="index.jsp">Home</a>
                <a href="register.jsp">Register</a>
            </div>
        </nav>

        <div class="container">
            <div class="form-container">
                <h2 style="text-align: center; margin-bottom: 2rem;">Login</h2>

                <% if(request.getParameter("error") !=null) { %>
                    <div class="alert alert-danger">
                        <%= request.getParameter("error") %>
                    </div>
                    <% } %>
                        <% if(request.getParameter("success") !=null) { %>
                            <div class="alert alert-success">
                                <%= request.getParameter("success") %>
                            </div>
                            <% } %>

                                <form action="auth" method="post">
                                    <input type="hidden" name="action" value="login">
                                    <div class="form-group">
                                        <label>Email</label>
                                        <input type="email" name="email" required>
                                    </div>
                                    <div class="form-group">
                                        <label>Password</label>
                                        <input type="password" name="password" required>
                                    </div>
                                    <button type="submit" class="btn btn-primary" style="width: 100%;">Login</button>
                                </form>
                                <p style="text-align: center; margin-top: 1rem;">
                                    Don't have an account? <a href="register.jsp" style="color: #1A73E8;">Register
                                        here</a>
                                </p>
            </div>
        </div>
    </body>

    </html>