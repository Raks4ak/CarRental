<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="com.carrental.dao.CarDAO" %>
        <%@ page import="com.carrental.model.Car" %>
            <%@ page import="java.util.List" %>
                <%@ page import="com.carrental.model.User" %>
                    <% User user=(User) session.getAttribute("user"); if (user==null) {
                        response.sendRedirect("login.jsp"); return; } CarDAO carDAO=new CarDAO(); String
                        query=request.getParameter("query"); List<Car> cars;
                        if (query != null && !query.trim().isEmpty()) {
                        cars = carDAO.searchCars(query);
                        } else {
                        cars = carDAO.getAllCars();
                        }
                        %>
                        <!DOCTYPE html>
                        <html>

                        <head>
                            <title>Home - Car Rental System</title>
                            <link rel="stylesheet" href="css/style.css">
                        </head>

                        <body>
                            <nav class="navbar">
                                <div class="logo">CarRental</div>
                                <div class="nav-links">
                                    <a href="home.jsp" class="active">Home</a>
                                    <a href="my-bookings.jsp">My Bookings</a>
                                    <span>Welcome, <%= user.getName() %></span>
                                    <a href="auth?action=logout" class="btn btn-danger"
                                        style="padding: 5px 10px; font-size: 0.9rem;">Logout</a>
                                </div>
                            </nav>

                            <div class="container">
                                <div
                                    style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 2rem;">
                                    <h2>Available Cars</h2>
                                    <form action="home.jsp" method="get" style="display: flex; gap: 10px;">
                                        <input type="text" name="query" placeholder="Search cars..."
                                            value="<%= query != null ? query : "" %>"
                                            style="padding: 8px; border: 1px solid #ddd; border-radius: 4px;">
                                        <button type="submit" class="btn btn-primary">Search</button>
                                        <% if(query !=null) { %>
                                            <a href="home.jsp" class="btn btn-secondary">Clear</a>
                                            <% } %>
                                    </form>
                                </div>

                                <div class="car-grid">
                                    <% for(Car car : cars) { if(!"Available".equals(car.getStatus())) continue; %>
                                        <div class="car-card">
                                            <img src="images/<%= car.getImagePath() %>" alt="<%= car.getName() %>"
                                                onerror="this.src='https://via.placeholder.com/300x200?text=Car+Image'">
                                            <div class="car-info">
                                                <h3>
                                                    <%= car.getBrand() %>
                                                        <%= car.getName() %>
                                                </h3>
                                                <p>
                                                    <%= car.getType() %> | <%= car.getTransmission() %> | <%=
                                                                car.getFuelType() %>
                                                </p>
                                                <div class="price">₹<%= car.getPricePerDay() %> / day</div>
                                                <a href="car-details.jsp?id=<%= car.getId() %>" class="btn btn-primary"
                                                    style="width: 100%; text-align: center; box-sizing: border-box;">View
                                                    Details</a>
                                            </div>
                                        </div>
                                        <% } %>
                                </div>

                                <% if(cars.isEmpty()) { %>
                                    <p style="text-align: center; color: #666;">No cars found.</p>
                                    <% } %>
                            </div>
                        </body>

                        </html>