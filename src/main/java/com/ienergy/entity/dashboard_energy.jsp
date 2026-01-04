<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>工厂能源管理综合平台</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">
    <style>
        :root { --sidebar-width: 250px; --primary-dark: #2c3e50; }
        body { background-color: #f4f7f6; min-height: 100vh; margin: 0; display: flex; font-family: 'Microsoft YaHei', sans-serif; }
        
        /* 侧边栏 */
        .sidebar { width: var(--sidebar-width); background: var(--primary-dark); color: white; flex-shrink: 0; position: fixed; height: 100vh; z-index: 1000; box-shadow: 2px 0 5px rgba(0,0,0,0.1); }
        .sidebar-header { padding: 25px; text-align: center; background: #1a252f; border-bottom: 1px solid #34495e; }
        .nav-link { color: #bdc3c7; padding: 15px 25px; border-bottom: 1px solid #34495e; text-decoration: none; display: flex; align-items: center; transition: 0.3s; }
        .nav-link:hover, .nav-link.active { background: #34495e; color: white; border-left: 5px solid #3498db; }
        .nav-link i { margin-right: 12px; font-size: 1.2rem; }

        /* 内容区 */
        .main-content { margin-left: var(--sidebar-width); flex-grow: 1; padding: 30px; width: calc(100% - var(--sidebar-width)); }
        .card { border: none; border-radius: 10px; box-shadow: 0 4px 6px rgba(0,0,0,0.05); margin-bottom: 25px; transition: transform 0.2s; }
        .card:hover { transform: translateY(-2px); }
        .card-header { background: #fff; font-weight: bold; padding: 15px 20px; border-bottom: 1px solid #edf2f9; border-top-left-radius: 10px; border-top-right-radius: 10px; }
        
        /* 统计组件 */
        .stat-card { text-align: center; padding: 20px; }
        .stat-value { font-size: 2rem; font-weight: bold; margin: 10px 0; }
        .progress { height: 10px; border-radius: 5px; }
        
        /* 表格样式 */
        .table { background: white; border-radius: 8px; overflow: hidden; }
        .table thead { background-color: #f8f9fa; }
        .table th { border-bottom: none; color: #7f8c8d; font-size: 0.9rem; }
    </style>
</head>
<body>

<c:set var="ctx" value="${pageContext.request.contextPath}" />

<div class="sidebar">
    <div class="sidebar-header"><h5 class="m-0 text-white"><i class="bi bi-speedometer2"></i> 能源监控系统</h5></div>
    <div class="nav flex-column">
        <a href="${ctx}/energy/dashboard?tab=report" class="nav-link ${activeTab == 'report' || activeTab == null ? 'active' : ''}">
            <i class="bi bi-bar-chart-steps"></i> 能耗分析看板
        </a>
        <a href="${ctx}/energy/dashboard?tab=audit" class="nav-link ${activeTab == 'audit' ? 'active' : ''}">
            <i class="bi bi-shield-check"></i> 数据质量审核
        </a>
        <a href="${ctx}/energy/dashboard?tab=plan" class="nav-link ${activeTab == 'plan' ? 'active' : ''}">
            <i class="bi bi-lightning-auto"></i> 节能优化方案
        </a>
    </div>
</div>

<div class="main-content">
    <div class="d-flex justify-content-between align-items-center mb-4 pb-3 border-bottom">
        <h4 class="m-0 text-dark">
            <c:choose>
                <c:when test="${activeTab == 'audit'}">数据采集异常核查</c:when>
                <c:when test="${activeTab == 'plan'}">节能改进方案下发</c:when>
                <c:otherwise>全厂能耗统计报表</c:otherwise>
            </c:choose>
        </h4>
        <div class="user-profile bg-white px-3 py-1 rounded-pill shadow-sm border">
            <span class="text-secondary small">操作员: <strong>${currentUser}</strong></span>
        </div>
    </div>

    <c:if test="${activeTab == 'report' || activeTab == null}">
        <div class="row">
            <div class="col-md-4">
                <div class="card h-100">
                    <div class="card-header text-primary"><i class="bi bi-pie-chart-fill me-2"></i>峰谷电量结构</div>
                    <div class="card-body stat-card">
                        <div class="mb-4">
                            <span class="text-muted small">峰段占比</span>
                            <div class="stat-value text-danger">${peakPercent}%</div>
                            <div class="progress"><div class="progress-bar bg-danger" style="width: ${peakPercent}%"></div></div>
                        </div>
                        <div class="mb-3">
                            <span class="text-muted small">谷段占比</span>
                            <div class="stat-value text-success">${valleyPercent}%</div>
                            <div class="progress"><div class="progress-bar bg-success" style="width: ${valleyPercent}%"></div></div>
                        </div>
                        <div class="alert alert-warning small mt-4 p-2">
                            <i class="bi bi-exclamation-triangle"></i> 建议：将磨机运行时间调整至 23:00 后以降低电费。
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-md-8">
                <div class="card h-100">
                    <div class="card-header d-flex justify-content-between">
                        <span>区域能耗详情 [${selectedType}]</span>
                        <div class="d-flex gap-2">
                            <select class="form-select form-select-sm w-auto" 
                                    onchange="location.href='${ctx}/energy/dashboard?tab=report&type='+encodeURIComponent(this.value)">
                                <option value="电" ${selectedType == '电' ? 'selected' : ''}>电耗</option>
                                <option value="水" ${selectedType == '水' ? 'selected' : ''}>水耗</option>
                                <option value="气" ${selectedType == '气' ? 'selected' : ''}>气耗</option>
                            </select>
                            <button class="btn btn-sm btn-outline-success"><i class="bi bi-file-excel"></i> 导出</button>
                        </div>
                    </div>
                    <div class="card-body p-0">
                        <table class="table table-hover mb-0">
                            <thead><tr><th class="ps-4">工厂区域</th><th>读数</th><th>单位</th><th>同比</th></tr></thead>
                            <tbody>
                                <c:forEach items="${zoneReport}" var="entry">
                                    <tr>
                                        <td class="ps-4 fw-bold text-secondary">${entry.key}</td>
                                        <td><fmt:formatNumber value="${entry.value}" pattern="#,##0.00"/></td>
                                        <td>${selectedType == '电' ? 'kWh' : 'm³'}</td>
                                        <td class="text-success small"><i class="bi bi-arrow-down-short"></i> 3.2%</td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </c:if>

    <c:if test="${activeTab == 'audit'}">
        <div class="card border-0 shadow-sm">
            <div class="card-header bg-white">待人工校验列表</div>
            <div class="card-body p-0 text-center">
                <table class="table table-hover mb-0 align-middle">
                    <thead class="table-light">
                        <tr><th>记录ID</th><th>仪表编号</th><th>采集数值</th><th>核实状态</th><th>AI评估</th><th>操作</th></tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${reportData}" var="item">
                            <tr>
                                <td class="small text-muted">${item.MDataId}</td>
                                <td>${item.meterId}</td>
                                <td class="fw-bold text-primary">${item.value}</td>
                                <td><span class="badge ${item.verifyStatus == '待核实' ? 'bg-warning text-dark' : 'bg-light text-secondary'}">${item.verifyStatus}</span></td>
                                <td class="${item.quality == '差' ? 'text-danger fw-bold' : 'text-success'}">${item.quality}</td>
                                <td>
                                    <c:if test="${item.verifyStatus == '待核实'}">
                                        <a href="${ctx}/energy/audit/${item.MDataId}/approve" class="btn btn-sm btn-success px-3">通过</a>
                                        <a href="${ctx}/energy/audit/${item.MDataId}/reject" class="btn btn-sm btn-danger px-3">异常</a>
                                    </c:if>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </c:if>

    <c:if test="${activeTab == 'plan'}">
        <div class="row">
            <div class="col-md-5">
                <div class="card border-0 shadow">
                    <div class="card-header bg-primary text-white">发布新节能指令</div>
                    <div class="card-body">
                        <form action="${ctx}/energy/plan/add" method="post">
                            <div class="mb-4">
                                <label class="form-label small fw-bold">方案标题</label>
                                <input type="text" name="title" class="form-control" placeholder="例如：提高中水回用率" required>
                            </div>
                            <div class="mb-4">
                                <label class="form-label small fw-bold">技术措施</label>
                                <textarea name="measure" class="form-control" rows="6" placeholder="输入具体的操作指令和预期目标..." required></textarea>
                            </div>
                            <button type="submit" class="btn btn-primary w-100 py-2 shadow">确认下发方案</button>
                        </form>
                    </div>
                </div>
            </div>
            <div class="col-md-7">
                <div class="card h-100 border-0">
                    <div class="card-header">历史方案跟踪列表</div>
                    <div class="card-body p-0">
                        <div class="list-group list-group-flush">
                            <c:forEach items="${planList}" var="plan">
                                <div class="list-group-item p-4">
                                    <div class="d-flex w-100 justify-content-between mb-2">
                                        <h6 class="text-primary mb-0">${plan.result}</h6>
                                        <span class="badge bg-info rounded-pill">${plan.checkStatus}</span>
                                    </div>
                                    <div class="d-flex justify-content-between align-items-center mt-3 small text-muted">
                                        <span><i class="bi bi-person-fill"></i> 负责人: ${plan.staffId}</span>
                                        <span><i class="bi bi-clock"></i> <fmt:formatDate value="${plan.dispatchTime}" pattern="yyyy-MM-dd"/></span>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </c:if>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>