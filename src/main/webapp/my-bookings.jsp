<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="com.carrental.dao.BookingDAO" %>
        <%@ page import="com.carrental.model.Booking" %>
            <%@ page import="java.util.List" %>
                <%@ page import="com.carrental.model.User" %>
                    <% User user=(User) session.getAttribute("user"); if (user==null) {
                        response.sendRedirect("login.jsp"); return; } BookingDAO bookingDAO=new BookingDAO();
                        List<Booking> bookings = bookingDAO.getBookingsByUserId(user.getId());
                        %>
                        <!DOCTYPE html>
                        <html>

                        <head>
                            <title>My Bookings - Car Rental System</title>
                            <link rel="stylesheet" href="css/style.css">
                        </head>

                        <body>
                            <nav class="navbar">
                                <div class="logo">CarRental</div>
                                <div class="nav-links">
                                    <a href="home.jsp">Home</a>
                                    <a href="my-bookings.jsp" class="active">My Bookings</a>
                                    <a href="auth?action=logout" class="btn btn-danger"
                                        style="padding: 5px 10px; font-size: 0.9rem;">Logout</a>
                                </div>
                            </nav>

                            <div class="container">
                                <h2 style="margin-bottom: 2rem;">My Bookings</h2>

                                <% if(request.getParameter("success") !=null) { %>
                                    <div class="alert alert-success">
                                        <%= request.getParameter("success") %>
                                    </div>
                                    <% } %>

                                        <% if(bookings.isEmpty()) { %>
                                            <p>You have no bookings yet.</p>
                                            <% } else { %>
                                                <table>
                                                    <thead>
                                                        <tr>
                                                            <th>Car</th>
                                                            <th>Dates</th>
                                                            <th>Total Price</th>
                                                            <th>Status</th>
                                                            <th>Action</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <% for(Booking booking : bookings) { %>
                                                            <tr>
                                                                <td>
                                                                    <div
                                                                        style="display: flex; align-items: center; gap: 10px;">
                                                                        <img src="images/<%= booking.getCarImage() %>"
                                                                            style="width: 50px; height: 30px; object-fit: cover; border-radius: 4px;"
                                                                            onerror="this.src='https://via.placeholder.com/50x30'">
                                                                        <%= booking.getCarName() %>
                                                                    </div>
                                                                </td>
                                                                <td>
                                                                    <%= booking.getStartDate() %> to <%=
                                                                            booking.getEndDate() %>
                                                                </td>
                                                                <td>₹<%= booking.getTotalPrice() %>
                                                                </td>
                                                                <td>
                                                                    <span style="padding: 5px 10px; border-radius: 15px; font-size: 0.9rem; 
                                background: <%= " Confirmed".equals(booking.getStatus()) ? "#d4edda" : "Pending"
                                                                        .equals(booking.getStatus()) ? "#fff3cd"
                                                                        : "Cancelled" .equals(booking.getStatus())
                                                                        ? "#f8d7da" : "#e2e3e5" %>;
                                                                        color: <%= "Confirmed"
                                                                            .equals(booking.getStatus()) ? "#155724"
                                                                            : "Pending" .equals(booking.getStatus())
                                                                            ? "#856404" : "Cancelled"
                                                                            .equals(booking.getStatus()) ? "#721c24"
                                                                            : "#383d41" %>;">
                                                                            <%= booking.getStatus() %>
                                                                    </span>
                                                                </td>
                                                                <td>
                                                                    <% if("Pending".equals(booking.getStatus())
                                                                        || "Confirmed" .equals(booking.getStatus())) {
                                                                        %>
                                                                        <form action="booking" method="post"
                                                                            onsubmit="return confirm('Are you sure you want to cancel this booking?');">
                                                                            <input type="hidden" name="action"
                                                                                value="cancel">
                                                                            <input type="hidden" name="id"
                                                                                value="<%= booking.getId() %>">
                                                                            <button type="submit" class="btn btn-danger"
                                                                                style="padding: 5px 10px; font-size: 0.9rem;">Cancel</button>
                                                                        </form>
                                                                        <% } else { %>
                                                                            -
                                                                            <% } %>
                                                                </td>
                                                            </tr>
                                                            <% } %>
                                                    </tbody>
                                                </table>
                                                <% } %>
                            </div>
                        </body>

                        </html>