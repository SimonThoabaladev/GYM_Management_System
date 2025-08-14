import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ProcessPaymentServlet")
public class ProcessPaymentServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        String gender = request.getParameter("gender");
        String amount = request.getParameter("paymentAmount");
        String notes = request.getParameter("notes");

        String message;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/gymdb", "root", "123456");

           // Calculate next due date: +2 minutes from now
Calendar cal = Calendar.getInstance();
cal.add(Calendar.HOUR, 2);  // Add 48 hours (2 days)
java.sql.Timestamp nextDueDate = new java.sql.Timestamp(cal.getTimeInMillis());


            String sql = "INSERT INTO payments (name, gender, amount, notes, payment_date, payment_type, next_due_date) " +
                         "VALUES (?, ?, ?, ?, NOW(), 'manual', ?)";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, name);
            stmt.setString(2, gender);
            stmt.setString(3, amount);
            stmt.setString(4, notes);
            stmt.setTimestamp(5, nextDueDate);

            int rowsInserted = stmt.executeUpdate();
            conn.close();

            if (rowsInserted > 0) {
                message = "Payment successful! Next payment is due on: " + nextDueDate.toString();
            } else {
                message = "Payment failed. Please try again.";
            }
        } catch (Exception e) {
            e.printStackTrace();
            message = "Payment failed due to an error.";
        }

        request.setAttribute("paymentMessage", message);
        RequestDispatcher dispatcher = request.getRequestDispatcher("Payment.jsp"); // your form page
        dispatcher.forward(request, response);
    }
}
