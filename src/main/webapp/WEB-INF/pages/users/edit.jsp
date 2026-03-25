<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<html>
<head>
    <title>Редактирование пользователя</title>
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
            text-decoration: none;
            display: inline-block;
        }
        .cancel {
            background-color: #666;
        }
    </style>
</head>
<body>
    <h2>Редактирование пользователя</h2>
    <form action="<%= request.getContextPath() %>/users/edit" method="post">
        <input type="hidden" name="id" value="${user.id}">
        <div class="form-group">
            <label>Имя:</label>
            <input type="text" name="name" value="${user.name}" required>
        </div>
        <div class="form-group">
            <label>Фамилия:</label>
            <input type="text" name="surname" value="${user.surname}" required>
        </div>
        <div class="form-group">
            <label>Возраст:</label>
            <input type="number" name="age" value="${user.age}" required min="0" max="150">
        </div>
        <button type="submit" class="button">Обновить</button>
        <a href="<%= request.getContextPath() %>/users" class="button cancel">Отмена</a>
    </form>
</body>
</html>