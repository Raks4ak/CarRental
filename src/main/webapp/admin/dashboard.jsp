<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="com.carrental.model.Admin" %>
        <%@ page import="com.carrental.dao.CarDAO" %>
            <%@ page import="com.carrental.dao.BookingDAO" %>
                <%@ page import="java.util.List" %>
                    <% Admin admin=(Admin) session.getAttribute("admin"); if (admin==null) {
                        response.sendRedirect("login.jsp"); return; } CarDAO carDAO=new CarDAO(); BookingDAO
                        bookingDAO=new BookingDAO(); int totalCars=carDAO.getAllCars().size(); int
                        totalBookings=bookingDAO.getAllBookings().size(); // Simple calculation for available cars (not
                        accurate if we don't filter by date, but good for overview) long
                        availableCars=carDAO.getAllCars().stream().filter(c ->
                        "Available".equals(c.getStatus())).count();
                        %>
                        <!DOCTYPE html>
                        <html>

                        <head>
                            <title>Admin Dashboard - Car Rental System</title>
                            <link rel="stylesheet" href="../css/style.css">
                        </head>

                        <body>
                            <nav class="navbar">
                                <div class="logo">CarRental Admin</div>
                                <div class="nav-links">
                                    <a href="dashboard.jsp" class="active">Dashboard</a>
                                    <a href="manage-cars.jsp">Manage Cars</a>
                                    <a href="manage-bookings.jsp">Manage Bookings</a>
                                    <a href="../auth?action=logout" class="btn btn-danger"
                                        style="padding: 5px 10px; font-size: 0.9rem;">Logout</a>
                                </div>
                            </nav>

                            <div class="container">
                                <h2 style="margin-bottom: 2rem;">Dashboard</h2>

                                <div style="display: flex; gap: 2rem;">
                                    <div
                                        style="flex: 1; background: #fff; padding: 2rem; border-radius: 8px; box-shadow: 0 2px 5px rgba(0,0,0,0.05); text-align: center;">
                                        <h3 style="margin: 0; color: #666;">Total Cars</h3>
                                        <p style="font-size: 3rem; font-weight: bold; color: #1A73E8; margin: 1rem 0;">
                                            <%= totalCars %>
                                        </p>
                                    </div>
                                    <div
                                        style="flex: 1; background: #fff; padding: 2rem; border-radius: 8px; box-shadow: 0 2px 5px rgba(0,0,0,0.05); text-align: center;">
                                        <h3 style="margin: 0; color: #666;">Available Cars</h3>
                                        <p style="font-size: 3rem; font-weight: bold; color: #28a745; margin: 1rem 0;">
                                            <%= availableCars %>
                                        </p>
                                    </div>
                                    <div
                                        style="flex: 1; background: #fff; padding: 2rem; border-radius: 8px; box-shadow: 0 2px 5px rgba(0,0,0,0.05); text-align: center;">
                                        <h3 style="margin: 0; color: #666;">Total Bookings</h3>
                                        <p style="font-size: 3rem; font-weight: bold; color: #ffc107; margin: 1rem 0;">
                                            <%= totalBookings %>
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </body>

                        </html>