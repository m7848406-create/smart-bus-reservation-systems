package com.smartbus;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class BookingService {

    public boolean bookSeat(String pnr, int userId, int busId, int seatNumber, Date travelDate) {
        Date today = new Date(System.currentTimeMillis());
        if (travelDate.toLocalDate().isBefore(today.toLocalDate())) {
            throw new IllegalArgumentException("Cannot book tickets for past dates.");
        }

        String checkSql = "SELECT booking_id FROM bookings WHERE bus_id = ? AND travel_date = ? AND seat_number = ? AND status = 'BOOKED'";
        String insertSql = "INSERT INTO bookings (pnr, user_id, bus_id, seat_number, travel_date, status) VALUES (?, ?, ?, ?, ?, 'BOOKED')";

        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);

            try (PreparedStatement checkStmt = conn.prepareStatement(checkSql)) {
                checkStmt.setInt(1, busId);
                checkStmt.setDate(2, travelDate);
                checkStmt.setInt(3, seatNumber);

                try (ResultSet rs = checkStmt.executeQuery()) {
                    if (rs.next()) {
                        conn.rollback();
                        return false;
                    }
                }
            }

            try (PreparedStatement insertStmt = conn.prepareStatement(insertSql)) {
                insertStmt.setString(1, pnr);
                insertStmt.setInt(2, userId);
                insertStmt.setInt(3, busId);
                insertStmt.setInt(4, seatNumber);
                insertStmt.setDate(5, travelDate);
                insertStmt.executeUpdate();
            }

            conn.commit();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean cancelBooking(String pnr) {
        String cancelSql = "UPDATE bookings SET status = 'CANCELLED' WHERE pnr = ? AND status = 'BOOKED'";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(cancelSql)) {
            stmt.setString(1, pnr);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
