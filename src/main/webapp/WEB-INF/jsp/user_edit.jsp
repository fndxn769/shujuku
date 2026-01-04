<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>编辑用户</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5" style="max-width: 600px;">
    <div class="card shadow">
        <div class="card-header bg-primary text-white">
            <h4>编辑用户信息 (SysUser)</h4>
        </div>
        <div class="card-body">
            
            <form action="/admin/user/update" method="post">
                
                <input type="hidden" name="userId" value="${user.userId}">

                <div class="mb-3">
                    <label class="form-label">用户名</label>
                    <input type="text" name="username" class="form-control" value="${user.username}" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">密码</label>
                    <input type="text" name="password" class="form-control" value="${user.password}" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">角色 (Role)</label>
                    <select name="role" class="form-select">
                        <option value="ADMIN" ${user.role == 'ADMIN' ? 'selected' : ''}>管理员 (ADMIN)</option>
                        <option value="MAINT" ${user.role == 'MAINT' ? 'selected' : ''}>运维人员 (MAINT)</option>
                        <option value="ENERGY" ${user.role == 'ENERGY' ? 'selected' : ''}>能源专员 (ENERGY)</option>
                        <option value="ANALYST" ${user.role == 'ANALYST' ? 'selected' : ''}>分析师 (ANALYST)</option>
                        <option value="BOSS" ${user.role == 'BOSS' ? 'selected' : ''}>领导 (BOSS)</option>
                    </select>
                </div>
                
                <div class="mb-3">
                    <label class="form-label">关联人员ID (Related ID)</label>
                    <input type="text" name="relatedId" class="form-control" value="${user.relatedId}" placeholder="例如: STF_001">
                </div>

                <div class="d-grid gap-2">
                    <button type="submit" class="btn btn-success">💾 保存修改</button>
                    <a href="/admin/users" class="btn btn-secondary">返回列表</a>
                </div>
            </form>
        </div>
    </div>
</div>

</body>
</html>