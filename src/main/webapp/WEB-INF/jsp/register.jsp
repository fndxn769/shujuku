<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>智慧能源管理系统 - 注册</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; display: flex; align-items: center; justify-content: center; height: 100vh; margin: 0; }
        .register-card { width: 450px; padding: 30px; border-radius: 10px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); background: white; }
    </style>
</head>
<body>
<div class="register-card">
    <h3 class="text-center mb-4 text-primary">智慧能源 - 用户注册</h3>

    <c:if test="${param.error == 'usernameExist'}">
        <div class="alert alert-danger">用户名已存在，请更换</div>
    </c:if>

    <form action="/doRegister" method="post">
        <c:if test="${_csrf != null}">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
        </c:if>

        <div class="mb-3">
            <label class="form-label">用户名</label>
            <input type="text" name="username" class="form-control" required placeholder="请输入工号或账号">
        </div>
        <div class="mb-3">
            <label class="form-label">密码</label>
            <input type="password" name="password" class="form-control" required placeholder="请输入密码">
        </div>
        
        <div class="mb-3">
            <label class="form-label">选择注册身份</label>
            <select name="role" class="form-select" required>
                <option value="" selected disabled>-- 请选择角色 --</option>
                
                <option value="ADMIN">系统管理员 </option>
                
                <option value="ENERGY_MGR">能源管理员</option>
                
                <option value="MAINT">运维工程师</option>
                
				<option value="AUDITOR">数据分析师</option>

				<option value="WORK_ORDER_MGR">运维工单管理员 </option>
        		
                <option value="ZONE_MGR">企业管理层</option>
  
                <option value="USER">普通员工</option>
            </select>
            <div class="form-text text-muted">注：实际生产环境中，管理员等高权限角色通常不支持自助注册。</div>
        </div>

        <button type="submit" class="btn btn-primary w-100">立即注册</button>
    </form>
    <div class="text-center mt-3">
        <a href="/login" class="text-decoration-none">已有账号？返回登录</a>
    </div>
</div>
</body>
</html>