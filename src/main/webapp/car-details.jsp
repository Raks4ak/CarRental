<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="com.carrental.dao.CarDAO" %>
        <%@ page import="com.carrental.model.Car" %>
            <%@ page import="com.carrental.model.User" %>
                <% User user=(User) session.getAttribute("user"); if (user==null) { response.sendRedirect("login.jsp");
                    return; } int id=Integer.parseInt(request.getParameter("id")); CarDAO carDAO=new CarDAO(); Car
                    car=carDAO.getCarById(id); if (car==null) { response.sendRedirect("home.jsp"); return; } %>
                    <!DOCTYPE html>
                    <html>

                    <head>
                        <title>
                            <%= car.getName() %> - Car Rental System
                        </title>
                        <link rel="stylesheet" href="css/style.css">
                        <script>
                            function calculateTotal() {
                                const pricePerDay = <%= car.getPricePerDay() %>;
                                const startDate = new Date(document.getElementById('startDate').value);
                                const endDate = new Date(document.getElementById('endDate').value);

                                if (startDate && endDate && endDate > startDate) {
                                    const diffTime = Math.abs(endDate - startDate);
                                    const diffDays = Math.ceil(diffTime / (1000 * 60 * 60 * 24));
                                    const total = diffDays * pricePerDay;
                                    document.getElementById('totalPrice').innerText = '₹' + total.toFixed(2);
                                } else {
                                    document.getElementById('totalPrice').innerText = '₹0.00';
                                }
                            }
                        </script>
                    </head>

                    <body>
                        <nav class="navbar">
                            <div class="logo">CarRental</div>
                            <div class="nav-links">
                                <a href="home.jsp">Home</a>
                                <a href="my-bookings.jsp">My Bookings</a>
                                <a href="auth?action=logout" class="btn btn-danger"
                                    style="padding: 5px 10px; font-size: 0.9rem;">Logout</a>
                            </div>
                        </nav>

                        <div class="container">
                            <% if(request.getParameter("error") !=null) { %>
                                <div class="alert alert-danger">
                                    <%= request.getParameter("error") %>
                                </div>
                                <% } %>

                                    <div
                                        style="display: flex; gap: 2rem; background: #fff; padding: 2rem; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.05);">
                                        <div style="flex: 1;">
                                            <img src="images/<%= car.getImagePath() %>" alt="<%= car.getName() %>"
                                                style="width: 100%; border-radius: 8px; object-fit: cover;"
                                                onerror="this.src='https://via.placeholder.com/600x400?text=Car+Image'">
                                        </div>
                                        <div style="flex: 1;">
                                            <h1 style="margin-top: 0; color: #1A73E8;">
                                                <%= car.getBrand() %>
                                                    <%= car.getName() %>
                                            </h1>
                                            <p style="font-size: 1.2rem; color: #666;">
                                                <%= car.getModel() %>
                                            </p>

                                            <div
                                                style="display: grid; grid-template-columns: 1fr 1fr; gap: 1rem; margin: 2rem 0;">
                                                <div><strong>Type:</strong>
                                                    <%= car.getType() %>
                                                </div>
                                                <div><strong>Transmission:</strong>
                                                    <%= car.getTransmission() %>
                                                </div>
                                                <div><strong>Fuel:</strong>
                                                    <%= car.getFuelType() %>
                                                </div>
                                                <div><strong>Price:</strong> ₹<%= car.getPricePerDay() %>/day</div>
                                            </div>

                                            <hr style="border: 0; border-top: 1px solid #eee; margin: 2rem 0;">

                                            <h3>Rent this Car</h3>
                                            <form action="booking" method="post">
                                                <input type="hidden" name="action" value="book">
                                                <input type="hidden" name="carId" value="<%= car.getId() %>">
                                                <input type="hidden" name="pricePerDay"
                                                    value="<%= car.getPricePerDay() %>">

                                                <div class="form-group">
                                                    <label>Start Date</label>
                                                    <input type="date" id="startDate" name="startDate" required
                                                        onchange="calculateTotal()">
                                                </div>
                                                <div class="form-group">
                                                    <label>End Date</label>
                                                    <input type="date" id="endDate" name="endDate" required
                                                        onchange="calculateTotal()">
                                                </div>

                                                <div style="margin-bottom: 1.5rem; font-size: 1.2rem;">
                                                    <strong>Total: </strong> <span id="totalPrice"
                                                        style="color: #1A73E8;">₹0.00</span>
                                                </div>

                                                <button type="submit" class="btn btn-primary"
                                                    style="width: 100%;">Confirm Booking</button>
                                            </form>
                                        </div>
                                    </div>
                        </div>
                    </body>

                    </html>