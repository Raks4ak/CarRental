<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>Admin Login - Car Rental System</title>
        <link rel="stylesheet" href="../css/style.css">
    </head>

    <body>
        <nav class="navbar">
            <div class="logo">CarRental Admin</div>
            <div class="nav-links">
                <a href="../index.jsp">Back to Site</a>
            </div>
        </nav>

        <div class="container">
            <div class="form-container">
                <h2 style="text-align: center; margin-bottom: 2rem;">Admin Login</h2>

                <% if(request.getParameter("error") !=null) { %>
                    <div class="alert alert-danger">
                        <%= request.getParameter("error") %>
                    </div>
                    <% } %>

                        <form action="../auth" method="post">
                            <input type="hidden" name="action" value="adminLogin">
                            <div class="form-group">
                                <label>Username</label>
                                <input type="text" name="username" required>
                            </div>
                            <div class="form-group">
                                <label>Password</label>
                                <input type="password" name="password" required>
                            </div>
                            <button type="submit" class="btn btn-primary" style="width: 100%;">Login</button>
                        </form>
            </div>
        </div>
    </body>

    </html>