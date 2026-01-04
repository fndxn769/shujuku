<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>用户管理 - 智慧能源系统</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">
    <style>
        .sidebar { min-height: 100vh; background-color: #343a40; }
        .sidebar a { color: #adb5bd; text-decoration: none; padding: 10px 20px; display: block; }
        .sidebar a:hover, .sidebar a.active { color: #fff; background-color: #495057; }
    </style>
</head>
<body>

<div class="container-fluid">
    <div class="row">
        <div class="col-md-2 sidebar p-0">
            <h5 class="text-white p-3 border-bottom border-secondary">系统管理</h5>
            <a href="/admin/dashboard"><i class="bi bi-speedometer2 me-2"></i> 运行监控</a>
            <a href="/admin/users" class="active"><i class="bi bi-people me-2"></i> 用户与权限管理</a>
            <a href="/admin/roles"><i class="bi bi-shield-lock me-2"></i> 角色访问控制</a>
            <a href="/admin/alarms"><i class="bi bi-bell me-2"></i> 告警规则配置</a>
            <a href="/admin/logs"><i class="bi bi-journal-text me-2"></i> 系统日志审计</a>
        </div>

        <div class="col-md-10 p-4">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h4><i class="bi bi-people-fill"></i> 系统用户列表 (SysUser)</h4>
                <a href="/admin/dashboard" class="btn btn-primary">
                    <i class="bi bi-plus-lg"></i> 返回新建用户
                </a>
            </div>

            <div class="card shadow-sm">
                <div class="card-body">
                    <table class="table table-hover align-middle">
                        <thead class="table-light">
                            <tr>
                                <th>ID</th>
                                <th>用户名 (Username)</th>
                                <th>角色 (Role)</th>
                                <th>关联工号 (Related ID)</th>
                                <th>操作</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${users}" var="u">
                                <tr>
                                    <td>${u.userId}</td>
                                    
                                    <td class="fw-bold">${u.username}</td>
                                    
                                    <td>
                                        <c:choose>
                                            <c:when test="${u.role == 'ADMIN'}"><span class="badge bg-danger">管理员</span></c:when>
                                            <c:when test="${u.role == 'MAINT'}"><span class="badge bg-warning text-dark">运维人员</span></c:when>
                                            <c:when test="${u.role == 'ANALYST'}"><span class="badge bg-info text-dark">分析师</span></c:when>
                                            <c:otherwise><span class="badge bg-secondary">${u.role}</span></c:otherwise>
                                        </c:choose>
                                    </td>
                                    
                                    <td>
                                        <c:if test="${not empty u.relatedId}">
                                            <span class="text-primary font-monospace">${u.relatedId}</span>
                                        </c:if>
                                        <c:if test="${empty u.relatedId}">-</c:if>
                                    </td>
                                    
                                    <td>
                                        <a href="/admin/user/edit?userId=${u.userId}" class="btn btn-sm btn-outline-primary me-1">
                                            <i class="bi bi-pencil"></i> 编辑
                                        </a>
                                        
                                        <a href="/admin/user/delete?userId=${u.userId}" 
                                           onclick="return confirm('⚠️ 确定要删除用户 [${u.username}] 吗？此操作不可恢复！')"
                                           class="btn btn-sm btn-outline-danger">
                                            <i class="bi bi-trash"></i> 删除
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>