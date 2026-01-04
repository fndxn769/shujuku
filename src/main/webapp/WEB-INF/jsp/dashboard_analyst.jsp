<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>能源分析师工作台</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    
    <style>
        /* 分析师页面风格：清爽、专业、数据可视化 */
        body { background-color: #f8f9fa; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        
        /* 左侧导航栏 */
        .sidebar { min-height: 100vh; background-color: #fff; border-right: 1px solid #dee2e6; }
        .nav-link { color: #495057; margin-bottom: 5px; border-radius: 5px; }
        .nav-link:hover { background-color: #f1f3f5; }
        .nav-link.active { background-color: #e9ecef; color: #0d6efd; font-weight: bold; }
        
        /* 卡片通用样式 */
        .card { border: none; box-shadow: 0 2px 6px rgba(0,0,0,0.05); transition: 0.3s; }
        .card:hover { box-shadow: 0 4px 12px rgba(0,0,0,0.1); }
        .card-header { background-color: #fff; border-bottom: 1px solid #f0f0f0; font-weight: 600; }
        
        /* 下载按钮样式 */
        .btn-download { text-decoration: none; color: #333; display: block; padding: 10px; border-radius: 6px; border: 1px solid transparent; transition: 0.2s; }
        .btn-download:hover { background-color: #f8f9fa; border-color: #dee2e6; color: #0d6efd; }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-primary px-4 shadow-sm">
    <a class="navbar-brand fw-bold" href="#"><i class="bi bi-bar-chart-fill"></i> 智慧能源分析台</a>
    <div class="ms-auto text-white">
        <span class="me-3"><i class="bi bi-person-circle"></i> 欢迎, ${currentUsername}</span>
        <form action="/logout" method="post" class="d-inline">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
            <button class="btn btn-sm btn-light text-primary fw-bold">退出</button>
        </form>
    </div>
</nav>

<div class="container-fluid">
    <div class="row">
        <div class="col-md-2 sidebar py-4 px-3">
            <div class="nav flex-column nav-pills">
                <a class="nav-link ${activePage == 'predict' ? 'active' : ''}" href="/analyst/dashboard">
                    <i class="bi bi-speedometer2 me-2"></i> 实时监控与派单
                </a>
                <a class="nav-link" href="/analyst/energy-analysis">
                    <i class="bi bi-lightning-charge me-2"></i> 能耗归因分析
                </a>
                <a class="nav-link" href="/analyst/savings">
                    <i class="bi bi-piggy-bank me-2"></i> 节能空间挖掘
                </a>
                <a class="nav-link" href="/analyst/reports">
                    <i class="bi bi-file-earmark-text me-2"></i> 审计报表下载
                </a>
            </div>
        </div>

        <div class="col-md-10 py-4 px-5">
            
            <c:if test="${not empty msg}">
                <div class="alert alert-success alert-dismissible fade show shadow-sm" role="alert">
                    <i class="bi bi-check-circle-fill me-2"></i> ${msg}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <div class="row mb-4">
                <div class="col-md-6">
                    <div class="card p-3 h-100 border-start border-4 border-primary">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h6 class="text-muted text-uppercase small">本月审计报告</h6>
                                <h3 class="text-primary mb-0 fw-bold">${reportStatus}</h3>
                            </div>
                            <div class="bg-primary bg-opacity-10 p-3 rounded-circle text-primary">
                                <i class="bi bi-file-earmark-check fs-3"></i>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="card p-3 h-100 border-start border-4 border-danger">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h6 class="text-muted text-uppercase small">异常能耗预警</h6>
                                <h3 class="text-danger mb-0 fw-bold">${abnormalTrend}</h3>
                            </div>
                            <div class="bg-danger bg-opacity-10 p-3 rounded-circle text-danger">
                                <i class="bi bi-exclamation-triangle fs-3"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="card mb-4">
                <div class="card-header py-3">
                    <h5 class="mb-0"><i class="bi bi-graph-up-arrow text-primary me-2"></i> 近 7 天能耗成本趋势</h5>
                </div>
                <div class="card-body">
                    <div style="height: 300px; width: 100%;">
                        <canvas id="energyChart"></canvas>
                    </div>
                </div>
            </div>

            <div class="row mb-4">
                <div class="col-md-8">
                    <div class="card h-100">
                        <div class="card-header py-3">
                            <h5 class="mb-0"><i class="bi bi-cpu text-purple me-2"></i> AI 预测模型控制中心</h5>
                        </div>
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-center mb-3">
                                <span>当前模型版本: <span class="badge bg-success rounded-pill">V3.2 (在线)</span></span>
                                <span class="text-muted small">上次训练: 3天前</span>
                            </div>
                            <p class="text-muted small">如果发现预测偏差较大（>5%），建议立即触发全量数据重训练。</p>
                            
                            <form action="/analyst/retrain" method="post">
                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                <button type="submit" class="btn btn-outline-primary">
                                    <i class="bi bi-arrow-repeat spin-hover"></i> 立即重训练模型
                                </button>
                            </form>
                        </div>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card h-100">
                        <div class="card-header py-3">
                            <h5 class="mb-0"><i class="bi bi-download text-success me-2"></i> 报表下载</h5>
                        </div>
                        <div class="card-body p-2">
                            <a href="/analyst/download/REP-2023-012" class="btn-download">
                                <i class="bi bi-file-earmark-pdf text-danger me-2"></i> 12月能效审计报告.pdf
                            </a>
                            <a href="/analyst/download/REP-2023-Q4" class="btn-download">
                                <i class="bi bi-file-earmark-spreadsheet text-success me-2"></i> Q4 季度成本分析.xlsx
                            </a>
                            <a href="/analyst/download/LOG-ERR-001" class="btn-download">
                                <i class="bi bi-file-earmark-code text-secondary me-2"></i> 系统异常日志.log
                            </a>
                        </div>
                    </div>
                </div>
            </div>

            <div class="card mb-4">
                <div class="card-header py-3 d-flex justify-content-between align-items-center">
                    <h5 class="mb-0"><i class="bi bi-list-task text-primary me-2"></i> 历史工单记录</h5>
                    <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#orderModal">
                        <i class="bi bi-plus-lg"></i> 发起新工单
                    </button>
                </div>
                <div class="card-body p-0">
                    <table class="table table-hover mb-0 align-middle">
                        <thead class="table-light">
                            <tr>
                                <th class="ps-4">工单号</th>
                                <th>派单时间</th>
                                <th>内容摘要</th>
                                <th>指派给</th>
                                <th>状态</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${orderList}" var="order">
                                <tr>
                                    <td class="ps-4 fw-bold text-muted small">${order.orderId}</td>
                                    <td><fmt:formatDate value="${order.dispatchTime}" pattern="MM-dd HH:mm"/></td>
                                    <td>${order.result}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${empty order.staffId}">
                                                <span class="badge bg-secondary text-white">公海池</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-info text-dark">
                                                    <i class="bi bi-person-fill"></i> ${order.staffId}
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <span class="badge ${order.checkStatus == '待接单' ? 'bg-warning text-dark' : 'bg-success'}">
                                            ${order.checkStatus}
                                        </span>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty orderList}">
                                <tr>
                                    <td colspan="5" class="text-center py-5 text-muted">
                                        <i class="bi bi-inbox fs-1 d-block mb-2"></i>
                                        暂无历史记录
                                    </td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
            
        </div>
    </div>
</div>

<div class="modal fade" id="orderModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header bg-light">
                <h5 class="modal-title"><i class="bi bi-send-plus"></i> 发起维修工单</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            
            <div class="modal-body">
                <form action="/analyst/createOrder" method="post">
                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                    
                    <div class="mb-3">
                        <label class="form-label text-muted small">故障/任务描述 <span class="text-danger">*</span></label>
                        <textarea name="reason" class="form-control" rows="3" placeholder="请详细描述异常情况..." required></textarea>
                    </div>

                    <div class="mb-3">
                        <label class="form-label text-muted small">紧急程度</label>
                        <select name="urgency" class="form-select">
                            <option value="一般">🟢 一般 (24h内响应)</option>
                            <option value="紧急">🟠 紧急 (4h内响应)</option>
                            <option value="特急">🔴 特急 (立即响应)</option>
                        </select>
                    </div>

                    <div class="mb-3">
                        <label class="form-label text-muted small">指派维修人员</label>
                        <div class="input-group">
                            <span class="input-group-text bg-white"><i class="bi bi-person-badge"></i></span>
                            <select name="staffId" class="form-select">
                                <option value="">-- 暂不指定 (放入公海池) --</option>
                                <c:forEach items="${staffList}" var="staff">
                                    <option value="${staff.staffId}">
                                        ${staff.staffName} (联系: ${staff.staffContact})
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="form-text small">如果不选择，工单将进入“待接单”池供抢单。</div>
                    </div>

                    <div class="d-grid mt-4">
                        <button type="submit" class="btn btn-primary">确认下发</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
    document.addEventListener("DOMContentLoaded", function() {
        const canvas = document.getElementById('energyChart');
        if (canvas) {
            const ctx = canvas.getContext('2d');
            
            // 创建渐变色背景
            const gradient = ctx.createLinearGradient(0, 0, 0, 400);
            gradient.addColorStop(0, 'rgba(13, 110, 253, 0.5)'); // 顶部蓝色
            gradient.addColorStop(1, 'rgba(13, 110, 253, 0)');    // 底部透明

            new Chart(ctx, {
                type: 'line', 
                data: {
                    labels: ['12-10', '12-11', '12-12', '12-13', '12-14', '12-15', '12-16'],
                    datasets: [{
                        label: '每日能耗成本 (元)',
                        data: [4200, 3900, 4500, 4100, 3800, 3600, 3950],
                        borderColor: '#0d6efd',
                        backgroundColor: gradient,
                        borderWidth: 2,
                        tension: 0.4,
                        pointBackgroundColor: '#fff',
                        fill: true
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: { display: true } 
                    },
                    scales: {
                        x: { 
                            grid: { display: false },
                            ticks: { color: '#666' } // 调整为深色字体以适应白底
                        },
                        y: { 
                            beginAtZero: false,
                            ticks: { color: '#666' } // 调整为深色字体以适应白底
                        }
                    }
                }
            });
        }
    });
</script>

</body>
</html>