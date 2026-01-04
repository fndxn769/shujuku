<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!-- 按Spring Boot版本选对应URI，以下是2.x版本示例 -->
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>智慧能源管理系统 - 登录</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; display: flex; align-items: center; justify-content: center; height: 100vh; margin: 0; }
        .login-card { width: 400px; padding: 30px; border-radius: 10px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); background: white; }
    </style>
</head>
<body>
<div class="login-card">
    <h3 class="text-center mb-4 text-primary">智慧能源管理系统</h3>
    
    <!-- JSTL标签正常使用 -->
    <c:if test="${param.error != null}">
        <div class="alert alert-danger">用户名或密码错误</div>
    </c:if>
    <c:if test="${param.registerSuccess != null}">
        <div class="alert alert-success">注册成功，请登录</div>
    </c:if>

    <form action="/doLogin" method="post">
        <!-- CSRF令牌：Security 6.x开启CSRF时需要，若已disable可删除 -->
        <c:if test="${_csrf != null}">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
        </c:if>
        
        <div class="mb-3">
            <label class="form-label">用户名</label>
            <input type="text" name="username" class="form-control" required placeholder="请输入账号">
        </div>
        <div class="mb-3">
            <label class="form-label">密码</label>
            <input type="password" name="password" class="form-control" required placeholder="请输入密码">
        </div>
        <button type="submit" class="btn btn-primary w-100">登 录</button>
    </form>
    <div class="text-center mt-3">
        <a href="/register">没有账号？去注册</a>
    </div>
</div>
</body>
</html>