<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<html>
<head>
    <title>Добавление пользователя</title>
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
    <h2>Добавление нового пользователя</h2>
    <form action="<%= request.getContextPath() %>/users/add" method="post">
        <div class="form-group">
            <label>Имя:</label>
            <input type="text" name="name" required>
        </div>
        <div class="form-group">
            <label>Фамилия:</label>
            <input type="text" name="surname" required>
        </div>
        <div class="form-group">
            <label>Возраст:</label>
            <input type="number" name="age" required min="0" max="150">
        </div>
        <button type="submit" class="button">Сохранить</button>
        <a href="<%= request.getContextPath() %>/users" class="button cancel">Отмена</a>
    </form>
</body>
</html>