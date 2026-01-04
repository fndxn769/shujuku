<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>报表下载中心</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">
    <style>
        body { background-color: #f0f2f5; }
        .sidebar { background: #fff; min-height: 100vh; }
    </style>
</head>
<body>
<div class="container-fluid">
    <div class="row">
        <div class="col-md-2 sidebar py-3">
            <h5 class="text-primary mb-4 px-3"><i class="bi bi-graph-up"></i> 数据洞察</h5>
            <div class="nav flex-column nav-pills">
                <a class="nav-link" href="/analyst/dashboard">光伏预测模型</a>
                <a class="nav-link" href="/analyst/energy-analysis">能耗关联分析</a>
                <a class="nav-link" href="/analyst/savings">节能潜力挖掘</a>
                <a class="nav-link active" href="/analyst/reports">月度/季度报告</a>
            </div>
            <div class="mt-auto px-3 py-4 border-top">
                <small class="text-muted">分析师：${currentUsername}</small>
            </div>
        </div>

        <div class="col-md-10 p-5">
            <h2 class="mb-4"><i class="bi bi-file-earmark-pdf"></i> 报表下载中心</h2>

            <div class="card shadow-sm border-0">
                <div class="card-body">
                    <table class="table table-hover align-middle">
                        <thead class="bg-light">
                            <tr>
                                <th>报告名称</th>
                                <th>生成日期</th>
                                <th>类型</th>
                                <th>大小</th>
                                <th>操作</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td><i class="bi bi-file-text text-primary"></i> 2025年11月能耗月报</td>
                                <td>2025-12-01</td>
                                <td><span class="badge bg-info">自动生成</span></td>
                                <td>2.4 MB</td>
                                <td><a href="/analyst/download/202511_Mon" class="btn btn-sm btn-outline-primary"><i class="bi bi-download"></i> 下载</a></td>
                            </tr>
                            <tr>
                                <td><i class="bi bi-file-text text-primary"></i> 2025年Q3季度审计报告</td>
                                <td>2025-10-15</td>
                                <td><span class="badge bg-warning text-dark">人工审核</span></td>
                                <td>5.1 MB</td>
                                <td><a href="/analyst/download/2025Q3_Audit" class="btn btn-sm btn-outline-primary"><i class="bi bi-download"></i> 下载</a></td>
                            </tr>
                            <tr>
                                <td><i class="bi bi-file-text text-primary"></i> 异常事件详细归因日志</td>
                                <td>2025-12-18</td>
                                <td><span class="badge bg-danger">紧急</span></td>
                                <td>800 KB</td>
                                <td><a href="/analyst/download/Log_Err_1218" class="btn btn-sm btn-outline-primary"><i class="bi bi-download"></i> 下载</a></td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>