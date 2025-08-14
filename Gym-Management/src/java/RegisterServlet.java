import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        // Receive form data
        String firstName = request.getParameter("first_name");
        String lastName = request.getParameter("last_name");
        String email = request.getParameter("email");
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirm_password");

        // Basic validation
        if (password.equals(confirmPassword)) {
            out.println("<font color='red'>Passwords do not match!</font>");
            return;
        }

        try {
            // Connect to DB
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/gymdb", "root", "123456");

            // Insert into table
            String sql = "INSERT INTO client (first_name, last_name, email, username, password) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, firstName);
            stmt.setString(2, lastName);
            stmt.setString(3, email);
            stmt.setString(4, username);
            stmt.setString(5, password); // TODO: Hash this before storing in real apps

            int rowsInserted = stmt.executeUpdate();

            if (rowsInserted > 0) {
                out.println("<font color='green'>Registration successful!</font>");
                response.sendRedirect("Login.jsp");
            } else {
                out.println("<font color='red'>Registration failed. Try again.</font>");
            }

            stmt.close();
            conn.close();

        } catch (Exception e) {
            out.println("<font color='red'>Error: " + e.getMessage() + "</font>");
        }
    }
}
