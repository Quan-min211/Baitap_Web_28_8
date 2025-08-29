<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="murach.business.User" %>
<%
    User user = (User) request.getAttribute("user");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Thank You</title>
</head>
<body>
    <h1>Thank you for completing the survey!</h1>
    <p>First Name: <%= user != null ? user.getFirstName() : "" %></p>
    <p>Last Name: <%= user != null ? user.getLastName() : "" %></p>
    <p>Email: <%= user != null ? user.getEmail() : "" %></p>
    <p>Date of Birth: <%= user != null ? user.getBirthDate() : "" %></p>
    <p>Heard From: <%= user != null ? user.getHeardFrom() : "" %></p>
    <p>Wants Updates: <%= user != null ? user.getWantsUpdates() : "" %></p>
    <p>Contact Via: <%= user != null ? user.getContactVia() : "" %></p>
</body>
</html>
