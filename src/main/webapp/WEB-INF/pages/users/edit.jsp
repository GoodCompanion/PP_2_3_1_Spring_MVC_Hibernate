<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Edit User</title>
    <style>
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: inline-block;
            width: 100px;
        }
        .button {
            padding: 5px 10px;
            background-color: #4CAF50;
            color: white;
            border: none;
            cursor: pointer;
        }
    </style>
</head>
<body>
    <h2>Edit User</h2>
    <form action="${pageContext.request.contextPath}/users/edit" method="post">
        <input type="hidden" name="id" value="${user.id}">
        <div class="form-group">
            <label>Name:</label>
            <input type="text" name="name" value="${user.name}" required>
        </div>
        <div class="form-group">
            <label>Surname:</label>
            <input type="text" name="surname" value="${user.surname}" required>
        </div>
        <div class="form-group">
            <label>Age:</label>
            <input type="number" name="age" value="${user.age}" required min="0" max="150">
        </div>
        <button type="submit" class="button">Update</button>
        <a href="${pageContext.request.contextPath}/users" class="button">Cancel</a>
    </form>
</body>
</html>