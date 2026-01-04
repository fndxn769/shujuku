<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html>
<head>
    <title>运维人员工作台 - 智慧能源管理系统</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">
</head>
<body class="bg-light">

<nav class="navbar navbar-dark bg-secondary px-3 mb-3">
    <a class="navbar-brand" href="/maint/home"><i class="bi bi-tools me-2"></i> 智慧能源 - 运维端</a>
    <div class="d-flex text-white align-items-center">
        <span class="me-3">工号: ${currentUsername != null ? currentUsername : 'STF_001'}</span>
        <form action="/logout" method="post" class="m-0">
             <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
             <button class="btn btn-sm btn-dark">退出</button>
        </form>
    </div>
</nav>

<div class="container">
    
    <%-- 4. 巡检打卡成功的提示信息 (根据URL参数显示) --%>
    <c:if test="${param.checkin == 'success'}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="bi bi-check-circle-fill me-2"></i> <strong>打卡成功！</strong> 今日巡检任务状态已更新。
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <div class="row">
        <div class="col-md-3">
            <div class="list-group mb-3">
                <a href="/maint/home" class="list-group-item list-group-item-action active">
                    <i class="bi bi-list-task me-2"></i> 工作台概览
                </a>
                <a href="/maint/my-tasks" class="list-group-item list-group-item-action">
                    <i class="bi bi-clipboard-check me-2"></i> 我的待办工单
                    <span class="badge bg-danger float-end">${myWorkOrders}</span>
                </a>
                <a href="/maint/monitor" class="list-group-item list-group-item-action">
                    <i class="bi bi-exclamation-triangle me-2"></i> 实时告警监控
                </a>
                <a href="/maint/devices" class="list-group-item list-group-item-action">
                    <i class="bi bi-journal-album me-2"></i> 设备台账管理
                </a>
            </div>
            
            <div class="card">
                <div class="card-header">今日值班信息</div>
                <div class="card-body">
                    <p>值班组：配电运维一组</p>
                    <p>联系电话：138xxxx0000</p>
                </div>
            </div>
        </div>

        <div class="col-md-9">
            
            <c:if test="${highAlarms > 0}">
                <div class="alert alert-danger d-flex align-items-center" role="alert">
                    <i class="bi bi-exclamation-circle-fill fs-4 me-2"></i>
                    <div>
                        当前有 <strong>${highAlarms}</strong> 个高等级告警未处理，请立即响应！
                    </div>
                    <a href="/maint/monitor" class="btn btn-sm btn-outline-danger ms-auto">立即查看</a>
                </div>
            </c:if>

            <div class="row mb-4">
                <div class="col-md-6">
                    <div class="card border-primary h-100">
                        <div class="card-header bg-primary text-white">待处理工单</div>
                        <div class="card-body text-center">
                            <h1 class="display-1 text-primary">${myWorkOrders != null ? myWorkOrders : 0}</h1>
                            <p class="text-muted">需在 24h 内完成</p>
                            <a href="/maint/my-tasks" class="btn btn-outline-primary btn-sm">去处理</a>
                        </div>
                    </div>
                </div>
                
                <div class="col-md-6">
                    <div class="card border-info h-100">
                        <div class="card-header bg-info text-white">今日巡检任务</div>
                        <div class="card-body text-center">
                            <h3 class="mt-4">${todayInspection != null ? todayInspection : '未完成'}</h3>
                            
                            <form action="/maint/inspection" method="post" class="mt-3">
                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                <button type="submit" class="btn btn-outline-info">
                                    <i class="bi bi-geo-alt"></i> 开始巡检打卡
                                </button>
                            </form>
                            
                        </div>
                    </div>
                </div>
            </div>

            <div class="card" id="alarmTable">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <span>最新告警列表 (首页预览)</span>
                    <button class="btn btn-sm btn-light" onclick="location.reload()"><i class="bi bi-arrow-clockwise"></i> 刷新</button>
                </div>
                <table class="table table-hover mb-0 align-middle">
                    <thead>
                        <tr>
                            <th>时间</th>
                            <th>设备</th>
                            <th>告警内容</th>
                            <th>等级</th>
                            <th>状态</th>
                            <th>操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${latestAlarms}" var="alarm">
                            <tr>
                                <td><fmt:formatDate value="${alarm.occurTime}" pattern="HH:mm:ss"/></td>
                                <td>${alarm.equipId}</td>
                                <td>${alarm.content}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${alarm.level == '高'}"><span class="badge bg-danger">高</span></c:when>
                                        <c:when test="${alarm.level == '中'}"><span class="badge bg-warning text-dark">中</span></c:when>
                                        <c:otherwise><span class="badge bg-info text-dark">低</span></c:otherwise>
                                    </c:choose>
                                </td>
                                <td><span class="badge bg-light text-dark border">${alarm.status}</span></td>
                                <td>
                                    <c:if test="${alarm.status == '未处理'}">
                                        <form action="/maint/createOrder" method="post" style="display:inline;">
                                            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                            <input type="hidden" name="alarmId" value="${alarm.alarmId}"/>
                                            <button type="submit" class="btn btn-sm btn-primary">接单</button>
                                        </form>
                                    </c:if>
                                    <c:if test="${alarm.status != '未处理'}">
                                        <button class="btn btn-sm btn-secondary" disabled>已处理</button>
                                    </c:if>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty latestAlarms}">
                            <tr><td colspan="6" class="text-center py-4 text-muted">暂无最新告警数据</td></tr>
                        </c:if>
                    </tbody>
                </table>
                <div class="card-footer text-center">
                    <a href="/maint/monitor" class="text-decoration-none">查看全部历史告警 &gt;</a>
                </div>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>