package com.carrental.dao;

import com.carrental.config.DBConnection;
import com.carrental.model.Car;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CarDAO {

    public boolean addCar(Car car) {
        String sql = "INSERT INTO cars (name, model, brand, price_per_day, fuel_type, transmission, type, image_path, status) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, car.getName());
            pstmt.setString(2, car.getModel());
            pstmt.setString(3, car.getBrand());
            pstmt.setBigDecimal(4, car.getPricePerDay());
            pstmt.setString(5, car.getFuelType());
            pstmt.setString(6, car.getTransmission());
            pstmt.setString(7, car.getType());
            pstmt.setString(8, car.getImagePath());
            pstmt.setString(9, car.getStatus());

            int rows = pstmt.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean updateCar(Car car) {
        String sql = "UPDATE cars SET name=?, model=?, brand=?, price_per_day=?, fuel_type=?, transmission=?, type=?, image_path=?, status=? WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, car.getName());
            pstmt.setString(2, car.getModel());
            pstmt.setString(3, car.getBrand());
            pstmt.setBigDecimal(4, car.getPricePerDay());
            pstmt.setString(5, car.getFuelType());
            pstmt.setString(6, car.getTransmission());
            pstmt.setString(7, car.getType());
            pstmt.setString(8, car.getImagePath());
            pstmt.setString(9, car.getStatus());
            pstmt.setInt(10, car.getId());

            int rows = pstmt.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteCar(int id) {
        String sql = "DELETE FROM cars WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, id);

            int rows = pstmt.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public Car getCarById(int id) {
        String sql = "SELECT * FROM cars WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, id);

            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToCar(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Car> getAllCars() {
        List<Car> cars = new ArrayList<>();
        String sql = "SELECT * FROM cars ORDER BY created_at DESC";
        try (Connection conn = DBConnection.getConnection();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                cars.add(mapResultSetToCar(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return cars;
    }

    public List<Car> searchCars(String query) {
        List<Car> cars = new ArrayList<>();
        String sql = "SELECT * FROM cars WHERE name LIKE ? OR model LIKE ? OR brand LIKE ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {

            String searchPattern = "%" + query + "%";
            pstmt.setString(1, searchPattern);
            pstmt.setString(2, searchPattern);
            pstmt.setString(3, searchPattern);

            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    cars.add(mapResultSetToCar(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return cars;
    }

    private Car mapResultSetToCar(ResultSet rs) throws SQLException {
        return new Car(
                rs.getInt("id"),
                rs.getString("name"),
                rs.getString("model"),
                rs.getString("brand"),
                rs.getBigDecimal("price_per_day"),
                rs.getString("fuel_type"),
                rs.getString("transmission"),
                rs.getString("type"),
                rs.getString("image_path"),
                rs.getString("status"),
                rs.getTimestamp("created_at"));
    }
}
