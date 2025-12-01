package com.carrental.controller;

import com.carrental.dao.BookingDAO;
import com.carrental.model.Booking;
import com.carrental.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Date;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;

@WebServlet("/booking")
public class BookingServlet extends HttpServlet {
    private BookingDAO bookingDAO;

    public void init() {
        bookingDAO = new BookingDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("book".equals(action)) {
            createBooking(request, response);
        } else if ("cancel".equals(action)) {
            cancelBooking(request, response);
        } else if ("updateStatus".equals(action)) {
            updateStatus(request, response);
        }
    }

    private void createBooking(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int carId = Integer.parseInt(request.getParameter("carId"));
        BigDecimal pricePerDay = new BigDecimal(request.getParameter("pricePerDay"));
        Date startDate = Date.valueOf(request.getParameter("startDate"));
        Date endDate = Date.valueOf(request.getParameter("endDate"));

        long days = ChronoUnit.DAYS.between(startDate.toLocalDate(), endDate.toLocalDate());
        if (days <= 0)
            days = 1; // Minimum 1 day
        BigDecimal totalPrice = pricePerDay.multiply(BigDecimal.valueOf(days));

        Booking booking = new Booking(user.getId(), carId, startDate, endDate, totalPrice, "Pending");
        if (bookingDAO.createBooking(booking)) {
            response.sendRedirect("my-bookings.jsp?success=Booking successful");
        } else {
            response.sendRedirect("car-details.jsp?id=" + carId + "&error=Booking failed");
        }
    }

    private void cancelBooking(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        bookingDAO.cancelBooking(id);

        // Redirect back to where the request came from (admin or user)
        String source = request.getParameter("source");
        if ("admin".equals(source)) {
            response.sendRedirect("admin/manage-bookings.jsp?success=Booking cancelled");
        } else {
            response.sendRedirect("my-bookings.jsp?success=Booking cancelled");
        }
    }

    private void updateStatus(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String status = request.getParameter("status");
        bookingDAO.updateStatus(id, status);
        response.sendRedirect("admin/manage-bookings.jsp?success=Status updated");
    }
}
