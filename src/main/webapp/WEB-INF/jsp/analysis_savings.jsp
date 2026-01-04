<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>节能潜力挖掘 - 智慧能源系统</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">
    <style>
        body { background-color: #f0f2f5; }
        .sidebar { background: #fff; min-height: 100vh; box-shadow: 2px 0 5px rgba(0,0,0,0.05); }
        
        /* 卡片悬停特效 */
        .saving-card { 
            transition: all 0.3s ease; 
            border: 1px solid rgba(0,0,0,0.05);
        }
        .saving-card:hover { 
            transform: translateY(-5px); 
            box-shadow: 0 10px 20px rgba(0,0,0,0.1) !important; 
            border-color: #0d6efd;
        }
        
        /* 进度条样式 */
        .progress { height: 8px; border-radius: 4px; }
    </style>
</head>
<body>
<div class="container-fluid">
    <div class="row">
        <div class="col-md-2 sidebar py-3">
            <h5 class="text-primary mb-4 px-3"><i class="bi bi-graph-up"></i> 数据洞察</h5>
            <div class="nav flex-column nav-pills">
                <a class="nav-link ${activePage == 'predict' ? 'active' : ''}" href="/analyst/dashboard">光伏预测模型</a>
                <a class="nav-link ${activePage == 'analysis' ? 'active' : ''}" href="/analyst/energy-analysis">能耗关联分析</a>
                <a class="nav-link ${activePage == 'savings' ? 'active' : ''}" href="/analyst/savings">节能潜力挖掘</a>
                <a class="nav-link ${activePage == 'reports' ? 'active' : ''}" href="/analyst/reports">月度/季度报告</a>
            </div>
            
            <div class="mt-auto px-3 py-4 border-top">
                <small class="text-muted">分析师：${currentUsername}</small>
                <form action="/logout" method="post" class="mt-2">
                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                    <button class="btn btn-sm btn-outline-secondary w-100">登出</button>
                </form>
            </div>
        </div>

        <div class="col-md-10 p-5">
            
            <c:if test="${not empty msg}">
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    <i class="bi bi-check-circle-fill me-2"></i> ${msg}
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
            </c:if>

            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h2 class="mb-1"><i class="bi bi-lightbulb-fill text-warning"></i> 节能潜力挖掘 AI 引擎</h2>
                    <p class="text-muted mb-0">基于历史 30 天能耗数据分析生成的优化建议</p>
                </div>
                <button class="btn btn-primary" onclick="alert('正在重新扫描全厂设备能耗数据...')">
                    <i class="bi bi-arrow-clockwise"></i> 重新扫描全厂
                </button>
            </div>

            <div class="alert alert-info border-0 shadow-sm d-flex align-items-center p-4 mb-5">
                <i class="bi bi-info-circle-fill fs-1 me-4 text-info"></i>
                <div>
                    <h5 class="alert-heading fw-bold">发现 3 个高价值节能机会</h5>
                    <p class="mb-0">若应用所有 AI 建议策略，预计年度节省成本可达 <strong class="fs-5 text-dark">¥ 124,000</strong>，相当于减少碳排放 <strong class="text-dark">42 吨</strong>。</p>
                </div>
            </div>

            <div class="row g-4">
                
                <div class="col-md-4">
                    <div class="card bg-white shadow-sm saving-card h-100">
                        <div class="card-body">
                            <div class="d-flex justify-content-between mb-3">
                                <span class="badge bg-success bg-opacity-10 text-success px-3">高优先级</span>
                                <span class="text-muted small"><i class="bi bi-check-all"></i> 置信度 92%</span>
                            </div>
                            <h5 class="card-title fw-bold">2号厂房照明优化</h5>
                            <p class="card-text text-muted small mt-3">
                                检测到非工作时间（22:00-06:00）照明系统持续高负荷运行，与人员活动热力图不匹配。
                            </p>
                            
                            <div class="bg-light p-3 rounded mt-3 mb-3">
                                <small class="d-block text-muted mb-1">预计节省电量</small>
                                <div class="d-flex justify-content-between align-items-end">
                                    <span class="fw-bold text-success fs-5">15,000 kWh/年</span>
                                    <small class="text-success">+12%</small>
                                </div>
                                <div class="progress mt-2">
                                    <div class="progress-bar bg-success" role="progressbar" style="width: 85%"></div>
                                </div>
                            </div>
                            
                            <form action="/analyst/applyStrategy" method="post">
                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                <div class="d-grid">
                                    <button type="submit" class="btn btn-success btn-sm">
                                        <i class="bi bi-lightning-charge"></i> 应用自动控制策略
                                    </button>
                                </div>
                            </form>

                        </div>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card bg-white shadow-sm saving-card h-100">
                        <div class="card-body">
                            <div class="d-flex justify-content-between mb-3">
                                <span class="badge bg-warning bg-opacity-10 text-warning px-3">中优先级</span>
                                <span class="text-muted small"><i class="bi bi-check-all"></i> 置信度 78%</span>
                            </div>
                            <h5 class="card-title fw-bold">HVAC 空调组策略调整</h5>
                            <p class="card-text text-muted small mt-3">
                                关联分析显示，当前设定温度（23°C）与外部气温关联度低，建议动态上调至 25°C。
                            </p>

                            <div class="bg-light p-3 rounded mt-3 mb-3">
                                <small class="d-block text-muted mb-1">预计节省电量</small>
                                <div class="d-flex justify-content-between align-items-end">
                                    <span class="fw-bold text-warning fs-5">42,000 kWh/年</span>
                                    <small class="text-warning">+8%</small>
                                </div>
                                <div class="progress mt-2">
                                    <div class="progress-bar bg-warning" role="progressbar" style="width: 60%"></div>
                                </div>
                            </div>

                            <form action="/analyst/setTemperature" method="post">
                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                
                                <div class="input-group mb-2">
                                    <span class="input-group-text bg-white">目标温度</span>
                                    <input type="number" name="targetTemp" class="form-control" value="25.0" step="0.5" min="16" max="30">
                                    <span class="input-group-text bg-white">°C</span>
                                </div>

                                <div class="d-grid">
                                    <button type="submit" class="btn btn-warning text-dark btn-sm">
                                        <i class="bi bi-thermometer-half"></i> 下发温控指令
                                    </button>
                                </div>
                            </form>

                        </div>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card bg-white shadow-sm saving-card h-100">
                        <div class="card-body">
                            <div class="d-flex justify-content-between mb-3">
                                <span class="badge bg-danger bg-opacity-10 text-danger px-3">设备异常</span>
                                <span class="text-muted small"><i class="bi bi-robot"></i> AI 诊断</span>
                            </div>
                            <h5 class="card-title fw-bold">空压机漏气检测</h5>
                            <p class="card-text text-muted small mt-3">
                                3号空压机在待机状态下仍有周期性高频能耗波动，特征波形疑似存在管道泄漏。
                            </p>

                            <div class="bg-light p-3 rounded mt-3 mb-3">
                                <small class="d-block text-muted mb-1">潜在经济损失</small>
                                <div class="d-flex justify-content-between align-items-end">
                                    <span class="fw-bold text-danger fs-5">¥ 5,000 / 月</span>
                                    <small class="text-danger">高风险</small>
                                </div>
                                <div class="progress mt-2">
                                    <div class="progress-bar bg-danger" role="progressbar" style="width: 95%"></div>
                                </div>
                            </div>

                            <div class="d-grid">
                                <a href="/analyst/dashboard" class="btn btn-outline-danger btn-sm">前往主页生成报修单</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div> <div class="mt-5 pt-4 border-top">
                <h5 class="mb-3 fw-bold text-secondary"><i class="bi bi-clock-history"></i> 策略执行记录</h5>
                <div class="card border-0 shadow-sm">
                    <div class="card-body p-0">
                        <table class="table table-hover mb-0">
                            <thead class="bg-light">
                                <tr>
                                    <th class="ps-4">执行时间</th>
                                    <th>操作类型</th>
                                    <th>目标设备</th>
                                    <th>指令内容</th>
                                    <th>操作人</th>
                                    <th>状态</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${logs}" var="log">
                                    <tr>
                                        <td class="ps-4 text-muted small">${log.operTime}</td>
                                        <td><span class="badge bg-light text-dark border">${log.operType}</span></td>
                                        <td>${log.targetDevice}</td>
                                        <td class="text-primary font-monospace">${log.commandVal}</td>
                                        <td>${log.operator}</td>
                                        <td><span class="badge bg-success bg-opacity-10 text-success">执行成功</span></td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty logs}">
                                    <tr>
                                        <td colspan="6" class="text-center py-4 text-muted">暂无操作记录</td>
                                    </tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>