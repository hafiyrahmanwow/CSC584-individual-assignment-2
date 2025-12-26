<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="com.profile.ProfileBean" %>


<!--made by 2025181449 muhammad hafiy bin abdul rahman CDCS2534B, student in CSC584-->
<!DOCTYPE html>
<html>
<head>
    <title>your profile!</title>
    <style>
    body {
        background-color: #111;
        color: white;
        font-family: Arial, sans-serif;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .profile-card {
        background-color: rgba(0, 0, 0, 0.7);
        padding: 30px;
        border-radius: 10px;
        width: 500px;
        text-align: left;
        box-shadow: 0 0 15px rgba(255,255,255,0.1);
    }

    p {
        margin: 8px 0;
    }

    a {
        color: #A9A9A9;
    }
</style>

</head>

<body>
        <%
         ProfileBean p = (ProfileBean) request.getAttribute("profile");
        %>
     
    <div class="profile-card">

    <h2>profile is saved successfully!</h2>

    <p><strong>name:</strong> ${profile.name}</p>
    <p><strong>student ID:</strong> ${profile.studentId}</p>
    <p><strong>program:</strong> ${profile.program}</p>
    <p><strong>email:</strong> ${profile.email}</p>
    <p><strong>hobbies:</strong> ${profile.hobbies}</p>
    <p><strong>introduction:</strong> ${profile.introduction}</p>

    <br>

    <a href="index.html">back to form</a> |
    <a href="viewProfiles.jsp">view all profiles?</a>

</div>

</body>
</html>
