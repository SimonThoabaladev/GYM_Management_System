import java.io.IOException;
import java.sql.*;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class LoanApprovalServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        
        Connection conn = null;
        PreparedStatement ps = null;
        try {
            
            Class.forName("com.mysql.cj.jdbc.Driver");
            // Establish DB connection
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/loans", "root", "123456");
            
            // SQL to update loan status
            String sql = "UPDATE apply_loan SET status = 'approved' WHERE name = ?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, name);
            
           // Execute the update
int rowsUpdated = ps.executeUpdate();
if (rowsUpdated > 0) {
    response.sendRedirect("Appoved.jsp");  
} else {
    response.sendRedirect("NotApproved.jsp");  
}

        } catch (SQLException e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        } catch (ClassNotFoundException ex) {
            Logger.getLogger(LoanApprovalServlet.class.getName()).log(Level.SEVERE, null, ex);
        } finally {
            try {
                if (ps != null) ps.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
} 