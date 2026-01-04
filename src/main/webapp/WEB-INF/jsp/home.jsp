<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>智慧能源系统 - 首页</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-primary mb-4">
    <div class="container">
        <a class="navbar-brand" href="#">智慧能源管理系统</a>
        <div class="d-flex">
            <span class="navbar-text text-white me-3">
                欢迎你，<span class="fw-bold">${pageContext.request.userPrincipal.name}</span>
            </span>
            <a href="/logout" class="btn btn-outline-light btn-sm">退出登录</a>
        </div>
    </div>
</nav>

<div class="container">
    <div class="card text-center p-5">
        <h1>👋 欢迎回来</h1>
        <p class="lead">您当前身份为：普通员工 (USER)</p>
        <hr>
        <p>您可以在此查看公共公告或个人信息。</p>
    </div>
</div>

</body>
</html>