package controller;

// Updated to jakarta for Tomcat 10+ compatibility
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import dao.ReservationDAO; // Ensure this matches your package

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Collecting details for secure system access [cite: 24]
        String user = request.getParameter("username");
        String pass = request.getParameter("password");

        ReservationDAO dao = new ReservationDAO();

        // Validating against MySQL 8.0 database [cite: 65]
        if (dao.validateUser(user, pass)) {
            // Session management for security as per Cardiff Met EDGE criteria [cite: 132]
            HttpSession session = request.getSession();
            session.setAttribute("user", user);

            // Redirecting to dashboard upon successful authentication [cite: 22, 139]
            response.sendRedirect(request.getContextPath() + "/dashboard.jsp");
        } else {
            // Providing appropriate error messages for invalid entries [cite: 39, 58]
            request.setAttribute("errorMessage", "Invalid Username or Password");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Redirect GET requests to the login page
        response.sendRedirect("login.jsp");
    }
}