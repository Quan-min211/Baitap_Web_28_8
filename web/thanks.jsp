<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Thanks - 23133060</title>
    <link rel="stylesheet" href="styles/survey.css">
</head>
<body>
    <main class="survey-container">
        <header>
            <img src="images/murachlogo.jpg" alt="Murach Logo">
            <h1>Thanks for taking our survey!</h1>
            <p>Here is the information that you entered:</p>
        </header>

        <div class="results">
            <p><label>First Name:</label> <span>${user.firstName}</span></p>
            <p><label>Last Name:</label> <span>${user.lastName}</span></p>
            <p><label>Email:</label> <span>${user.email}</span></p>
            <p><label>Date of Birth:</label> <span>${user.birthDate}</span></p>
            <p><label>Heard about us from:</label> <span>${user.heardFrom}</span></p>
            <p><label>Receive announcements:</label> <span>${user.wantsUpdates}</span></p>
            <p><label>Contact you by:</label> <span>${user.contactVia}</span></p>
        </div>

        <p>To enter another survey, click on the Back button in your browser or the Return button below.</p>

        <form action="index.html" method="get">
            <input type="submit" value="Return">
        </form>
    </main>
</body>
</html>
