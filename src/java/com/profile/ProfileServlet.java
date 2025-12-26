/*made by 2025181449 muhammad hafiy bin abdul rahman CDCS2534B, student in CSC584*/
package com.profile;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class ProfileServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        /* test to see if profileservlet is reached, for db troubleshooting (ONE DAY TROUBLESHOOTING)*/
        System.out.println("=== ProfileServlet doPost reached ===");

            try {
            //retrieve form data
            String name = request.getParameter("name");
            String studentId = request.getParameter("studentId");
            String program = request.getParameter("program");
            String email = request.getParameter("email");
            String hobbies = request.getParameter("hobbies");
            String introduction = request.getParameter("introduction");

            //create javabean
            ProfileBean profile = new ProfileBean();
            profile.setName(name);
            profile.setStudentId(studentId);
            profile.setProgram(program);
            profile.setEmail(email);
            profile.setHobbies(hobbies);
            profile.setIntroduction(introduction);

            //establish db connection
            Connection con = Database.getConnection();

            //prepare sql
            String sql = "INSERT INTO profile "
                       + "(name, student_id, program, email, hobbies, introduction) "
                       + "VALUES (?, ?, ?, ?, ?, ?)";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, profile.getName());
            ps.setString(2, profile.getStudentId());
            ps.setString(3, profile.getProgram());
            ps.setString(4, profile.getEmail());
            ps.setString(5, profile.getHobbies());
            ps.setString(6, profile.getIntroduction());

            //execute sql
            ps.executeUpdate();

            //close
            ps.close();
            con.close();

            //forward to jsp
            request.setAttribute("profile", profile);
            request.getRequestDispatcher("profile.jsp").forward(request, response);

            //also for troubleshooting
            System.out.println("INTRO >>> " + request.getParameter("introduction"));

        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("Database error occurred", e);
        }
    }
}
