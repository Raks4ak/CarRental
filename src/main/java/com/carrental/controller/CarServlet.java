package com.carrental.controller;

import com.carrental.dao.CarDAO;
import com.carrental.model.Car;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.math.BigDecimal;
import java.nio.file.Paths;

@WebServlet("/cars")
@MultipartConfig
public class CarServlet extends HttpServlet {
    private CarDAO carDAO;

    public void init() {
        carDAO = new CarDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("add".equals(action)) {
            addCar(request, response);
        } else if ("update".equals(action)) {
            updateCar(request, response);
        } else if ("delete".equals(action)) {
            deleteCar(request, response);
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("search".equals(action)) {
            // Search logic is handled in JSP via DAO directly or we can forward results
            // For simplicity, we might redirect or just let JSP call DAO.
            // But let's implement a search redirect if needed.
            String query = request.getParameter("query");
            response.sendRedirect("home.jsp?query=" + query);
        }
    }

    private void addCar(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        String name = request.getParameter("name");
        String model = request.getParameter("model");
        String brand = request.getParameter("brand");
        BigDecimal price = new BigDecimal(request.getParameter("price"));
        String fuelType = request.getParameter("fuelType");
        String transmission = request.getParameter("transmission");
        String type = request.getParameter("type");

        // Image Upload
        Part filePart = request.getPart("image");
        String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
        String uploadPath = getServletContext().getRealPath("") + File.separator + "images";
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists())
            uploadDir.mkdir();
        filePart.write(uploadPath + File.separator + fileName);

        Car car = new Car(name, model, brand, price, fuelType, transmission, type, fileName, "Available");
        carDAO.addCar(car);
        response.sendRedirect("admin/manage-cars.jsp?success=Car added");
    }

    private void updateCar(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String model = request.getParameter("model");
        String brand = request.getParameter("brand");
        BigDecimal price = new BigDecimal(request.getParameter("price"));
        String fuelType = request.getParameter("fuelType");
        String transmission = request.getParameter("transmission");
        String type = request.getParameter("type");
        String status = request.getParameter("status");
        String imagePath = request.getParameter("existingImage"); // Simplify for update

        Car car = new Car(id, name, model, brand, price, fuelType, transmission, type, imagePath, status, null);
        carDAO.updateCar(car);
        response.sendRedirect("admin/manage-cars.jsp?success=Car updated");
    }

    private void deleteCar(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        carDAO.deleteCar(id);
        response.sendRedirect("admin/manage-cars.jsp?success=Car deleted");
    }
}
