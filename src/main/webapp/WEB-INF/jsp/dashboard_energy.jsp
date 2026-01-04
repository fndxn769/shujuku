<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>工厂能源管理综合平台 - 智能调度版</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">
    <style>
        :root { --sidebar-width: 260px; --primary-dark: #2c3e50; --accent-color: #3498db; }
        body { background-color: #f0f2f5; min-height: 100vh; margin: 0; display: flex; font-family: 'Segoe UI', 'Microsoft YaHei', sans-serif; }
        
        /* 侧边栏样式 */
        .sidebar { width: var(--sidebar-width); background: var(--primary-dark); color: white; flex-shrink: 0; position: fixed; height: 100vh; z-index: 1000; transition: all 0.3s; }
        .sidebar-header { padding: 30px 20px; text-align: center; background: #1a252f; border-bottom: 1px solid rgba(255,255,255,0.1); }
        .nav-link { color: #bdc3c7; padding: 18px 25px; border-bottom: 1px solid rgba(255,255,255,0.05); text-decoration: none; display: flex; align-items: center; transition: 0.3s; }
        .nav-link:hover, .nav-link.active { background: #34495e; color: #fff; border-left: 5px solid var(--accent-color); }
        .nav-link i { margin-right: 15px; font-size: 1.3rem; }

        /* 内容区样式 */
        .main-content { margin-left: var(--sidebar-width); flex-grow: 1; padding: 35px; width: calc(100% - var(--sidebar-width)); }
        .page-header { background: #fff; padding: 20px 30px; border-radius: 12px; box-shadow: 0 2px 10px rgba(0,0,0,0.05); margin-bottom: 30px; display: flex; justify-content: space-between; align-items: center; }
        
        /* 卡片增强样式 */
        .card { border: none; border-radius: 15px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); margin-bottom: 25px; overflow: hidden; background: #fff; }
        .card-header { background: #fff; border-bottom: 1px solid #f0f2f5; padding: 18px 25px; font-weight: 700; color: #333; }
        
        /* 列表与标签 */
        .badge-insp { background-color: #f39c12; color: #fff; padding: 6px 12px; border-radius: 20px; font-size: 0.75rem; }
        .badge-plan { background-color: #27ae60; color: #fff; padding: 6px 12px; border-radius: 20px; font-size: 0.75rem; }
        .track-box { background: #f8f9fa; border-left: 4px solid #2ecc71; padding: 12px 20px; border-radius: 8px; margin-top: 15px; }
        
        /* 交互动效 */
        .btn-action { transition: transform 0.2s; }
        .btn-action:hover { transform: scale(1.05); }
        .form-select, .form-control { border-radius: 8px; border: 1px solid #dce1e7; padding: 10px 15px; }
        .form-select:focus, .form-control:focus { border-color: var(--accent-color); box-shadow: 0 0 0 0.2rem rgba(52, 152, 219, 0.25); }
    </style>
</head>
<body>

<c:set var="ctx" value="${pageContext.request.contextPath}" />

<div class="sidebar">
    <div class="sidebar-header">
        <h4 class="m-0 text-white fw-bold"><i class="bi bi-cpu"></i> 智联能源系统</h4>
    </div>
    <div class="nav flex-column mt-3">
        <a href="${ctx}/energy/dashboard?tab=report" class="nav-link ${activeTab == 'report' || activeTab == null ? 'active' : ''}">
            <i class="bi bi-grid-1x2-fill"></i> 能耗实时分析
        </a>
        <a href="${ctx}/energy/dashboard?tab=audit" class="nav-link ${activeTab == 'audit' ? 'active' : ''}">
            <i class="bi bi-clipboard-check-fill"></i> 异常核查与排查
        </a>
        <a href="${ctx}/energy/dashboard?tab=plan" class="nav-link ${activeTab == 'plan' ? 'active' : ''}">
            <i class="bi bi-lightbulb-fill"></i> 节能优化与跟踪
        </a>
    </div>
</div>

<div class="main-content">
    <div class="page-header">
        <div>
            <h4 class="m-0 fw-bold">
                <c:choose>
                    <c:when test="${activeTab == 'audit'}">数据质量控制与排查发起</c:when>
                    <c:when test="${activeTab == 'plan'}">节能改进方案与成效跟踪</c:when>
                    <c:otherwise>全厂能耗统计看板</c:otherwise>
                </c:choose>
            </h4>
            <span class="text-muted small">系统状态：云端在线同步中...</span>
        </div>
        <div class="d-flex align-items-center">
            <div class="text-end me-3">
                <div class="fw-bold text-dark">${currentUser}</div>
                <div class="small text-muted">超级管理员</div>
            </div>
            <img src="https://ui-avatars.com/api/?name=${currentUser}&background=3498db&color=fff" class="rounded-circle" width="45">
        </div>
    </div>

    <%-- ================================================================================== --%>
    <%-- 模块一：能耗实时分析 (TAB: report) --%>
    <%-- ================================================================================== --%>
    <c:if test="${activeTab == 'report' || activeTab == null}">
        <div class="row g-4">
            
            <%-- 左侧：峰谷占比卡片 --%>
            <div class="col-xl-4 col-lg-5">
                <div class="card h-100">
                    <%-- 修正点1：这里是左侧卡片标题，只保留标题，不要放下拉框 --%>
                    <div class="card-header border-0 pb-0">
                        <div class="d-flex align-items-center">
                            <i class="bi bi-pie-chart-fill text-primary me-2"></i>
                            <h5 class="m-0 fw-bold">全厂峰谷电量结构</h5>
                        </div>
                    </div>
                    
                    <div class="card-body py-4">
                        <div class="text-center mb-5">
                            <span class="text-muted d-block small mb-1">峰段占比 (尖/峰)</span>
                            <h2 class="fw-bold text-danger">${peakPercent}%</h2>
                            <div class="progress mt-2" style="height: 12px;">
                                <div class="progress-bar bg-danger shadow-sm" style="width: ${peakPercent}%"></div>
                            </div>
                        </div>
                        <div class="text-center mb-4">
                            <span class="text-muted d-block small mb-1">谷段占比 (平/谷)</span>
                            <h2 class="fw-bold text-success">${valleyPercent}%</h2>
                            <div class="progress mt-2" style="height: 12px;">
                                <div class="progress-bar bg-success shadow-sm" style="width: ${valleyPercent}%"></div>
                            </div>
                        </div>
                        <div class="alert alert-info border-0 shadow-sm rounded-3 mt-4">
                            <i class="bi bi-info-circle-fill me-2"></i> <strong>管理建议：</strong> 检测到夜间谷电利用率较低，建议将3号磨机工作时间调整至 22:00 后。
                        </div>
                    </div>
                </div>
            </div>

            <%-- 右侧：能耗详情表格卡片 --%>
            <div class="col-xl-8 col-lg-7">
                <div class="card h-100">
                    <%-- 修正点2：这里才是放下拉框和导出按钮的地方 --%>
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <span><i class="bi bi-list-stars me-2 text-primary"></i>各区域能耗详情 - [${selectedType}]</span>

                        <div class="d-flex align-items-center gap-2">
                            <select class="form-select form-select-sm w-auto" 
                                    style="min-width: 150px;"
                                    onchange="location.href='${ctx}/energy/dashboard?tab=report&type='+encodeURIComponent(this.value)">
                                <option value="电" ${selectedType == '电' ? 'selected' : ''}>能源：电力 (kWh)</option>
                                <option value="水" ${selectedType == '水' ? 'selected' : ''}>能源：自来水 (m³)</option>
                                <option value="气" ${selectedType == '气' ? 'selected' : ''}>能源：天然气 (m³)</option>
                            </select>

                            <a href="${ctx}/energy/export?type=${selectedType}" class="btn btn-success btn-sm text-nowrap">
                                <i class="bi bi-file-earmark-excel-fill me-1"></i>导出表格
                            </a>
                        </div>
                    </div>

                    <div class="card-body p-0">
                        <div class="table-responsive">
                            <table class="table table-hover align-middle mb-0">
                                <thead class="table-light">
                                    <tr>
                                        <th class="ps-4">工厂区域名称</th>
                                        <th>当前读数汇总</th>
                                        <th>统计单位</th>
                                        <th>环比变化</th>
                                        <th class="text-center">实时状态</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${zoneReport}" var="entry">
                                        <tr>
                                            <td class="ps-4 fw-bold text-dark">${entry.key}</td>
                                            <td class="fs-5 fw-bold"><fmt:formatNumber value="${entry.value}" pattern="#,##0.00"/></td>
                                            <td class="text-muted">${selectedType == '电' ? 'kWh' : 'm³'}</td>
                                            <td><span class="text-success"><i class="bi bi-caret-down-fill"></i> 4.1%</span></td>
                                            <td class="text-center"><span class="badge bg-success bg-opacity-10 text-success border border-success border-opacity-25 px-3">正常运行</span></td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </c:if>

    <%-- ================================================================================== --%>
    <%-- 模块二：异常核查与排查 (TAB: audit) --%>
    <%-- ================================================================================== --%>
    <c:if test="${activeTab == 'audit'}">
        <div class="row g-4">
            <div class="col-lg-8">
                <div class="card">
                    <div class="card-header">待人工核实的数据采集列表</div>
                    <div class="card-body p-0">
                        <table class="table table-hover align-middle text-center mb-0">
                            <thead class="table-light">
                                <tr>
                                    <th>记录ID</th>
                                    <th>仪表编号</th>
                                    <th>数值</th>
                                    <th>系统评估</th>
                                    <th>当前状态</th>
                                    <th>快速决策</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${reportData}" var="item">
                                    <tr>
                                        <td class="small text-muted">${item.MDataId}</td>
                                        <td class="fw-bold">${item.meterId}</td>
                                        <td class="text-primary fw-bold">${item.value}</td>
                                        <td>
                                            <span class="badge ${item.quality == '差' ? 'bg-danger' : 'bg-success'}">
                                                ${item.quality == '差' ? '怀疑异常' : '数据可靠'}
                                            </span>
                                        </td>
                                        <td>
                                            <span class="badge ${item.verifyStatus == '待核实' ? 'bg-warning text-dark' : 'bg-light text-secondary'}">
                                                ${item.verifyStatus}
                                            </span>
                                        </td>
                                        <td>
                                            <c:if test="${item.verifyStatus == '待核实'}">
                                                <div class="btn-group">
                                                    <a href="${ctx}/energy/audit/${item.MDataId}/approve" class="btn btn-sm btn-success">无误</a>
                                                    <button type="button" class="btn btn-sm btn-warning" 
                                                            onclick="initInspection('${item.meterId}', '${item.value}')">
                                                        发起排查
                                                    </button>
                                                </div>
                                            </c:if>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <div class="col-lg-4">
                <div class="card border-warning border-top border-4 shadow">
                    <div class="card-header bg-warning bg-opacity-10 text-warning-emphasis">
                        <i class="bi bi-send-fill me-2"></i> 现场排查任务派发
                    </div>
                    <div class="card-body">
                        <form action="${ctx}/energy/inspection/add" method="post">
                            <div class="mb-3">
                                <label class="form-label fw-bold">排查任务标题</label>
                                <input type="text" name="title" id="insp_title" class="form-control" placeholder="例如：核实仪表201读数异常" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label fw-bold">指派专业人员 (根据实际分工选择)</label>
                                <select name="staffId" class="form-select border-warning" required>
                                    <option value="">-- 请选择巡检员/仪表工 --</option>
                                    <c:forEach items="${allStaff}" var="staff">
                                        <option value="${staff.staffId}">${staff.staffName} (${staff.staffId})</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="alert alert-secondary small py-2">
                                <i class="bi bi-info-circle"></i> 提交后，对应人员将立即在工作终端收到排查申请。
                            </div>
                            <button type="submit" class="btn btn-warning w-100 fw-bold py-2 shadow-sm btn-action">立即发起现场排查</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </c:if>

    <%-- ================================================================================== --%>
    <%-- 模块三：节能优化与跟踪 (TAB: plan) --%>
    <%-- ================================================================================== --%>
    <c:if test="${activeTab == 'plan'}">
        <div class="row g-4">
            <div class="col-lg-5">
                <div class="card border-primary border-top border-4">
                    <div class="card-header bg-primary bg-opacity-10 text-primary">
                        <i class="bi bi-plus-circle-fill me-2"></i> 制定全新节能方案
                    </div>
                    <div class="card-body">
                        <form action="${ctx}/energy/plan/add" method="post">
                            <div class="mb-3">
                                <label class="form-label fw-bold">方案名称</label>
                                <input type="text" name="title" class="form-control" placeholder="如：中央空调系统变频改造" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label fw-bold">具体实施措施</label>
                                <textarea name="measure" class="form-control" rows="5" placeholder="请详细描述改造内容、预期目标等..." required></textarea>
                            </div>
                            <div class="mb-4">
                                <label class="form-label fw-bold">方案指派负责人 (动态选人)</label>
                                <select name="staffId" class="form-select border-primary" required>
                                    <option value="">-- 请选择工程/维修负责人 --</option>
                                    <c:forEach items="${allStaff}" var="staff">
                                        <option value="${staff.staffId}">${staff.staffName} [${staff.staffId}]</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <button type="submit" class="btn btn-primary w-100 fw-bold py-3 shadow-sm btn-action">提交并启动方案跟踪</button>
                        </form>
                    </div>
                </div>
            </div>

            <div class="col-lg-7">
                <div class="card h-100">
                    <div class="card-header">实施成效与历史任务跟踪</div>
                    <div class="card-body p-0">
                        <div class="list-group list-group-flush">
                            <c:forEach items="${planList}" var="plan">
                                <div class="list-group-item p-4">
                                    <div class="d-flex justify-content-between align-items-start mb-3">
                                        <div>
                                            <span class="badge ${plan.result.contains('排查') ? 'badge-insp' : 'badge-plan'} mb-2">
                                                ${plan.result.contains('排查') ? '现场排查' : '节能优化'}
                                            </span>
                                            <h5 class="fw-bold text-dark">${plan.result}</h5>
                                        </div>
                                        <span class="badge bg-light text-primary border border-primary border-opacity-25 px-3 py-2">${plan.checkStatus}</span>
                                    </div>
                                    
                                    <div class="d-flex gap-4 small text-muted mb-3">
                                        <span><i class="bi bi-person-fill me-1 text-primary"></i> 负责人: <strong>${plan.staffId}</strong></span>
                                        <span><i class="bi bi-calendar3 me-1 text-primary"></i> 派发时间: <fmt:formatDate value="${plan.dispatchTime}" pattern="yyyy-MM-dd HH:mm"/></span>
                                    </div>

                                    <c:if test="${plan.result.contains('节能优化')}">
                                        <div class="track-box">
                                            <div class="d-flex justify-content-between align-items-center">
                                                <div class="small fw-bold text-secondary">
                                                    <i class="bi bi-activity me-1"></i> 方案实施后能耗动态：
                                                </div>
                                                <div class="text-success fw-bold animate-pulse">
                                                    <i class="bi bi-arrow-down-circle-fill"></i> 能耗已下降 4.2%
                                                </div>
                                            </div>
                                            <div class="progress mt-2" style="height: 6px;">
                                                <div class="progress-bar bg-success" style="width: 75%"></div>
                                            </div>
                                        </div>
                                    </c:if>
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
<script>
    // 自动填充排查任务标题
    function initInspection(meterId, value) {
        document.getElementById('insp_title').value = "核实仪表 [" + meterId + "] 数据异常 (读数: " + value + ")";
        window.scrollTo({ top: 0, behavior: 'smooth' });
    }
</script>
</body>
</html>