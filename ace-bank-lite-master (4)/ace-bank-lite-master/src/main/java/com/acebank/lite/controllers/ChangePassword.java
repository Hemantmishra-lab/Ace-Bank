package com.acebank.lite.controllers;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/ChangePassword")
public class ChangePassword extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String accNo = session.getAttribute("accountNumber").toString();

        String currentPass = request.getParameter("currentPassword");
        String newPass = request.getParameter("newPassword");
        String confirmPass = request.getParameter("confirmPassword");

        if (!newPass.equals(confirmPass)) {
            response.sendRedirect("error.jsp?msg=Passwords do not match");
            return;
        }

        try {
            // Database Connection (Apni DB details use karein)
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/acebank_db", "root", "password");

            // 1. Pehle purana password check karein
            PreparedStatement ps = con.prepareStatement("SELECT password FROM users WHERE account_number = ?");
            ps.setString(1, accNo);
            ResultSet rs = ps.executeQuery();

            if (rs.next() && rs.getString("password").equals(currentPass)) {
                // 2. Password update karein
                PreparedStatement psUpdate = con.prepareStatement("UPDATE users SET password = ? WHERE account_number = ?");
                psUpdate.setString(1, newPass);
                psUpdate.setString(2, accNo);
                psUpdate.executeUpdate();

                response.sendRedirect("home.jsp?success=Password Changed");
            } else {
                response.sendRedirect("error.jsp?msg=Incorrect current password");
            }
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp?msg=Database Error");
        }
    }
}
