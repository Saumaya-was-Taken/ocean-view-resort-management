package dao;

import model.Reservation;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ReservationDAO {

    // Method to validate user login against the database [cite: 22, 65]
    public boolean validateUser(String username, String password) {
        String query = "SELECT * FROM users WHERE username = ? AND password = ?";
        try (Connection conn = DBConnection.getInstance().getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {

            pstmt.setString(1, username);
            pstmt.setString(2, password);

            try (ResultSet rs = pstmt.executeQuery()) {
                return rs.next(); // Returns true if a match is found
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Task: Add New Reservation [cite: 25, 26]
    public boolean addReservation(Reservation res) {
        String query = "INSERT INTO reservations (guest_name, address, contact_number, room_type, check_in, check_out, total_bill) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getInstance().getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {

            pstmt.setString(1, res.getGuestName());
            pstmt.setString(2, res.getAddress());
            pstmt.setString(3, res.getContactNumber());
            pstmt.setString(4, res.getRoomType());
            pstmt.setDate(5, Date.valueOf(res.getCheckIn()));
            pstmt.setDate(6, Date.valueOf(res.getCheckOut()));
            pstmt.setDouble(7, res.getTotalBill());

            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Task: Display Reservation Details [cite: 27, 29]
    public Reservation getReservationById(int id) {
        String query = "SELECT * FROM reservations WHERE reservation_id = ?";
        try (Connection conn = DBConnection.getInstance().getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {

            pstmt.setInt(1, id);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    Reservation res = new Reservation();
                    res.setReservationId(rs.getInt("reservation_id"));
                    res.setGuestName(rs.getString("guest_name"));
                    res.setAddress(rs.getString("address"));
                    res.setContactNumber(rs.getString("contact_number"));
                    res.setRoomType(rs.getString("room_type"));
                    res.setCheckIn(rs.getDate("check_in").toLocalDate());
                    res.setCheckOut(rs.getDate("check_out").toLocalDate());
                    res.setTotalBill(rs.getDouble("total_bill"));
                    return res;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Reservation> getAllReservations() {
        List<Reservation> list = new ArrayList<>();
        String query = "SELECT * FROM reservations";
        try (Connection conn = DBConnection.getInstance().getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {

            while (rs.next()) {
                Reservation res = new Reservation();
                res.setReservationId(rs.getInt("reservation_id"));
                res.setGuestName(rs.getString("guest_name"));
                res.setRoomType(rs.getString("room_type"));
                res.setTotalBill(rs.getDouble("total_bill"));
                list.add(res);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}