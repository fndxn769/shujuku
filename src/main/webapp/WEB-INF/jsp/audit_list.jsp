<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>工单审核</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h3><i class="bi bi-check2-square"></i> 待审核工单列表</h3>
        <a href="/admin/dashboard" class="btn btn-secondary">返回仪表盘</a>
    </div>

    <c:if test="${not empty msg}">
        <div class="alert alert-success alert-dismissible fade show">
            ${msg}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <div class="card shadow">
        <div class="card-body">
            <c:if test="${empty pendingOrders}">
                <div class="text-center py-5 text-muted">
                    <h4>🎉 太棒了！</h4>
                    <p>所有工单都已处理完毕，暂时没有待审核任务。</p>
                </div>
            </c:if>

            <c:if test="${not empty pendingOrders}">
                <table class="table table-hover align-middle">
                    <thead class="table-light">
                    <tr>
                        <th>工单号</th>
                        <th>状态</th>
                        <th class="text-center">审核操作</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach items="${pendingOrders}" var="o">
                        <tr>
                            <td class="fw-bold">${o.orderId}</td>
                            <td><span class="badge bg-warning text-dark">${o.checkStatus}</span></td>
                            
                            <td class="text-center">
                                <form action="/admin/audit/process" method="post" style="display:inline;">
                                    <input type="hidden" name="orderId" value="${o.orderId}">
                                    
                                    <button type="submit" name="action" value="REJECT" class="btn btn-sm btn-outline-danger me-2">
                                        <i class="bi bi-x-lg"></i> 驳回
                                    </button>
                                    
                                    <button type="submit" name="action" value="PASS" class="btn btn-sm btn-success">
                                        <i class="bi bi-check-lg"></i> 通过
                                    </button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </c:if>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>