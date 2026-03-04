package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;

import dao.ReservationDAO;
import model.Reservation;

@WebServlet("/addReservation")
public class AddReservationServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Security Check: Fulfills Requirement 1 (User Authentication) [cite: 22]
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            // 1. Collect Data: Fulfills Requirement 2 (Add New Reservation) [cite: 25, 26]
            Reservation res = new Reservation();
            res.setGuestName(request.getParameter("guestName"));
            res.setAddress(request.getParameter("address"));
            res.setContactNumber(request.getParameter("contactNumber"));
            res.setRoomType(request.getParameter("roomType"));
            res.setCheckIn(LocalDate.parse(request.getParameter("checkIn")));
            res.setCheckOut(LocalDate.parse(request.getParameter("checkOut")));

            // 2. Validation Mechanism: Fulfills Task B Requirement
            if (res.getCheckOut().isBefore(res.getCheckIn())) {
                request.setAttribute("errorMessage", "Check-out date cannot be before Check-in.");
                request.getRequestDispatcher("add-reservation.jsp").forward(request, response);
                return;
            }

            // 3. Calculate Bill: Fulfills Requirement 4 (Calculate and Print Bill) [cite: 30, 31]
            long nights = ChronoUnit.DAYS.between(res.getCheckIn(), res.getCheckOut());
            if (nights <= 0) nights = 1;

            double rate = switch (res.getRoomType()) {
                case "Single" -> 100.00;
                case "Double" -> 150.00;
                case "Suite" -> 300.00;
                default -> 50.00;
            };
            res.setTotalBill(nights * rate);

            // 4. Save to Database: Fulfills Task C Requirement (Proper Database) [cite: 65]
            ReservationDAO dao = new ReservationDAO();
            if (dao.addReservation(res)) {
                // Redirect to display list: Fulfills Requirement 3 [cite: 27]
                response.sendRedirect(request.getContextPath() + "/reservation?action=list");
            } else {
                request.setAttribute("errorMessage", "Database error: Could not save reservation.");
                request.getRequestDispatcher("add-reservation.jsp").forward(request, response);
            }
        } catch (Exception e) {
            request.setAttribute("errorMessage", "Invalid input: " + e.getMessage());
            request.getRequestDispatcher("add-reservation.jsp").forward(request, response);
        }
    }
}