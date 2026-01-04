<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>企业决策大屏 - 智慧能源</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">
    <style>
        body { background-color: #1a1a2e; color: #e0e0e0; }
        .card { background-color: #16213e; border: 1px solid #0f3460; color: white; }
        .navbar { background-color: #16213e; border-bottom: 1px solid #0f3460; }
        .text-accent { color: #e94560; }
        .kpi-value { font-size: 2.2rem; font-weight: bold; }
    </style>
</head>
<body>

<nav class="navbar navbar-dark px-4 py-3">
    <span class="navbar-brand h1 mb-0"><i class="bi bi-building"></i> 集团能源决策中心</span>
    <div class="d-flex align-items-center">
        <span class="me-4 text-muted">当前用户: 总经理 (${currentUsername})</span>
        <form action="/logout" method="post" class="m-0">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
            <button class="btn btn-outline-secondary btn-sm">退出系统</button>
        </form>
    </div>
</nav>

<div class="container py-5">

    <h3>
        综合运营看板
        <small class="text-muted fs-6 ms-2">${serverTime}</small>
    </h3>

    <!-- =======================
         一、能源运行总览
         ======================= -->
    <div class="row mb-4">
        <div class="col-md-3">总能耗：<b>${totalEnergy} kWh</b></div>
        <div class="col-md-3 text-danger">高等级告警：<b>${highAlarmCount}</b></div>
        <div class="col-md-3 text-warning">未处理告警：<b>${activeAlarmCount}</b></div>
        <div class="col-md-3 text-info">告警总数：<b>${alarmTotal}</b></div>
    </div>

    <!-- =======================
         二、光伏收益 & 能耗总结
         ======================= -->
    <div class="row g-4 mb-5">
        <div class="col-md-4">
            <div class="card text-center p-3">
                <h6>本月节省能源成本</h6>
                <div class="kpi-value text-accent">${pvIncome}</div>
                <p class="text-muted">光伏自用：${pvSelfPower}</p>
            </div>
        </div>

        <div class="col-md-8">
            <div class="card p-3">
                <h6>能耗总结</h6>
                <p><b>月度：</b>${monthlySummary}</p>
                <p><b>季度：</b>${quarterlySummary}</p>
                <a href="/boss/report/download?type=month"
                   class="btn btn-sm btn-outline-info me-2">
                    下载月度报告
                </a>
                <a href="/boss/report/download?type=quarter"
                   class="btn btn-sm btn-outline-info">
                    下载季度报告
                </a>
            </div>
        </div>
    </div>

    <!-- =======================
         三、待处理高等级告警（可分配）
         ======================= -->
    <div class="card mb-4">
        <div class="card-header bg-transparent">
            <h5 class="text-danger">待处理高等级告警（需决策）</h5>
        </div>
        <div class="card-body p-0">

            <c:forEach items="${pendingHighAlarms}" var="a">
                <form action="/boss/assignAlarm" method="post"
                      class="list-group-item bg-transparent text-white border-secondary p-3">
                    <input type="hidden" name="alarmId" value="${a.alarmId}"/>

                    <div class="d-flex justify-content-between">
                        <b>${a.content}</b>
                        <span class="text-danger">${a.level}</span>
                    </div>

                    <p class="small text-muted">
                        发生时间：${a.occurTime} ｜ 设备：${a.equipId}
                    </p>

                    <div class="d-flex gap-2">
                        <select name="staffId" class="form-select form-select-sm">
                            <c:forEach items="${maintStaffList}" var="s">
                                <option value="${s.staffId}">
                                    ${s.staffName}（${s.staffId}）
                                </option>
                            </c:forEach>
                        </select>
                        <button class="btn btn-sm btn-outline-danger">
                            下发处理
                        </button>
                    </div>
                </form>
            </c:forEach>

            <c:if test="${empty pendingHighAlarms}">
                <p class="text-muted text-center p-3">
                    当前暂无待处理高等级告警
                </p>
            </c:if>
        </div>
    </div>

    <!-- =======================
         四、历史高等级告警（已完成）
         ======================= -->
    <div class="card mb-5">
        <div class="card-header bg-transparent">
            <h5 class="text-success">历史高等级告警（已完成）</h5>
        </div>
        <div class="card-body p-0">

            <c:forEach items="${finishedHighAlarms}" var="a">
                <div class="list-group-item bg-transparent text-white border-secondary p-3">
                    <div class="d-flex justify-content-between">
                        <b>${a.content}</b>
                        <span class="text-success">${a.status}</span>
                    </div>
                    <p class="small text-muted">
                        发生时间：${a.occurTime} ｜ 设备：${a.equipId}
                    </p>
                </div>
            </c:forEach>

            <c:if test="${empty finishedHighAlarms}">
                <p class="text-muted text-center p-3">
                    暂无历史高等级告警记录
                </p>
            </c:if>
        </div>
    </div>

</div>
</body>
</html>
