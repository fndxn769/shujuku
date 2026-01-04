<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html>
<head>
    <title>我的待办工单 - 智慧能源</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</head>
<body class="bg-light">

<nav class="navbar navbar-dark bg-secondary px-3 mb-4">
    <a class="navbar-brand" href="/maint/home">
        <i class="bi bi-arrow-left"></i> 返回工作台
    </a>
    <span class="text-white">当前用户: STF_001</span>
</nav>

<div class="container">
    <div class="card shadow-sm">
        <div class="card-header bg-white py-3">
            <h5 class="mb-0 text-primary">我的待办工单列表</h5>
        </div>
        <div class="card-body">
            
            <%-- 如果列表为空 --%>
            <c:if test="${empty taskList}">
                <div class="text-center py-5">
                    <h3 class="text-muted">🎉 太棒了，当前没有待办工单！</h3>
                    <a href="/maint/home" class="btn btn-outline-primary mt-3">返回首页</a>
                </div>
            </c:if>

            <%-- 如果有数据，显示表格 --%>
            <c:if test="${not empty taskList}">
                <table class="table table-hover align-middle">
                    <thead class="table-light">
                        <tr>
                            <th>工单编号</th>
                            <th>关联告警ID</th>
                            <th>派单时间</th>
                            <th>状态</th>
                            <th>操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${taskList}" var="task">
                            <tr>
                                <td>${task.orderId}</td>
                                <td>${task.alarmId}</td>
                                <td><fmt:formatDate value="${task.dispatchTime}" pattern="yyyy-MM-dd HH:mm"/></td>
                                <td><span class="badge bg-warning text-dark">处理中</span></td>
                                <td>
                                    <button type="button" class="btn btn-primary btn-sm" 
                                            data-bs-toggle="modal" 
                                            data-bs-target="#completeModal-${task.orderId}">
                                        填写处理结果
                                    </button>
                                </td>
                            </tr>

                            <div class="modal fade" id="completeModal-${task.orderId}" tabindex="-1">
                                <div class="modal-dialog">
                                    <div class="modal-content">
                                        <div class="modal-header">
                                            <h5 class="modal-title">工单完工反馈</h5>
                                            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                        </div>
                                        <form action="/maint/complete" method="post">
                                            <div class="modal-body">
                                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                                <input type="hidden" name="orderId" value="${task.orderId}">
                                                
                                                <div class="mb-3">
                                                    <label class="form-label">工单号</label>
                                                    <input type="text" class="form-control" value="${task.orderId}" disabled>
                                                </div>
                                                <div class="mb-3">
                                                    <label class="form-label">处理结果描述 <span class="text-danger">*</span></label>
                                                    <textarea name="result" class="form-control" rows="4" required placeholder="例如：更换了变压器A相保险丝，测试正常。"></textarea>
                                                </div>
                                            </div>
                                            <div class="modal-footer">
                                                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
                                                <button type="submit" class="btn btn-success">提交完工</button>
                                            </div>
                                        </form>
                                    </div>
                                </div>
                            </div>
                            </c:forEach>
                    </tbody>
                </table>
            </c:if>
        </div>
    </div>
</div>

</body>
</html>