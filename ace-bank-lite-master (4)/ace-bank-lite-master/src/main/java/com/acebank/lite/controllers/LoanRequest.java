package com.acebank.lite.controllers;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/LoanRequest")
public class LoanRequest extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String accNo = (String) session.getAttribute("accountNumber");
        String email = (String) session.getAttribute("email"); // Make sure email is in session

        String type = request.getParameter("loanType");
        double amount = Double.parseDouble(request.getParameter("loanAmount"));

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/acebank_db", "root", "password");

            // Bonus: Saving to Database
            PreparedStatement ps = con.prepareStatement("INSERT INTO loan_requests (account_number, loan_type, amount, status) VALUES (?, ?, ?, 'PENDING')");
            ps.setString(1, accNo);
            ps.setString(2, type);
            ps.setDouble(3, amount);
            ps.executeUpdate();

            // Note: Real Mail sending needs JavaMail API, but for demo:
            System.out.println("Loan mail sent to: " + email + " for " + type + " loan of ₹" + amount);

            con.close();
            response.sendRedirect("home.jsp?msg=Loan Request Submitted Successfully!");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp?msg=Error processing loan request");
        }
    }
}
