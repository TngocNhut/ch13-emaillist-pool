<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Murach's Java Servlets and JSP</title>
    <link rel="stylesheet" href="styles/main.css" type="text/css"/>
</head>
<body>
<main class="container">
    <h1>Join our email list</h1>
    <p>To join our email list, enter your name and
        email address below.</p>
    <p role="alert"><i>${message}</i></p>
    <form action="emailList" method="post">
        <input type="hidden" name="action" value="add">

        <label for="email">Email:</label>
        <input type="email" id="email" name="email" maxlength="100" autocomplete="email"
               value="<c:out value='${user.email}'/>" required><br>

        <label for="firstName">First Name:</label>
        <input type="text" id="firstName" name="firstName" maxlength="50" autocomplete="given-name"
               value="<c:out value='${user.firstName}'/>" required><br>

        <label for="lastName">Last Name:</label>
        <input type="text" id="lastName" name="lastName" maxlength="50" autocomplete="family-name"
               value="<c:out value='${user.lastName}'/>" required><br>

        <label>&nbsp;</label>
        <input type="submit" value="Join Now" class="margin_left">
    </form>

    <p class="nav-link"><a href="sqlGateway">Database Gateway</a></p>
</main>
</body>
</html>
