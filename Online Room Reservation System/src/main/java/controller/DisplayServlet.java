package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

import dao.ReservationDAO;
import model.Reservation;

// Mapping this to /reservation fixes your 404 error
@WebServlet("/reservation")
public class DisplayServlet extends HttpServlet {
    private ReservationDAO dao = new ReservationDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Security Check
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");

        // Task 3: Retrieve and display complete booking information
        if ("view".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Reservation res = dao.getReservationById(id);
            request.setAttribute("res", res);
            request.getRequestDispatcher("view-details.jsp").forward(request, response);
        }
        // Default action: List all reservations for the report [cite: 59]
        else {
            List<Reservation> list = dao.getAllReservations();
            request.setAttribute("reservations", list);
            request.getRequestDispatcher("display-reservations.jsp").forward(request, response);
        }
    }
}