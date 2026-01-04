<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>告警规则配置</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">
</head>
<body class="bg-light">
<div class="container mt-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h3><i class="bi bi-bell-fill"></i> 告警规则配置</h3>
        <div>
            <a href="/admin/alarm/edit" class="btn btn-success"><i class="bi bi-plus-lg"></i> 新增规则</a>
            <a href="/admin/dashboard" class="btn btn-secondary">返回仪表盘</a>
        </div>
    </div>

    <div class="card shadow">
        <div class="card-body">
            <table class="table table-hover align-middle">
                <thead class="table-secondary">
                <tr>
                    <th>ID</th>
                    <th>规则名称</th>
                    <th>监控指标</th>
                    <th>条件 (阈值)</th>
                    <th>接收人</th>
                    <th>操作</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${rules}" var="r">
                    <tr>
                        <td>${r.id}</td>
                        <td class="fw-bold">${r.ruleName}</td>
                        <td><span class="badge bg-info text-dark">${r.metric}</span></td>
                        <td>
                            <span class="font-monospace text-danger">
                                ${r.operator} ${r.threshold}
                            </span>
                        </td>
                        <td>${r.receiver}</td>
                        <td>
                            <a href="/admin/alarm/edit?id=${r.id}" class="btn btn-sm btn-outline-primary">
                                <i class="bi bi-pencil"></i> 编辑
                            </a>
                            <a href="/admin/alarm/delete?id=${r.id}" 
                               onclick="return confirm('确定删除这条告警规则吗？')"
                               class="btn btn-sm btn-outline-danger ms-1">
                                <i class="bi bi-trash"></i> 删除
                            </a>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty rules}">
                    <tr><td colspan="6" class="text-center text-muted">暂无配置告警规则</td></tr>
                </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>