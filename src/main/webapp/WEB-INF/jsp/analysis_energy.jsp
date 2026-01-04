<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>能耗关联分析</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">
    <style>
        body { background-color: #f0f2f5; }
        .sidebar { background: #fff; min-height: 100vh; }
        .kpi-card { border-left: 4px solid #0d6efd; }
    </style>
</head>
<body>
<div class="container-fluid">
    <div class="row">
        <div class="col-md-2 sidebar py-3">
            <h5 class="text-primary mb-4 px-3"><i class="bi bi-graph-up"></i> 数据洞察</h5>
            <div class="nav flex-column nav-pills">
                <a class="nav-link" href="/analyst/dashboard">光伏预测模型</a>
                <a class="nav-link active" href="/analyst/energy-analysis">能耗关联分析</a>
                <a class="nav-link" href="/analyst/savings">节能潜力挖掘</a>
                <a class="nav-link" href="/analyst/reports">月度/季度报告</a>
            </div>
            <div class="mt-auto px-3 py-4 border-top">
                <small class="text-muted">分析师：${currentUsername}</small>
            </div>
        </div>

        <div class="col-md-10 p-5">
            <h2 class="mb-4">能耗与环境因子关联分析</h2>

            <div class="row mb-4">
                <div class="col-md-4">
                    <div class="card shadow-sm kpi-card h-100">
                        <div class="card-body">
                            <h6 class="text-muted">平均环境温度</h6>
                            <h3>${avgTemp} <small class="text-muted fs-6">↑ 2.1%</small></h3>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card shadow-sm kpi-card h-100" style="border-color: #198754">
                        <div class="card-body">
                            <h6 class="text-muted">总耗电量 (今日)</h6>
                            <h3>${powerConsumption}</h3>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card shadow-sm kpi-card h-100" style="border-color: #ffc107">
                        <div class="card-body">
                            <h6 class="text-muted">关联度系数 (R²)</h6>
                            <h3>0.85 <small class="text-muted fs-6">强相关</small></h3>
                        </div>
                    </div>
                </div>
            </div>

            <div class="card shadow-sm border-0 mb-4">
                <div class="card-header bg-white">
                    <h5 class="mb-0">温度 vs 能耗 散点回归分析</h5>
                </div>
                <div class="card-body text-center py-5 bg-light">
                    <i class="bi bi-bar-chart-line fs-1 text-muted"></i>
                    <p class="mt-3 text-muted">此处应集成 ECharts 或 Highcharts 图表组件</p>
                    <p>（X轴：温度 / Y轴：负荷kW）</p>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>