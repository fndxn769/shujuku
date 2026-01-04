<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>运维人员管理</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h3><i class="bi bi-tools"></i> 运维人员档案 (Maint Staff)</h3>
        <a href="/admin/dashboard" class="btn btn-secondary">返回仪表盘</a>
    </div>

    <div class="card shadow">
        <div class="card-body">
            <table class="table table-striped table-hover align-middle">
                <thead class="table-dark">
                <tr>
                    <th>工号 (Staff ID)</th>
                    <th>姓名 (Name)</th>
                    <th>联系方式 (Contact)</th>
                    <th>状态</th>
				</tr>
                </thead>
                <tbody>
                <c:forEach items="${staffList}" var="staff">
                    <tr>
                        <td class="font-monospace">${staff.staffId}</td>
                        
                        <td class="fw-bold">${staff.staffName}</td>
                        
                        <td>
                            <i class="bi bi-telephone-fill text-muted small"></i> 
                            ${staff.staffContact}
                        </td>
                        
                        <td>
                            <span class="badge bg-success">在职</span>
                        </td>
					</tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>