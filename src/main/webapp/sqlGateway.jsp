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
    <h1>The Database Gateway</h1>
    <p>Enter a JPQL statement and click the Execute button.</p>

    <p><label for="sqlStatement" class="inline">JPQL statement:</label></p>
    <form action="sqlGateway" method="post">
        <textarea id="sqlStatement" name="sqlStatement" cols="60" rows="8"><c:out value="${sqlStatement}"/></textarea>
        <br>
        <input type="submit" value="Execute">
    </form>

    ${sqlResult}

    <p class="nav-link"><a href="index.jsp">Return to email list</a></p>
</main>
</body>
</html>
