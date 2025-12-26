<%@ page import="java.sql.*" %>
<%@ page import="com.profile.Database" %>

<!DOCTYPE html>
<html>
<head>
    <title>all profiles</title>
    <style>
        body {
            background-color: #111;
            color: white;
            font-family: Arial, sans-serif;
        }

        table {
            width: 90%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th, td {
            border: 1px solid white;
            padding: 10px;
            text-align: left;
        }

        th {
            background-color: #222;
        }

        input {
            padding: 5px;
        }

        a {
            color: lightblue;
        }
    </style>
</head>

<body>

<h2>all the student profiles:</h2>

<!--search-->
<form method="get">
    search student ID:
    <input type="text" name="sid">
    <input type="submit" value="Search">
</form>

<br>

<table>
    <tr>
        <th>name</th>
        <th>student ID</th>
        <th>program</th>
        <th>email</th>
        <th>hobbies</th>
        <th>introduction</th>
    </tr>

<%
    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        con = Database.getConnection();

        String sid = request.getParameter("sid");
        String sql = "SELECT * FROM profile";

        if (sid != null && !sid.trim().isEmpty()) {
            sql += " WHERE student_id LIKE ?";
            ps = con.prepareStatement(sql);
            ps.setString(1, "%" + sid + "%");
        } else {
            ps = con.prepareStatement(sql);
        }

        rs = ps.executeQuery();

        while (rs.next()) {
%>
    <tr>
        <td><%= rs.getString("name") %></td>
        <td><%= rs.getString("student_id") %></td>
        <td><%= rs.getString("program") %></td>
        <td><%= rs.getString("email") %></td>
        <td><%= rs.getString("hobbies") %></td>
        <td><%= rs.getString("introduction") %></td>
    </tr>
<%
        }
    } catch (Exception e) {
        out.println("<p>error loading profiles!</p>");
        e.printStackTrace();
    } finally {
        if (rs != null) rs.close();
        if (ps != null) ps.close();
        if (con != null) con.close();
    }
%>

</table>

<br>
<a href="index.html">Back to Profile Form</a>

</body>
</html>
