<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>角色权限配置</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">
    <style>
        .sidebar { min-height: 100vh; background-color: #343a40; }
        .sidebar a { color: #adb5bd; text-decoration: none; padding: 10px 20px; display: block; }
        .sidebar a:hover, .sidebar a.active { color: #fff; background-color: #495057; }
    </style>
</head>
<body>
<div class="container-fluid">
    <div class="row">
        <div class="col-md-2 sidebar p-0">
            <h5 class="text-white p-3 border-bottom border-secondary">系统管理</h5>
            <a href="/admin/dashboard"><i class="bi bi-speedometer2 me-2"></i> 运行监控</a>
            <a href="/admin/users"><i class="bi bi-people me-2"></i> 用户与权限管理</a>
            <a href="/admin/roles" class="active"><i class="bi bi-shield-lock me-2"></i> 角色访问控制</a>
            <a href="/admin/alarms"><i class="bi bi-bell me-2"></i> 告警规则配置</a>
            <a href="/admin/logs"><i class="bi bi-journal-text me-2"></i> 系统日志审计</a>
        </div>

        <div class="col-md-10 p-4">
            <h4 class="mb-4">角色权限矩阵</h4>
            
            <div class="row">
                <div class="col-md-4">
                    <div class="card h-100 border-danger mb-3">
                        <div class="card-header bg-danger text-white">
                            <i class="bi bi-cpu-fill"></i> ADMIN (管理员)
                        </div>
                        <div class="card-body">
                            <ul class="list-group list-group-flush">
                                <li class="list-group-item"><input type="checkbox" checked disabled> 用户管理 (增删改查)</li>
                                <li class="list-group-item"><input type="checkbox" checked disabled> 系统备份与还原</li>
                                <li class="list-group-item"><input type="checkbox" checked disabled> 查看所有日志</li>
                                <li class="list-group-item"><input type="checkbox" checked disabled> 告警参数配置</li>
                            </ul>
                        </div>
                        <div class="card-footer text-center">
                            <small class="text-muted">老师规定，不可修改</small>
                        </div>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card h-100 border-warning mb-3">
                        <div class="card-header bg-warning text-dark">
                            <i class="bi bi-tools"></i> MAINT (运维人员)
                        </div>
                        <div class="card-body">
                            <ul class="list-group list-group-flush">
                                <li class="list-group-item"><input type="checkbox" checked disabled> 接收派单任务</li>
                                <li class="list-group-item"><input type="checkbox" checked disabled> 提交维修工单</li>
                                <li class="list-group-item"><input type="checkbox" checked disabled> 查看设备实时状态</li>
                                <li class="list-group-item"><input type="checkbox" checked disabled> 删除系统用户</li>
                            </ul>
                        </div>
                        <div class="card-footer text-center">
                            <small class="text-muted">老师规定，不可修改</small>
                        </div>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card h-100 border-info mb-3">
                        <div class="card-header bg-info text-dark">
                            <i class="bi bi-graph-up"></i> ANALYST (分析师)
                        </div>
                        <div class="card-body">
                            <ul class="list-group list-group-flush">
                                <li class="list-group-item"><input type="checkbox" checked disabled> 导出能耗报表</li>
                                <li class="list-group-item"><input type="checkbox" checked disabled> 查看历史数据曲线</li>
                                <li class="list-group-item"><input type="checkbox" checked disabled> 生成优化建议</li>
                                <li class="list-group-item"><input type="checkbox" checked disabled> 操作数据库备份</li>
                            </ul>
                        </div>
                        <div class="card-footer text-center">
                            <small class="text-muted">老师规定，不可修改</small>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card h-100 border-info mb-3">
                        <div class="card-header bg-info text-dark">
                            <i class="bi bi-graph-up"></i> 系统管理员
                        </div>
                        <div class="card-body">
                            <ul class="list-group list-group-flush">
                                <li class="list-group-item"><input type="checkbox" checked disabled> 配置告警规则</li>
                                <li class="list-group-item"><input type="checkbox" checked disabled> 峰谷时段划分</li>
                                <li class="list-group-item"><input type="checkbox" checked disabled> 维护账号信息</li>
                                <li class="list-group-item"><input type="checkbox" checked disabled> 执行数据备份</li>
                            </ul>
                        </div>
                        <div class="card-footer text-center">
                            <small class="text-muted">老师规定，不可修改</small>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card h-100 border-info mb-3">
                        <div class="card-header bg-info text-dark">
                            <i class="bi bi-graph-up"></i> 企业管理层
                        </div>
                        <div class="card-body">
                            <ul class="list-group list-group-flush">
                                <li class="list-group-item"><input type="checkbox" checked disabled> 大屏查看能源</li>
                                <li class="list-group-item"><input type="checkbox" checked disabled> 决策设备维修</li>
                                <li class="list-group-item"><input type="checkbox" checked disabled> 查看能耗报告</li>
                                <li class="list-group-item"><input type="checkbox" checked disabled> 接收高等级告警推送</li>
                            </ul>
                        </div>
                        <div class="card-footer text-center">
                            <small class="text-muted">老师规定，不可修改</small>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card h-100 border-info mb-3">
                        <div class="card-header bg-info text-dark">
                            <i class="bi bi-graph-up"></i> 运维工单管理员
                        </div>
                        <div class="card-body">
                            <ul class="list-group list-group-flush">
                                <li class="list-group-item"><input type="checkbox" checked disabled> 审核告警信息真实性</li>
                                <li class="list-group-item"><input type="checkbox" checked disabled> 生成并分配运维工单</li>
                                <li class="list-group-item"><input type="checkbox" checked disabled> 复查运维处理结果</li>
                                <li class="list-group-item"><input type="checkbox" checked disabled> 跟踪工单处理进度</li>
                            </ul>
                        </div>
                        <div class="card-footer text-center">
                            <small class="text-muted">老师规定，不可修改</small>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>