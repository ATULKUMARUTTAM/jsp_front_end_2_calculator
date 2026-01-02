<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>${student.id == null ? 'Add' : 'Edit'} Student</title>
</head>
<body>
    <h1>${student.id == null ? 'Add New' : 'Edit'} Student</h1>

    <form action="/save" method="post">
        <input type="hidden" name="id" value="${student.id}"/>

        Name: <input type="text" name="name" value="${student.name}" required/><br><br>
        Email: <input type="email" name="email" value="${student.email}" required/><br><br>

        <input type="submit" value="Save"/>
    </form>

    <br><a href="/student">Back to List</a>
</body>
</html>