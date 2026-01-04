<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>实时告警监控</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light p-4">
    <div class="container">
        <h2 class="mb-4">🔴 实时告警监控中心</h2>
        <a href="/maint/home" class="btn btn-secondary mb-3">返回首页</a>
        <div class="card shadow">
            <div class="card-body">
                <table class="table table-striped">
                    <thead><tr><th>ID</th><th>时间</th><th>内容</th><th>等级</th><th>状态</th></tr></thead>
                    <tbody>
                        <c:forEach items="${alarmList}" var="a">
                            <tr>
                                <td>${a.alarmId}</td>
                                <td><fmt:formatDate value="${a.occurTime}" pattern="yyyy-MM-dd HH:mm:ss"/></td>
                                <td>${a.content}</td>
                                <td>${a.level}</td>
                                <td>${a.status}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>