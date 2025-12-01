<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="com.carrental.model.Admin" %>
        <%@ page import="com.carrental.dao.BookingDAO" %>
            <%@ page import="com.carrental.model.Booking" %>
                <%@ page import="java.util.List" %>
                    <% Admin admin=(Admin) session.getAttribute("admin"); if (admin==null) {
                        response.sendRedirect("login.jsp"); return; } BookingDAO bookingDAO=new BookingDAO();
                        List<Booking> bookings = bookingDAO.getAllBookings();
                        %>
                        <!DOCTYPE html>
                        <html>

                        <head>
                            <title>Manage Bookings - Car Rental System</title>
                            <link rel="stylesheet" href="../css/style.css">
                        </head>

                        <body>
                            <nav class="navbar">
                                <div class="logo">CarRental Admin</div>
                                <div class="nav-links">
                                    <a href="dashboard.jsp">Dashboard</a>
                                    <a href="manage-cars.jsp">Manage Cars</a>
                                    <a href="manage-bookings.jsp" class="active">Manage Bookings</a>
                                    <a href="../auth?action=logout" class="btn btn-danger"
                                        style="padding: 5px 10px; font-size: 0.9rem;">Logout</a>
                                </div>
                            </nav>

                            <div class="container">
                                <h2 style="margin-bottom: 2rem;">Manage Bookings</h2>

                                <% if(request.getParameter("success") !=null) { %>
                                    <div class="alert alert-success">
                                        <%= request.getParameter("success") %>
                                    </div>
                                    <% } %>

                                        <table>
                                            <thead>
                                                <tr>
                                                    <th>ID</th>
                                                    <th>User ID</th>
                                                    <th>Car</th>
                                                    <th>Dates</th>
                                                    <th>Total</th>
                                                    <th>Status</th>
                                                    <th>Actions</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <% for(Booking booking : bookings) { %>
                                                    <tr>
                                                        <td>
                                                            <%= booking.getId() %>
                                                        </td>
                                                        <td>
                                                            <%= booking.getUserId() %>
                                                        </td>
                                                        <td>
                                                            <%= booking.getCarName() %>
                                                        </td>
                                                        <td>
                                                            <%= booking.getStartDate() %> to <%= booking.getEndDate() %>
                                                        </td>
                                                        <td>₹<%= booking.getTotalPrice() %>
                                                        </td>
                                                        <td>
                                                            <form action="../booking" method="post"
                                                                style="display: flex; gap: 5px;">
                                                                <input type="hidden" name="action" value="updateStatus">
                                                                <input type="hidden" name="id"
                                                                    value="<%= booking.getId() %>">
                                                                <select name="status" onchange="this.form.submit()"
                                                                    style="padding: 5px; border-radius: 4px;">
                                                                    <option value="Pending" <%="Pending"
                                                                        .equals(booking.getStatus()) ? "selected" : ""
                                                                        %>>Pending</option>
                                                                    <option value="Confirmed" <%="Confirmed"
                                                                        .equals(booking.getStatus()) ? "selected" : ""
                                                                        %>>Confirmed</option>
                                                                    <option value="Completed" <%="Completed"
                                                                        .equals(booking.getStatus()) ? "selected" : ""
                                                                        %>>Completed</option>
                                                                    <option value="Cancelled" <%="Cancelled"
                                                                        .equals(booking.getStatus()) ? "selected" : ""
                                                                        %>>Cancelled</option>
                                                                </select>
                                                            </form>
                                                        </td>
                                                        <td>
                                                            <% if(!"Cancelled".equals(booking.getStatus())) { %>
                                                                <form action="../booking" method="post"
                                                                    style="display:inline;"
                                                                    onsubmit="return confirm('Cancel this booking?');">
                                                                    <input type="hidden" name="action" value="cancel">
                                                                    <input type="hidden" name="id"
                                                                        value="<%= booking.getId() %>">
                                                                    <input type="hidden" name="source" value="admin">
                                                                    <button type="submit" class="btn btn-danger"
                                                                        style="padding: 5px 10px; font-size: 0.8rem;">Cancel</button>
                                                                </form>
                                                                <% } %>
                                                        </td>
                                                    </tr>
                                                    <% } %>
                                            </tbody>
                                        </table>
                            </div>
                        </body>

                        </html>