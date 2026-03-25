<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Список пользователей</title>
    <style>
        table {
            border-collapse: collapse;
            width: 100%;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: left;
        }
        th {
            background-color: #4CAF50;
            color: white;
        }
        .button {
            padding: 5px 10px;
            margin: 2px;
            text-decoration: none;
            color: white;
            background-color: #4CAF50;
            border: none;
            cursor: pointer;
            display: inline-block;
        }
        .delete-btn {
            background-color: #f44336;
        }
        .empty-message {
            text-align: center;
            padding: 20px;
            color: #666;
            font-style: italic;
        }
    </style>
</head>
<body>
    <h2>Список пользователей</h2>
    <a href="<%= request.getContextPath() %>/users/add" class="button">Добавить пользователя</a>
    <br/><br/>

    <c:choose>
        <c:when test="${empty users}">
            <div class="empty-message">Пользователей нет</div>
        </c:when>
        <c:otherwise>
            <table border="1">
                <tr>
                    <th>ID</th>
                    <th>Имя</th>
                    <th>Фамилия</th>
                    <th>Возраст</th>
                    <th>Действия</th>
                </tr>
                <c:forEach items="${users}" var="user">
                    <tr>
                        <td>${user.id}</td>
                        <td>${user.name}</td>
                        <td>${user.surname}</td>
                        <td>${user.age}</td>
                        <td>
                            <a href="<%= request.getContextPath() %>/users/edit?id=${user.id}" class="button">Редактировать</a>
                            <form action="<%= request.getContextPath() %>/users/delete" method="post" style="display:inline;">
                                <input type="hidden" name="id" value="${user.id}">
                                <button type="submit" class="button delete-btn" onclick="return confirm('Вы уверены?')">Удалить</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
            </table>
        </c:otherwise>
    </c:choose>
</body>
</html>