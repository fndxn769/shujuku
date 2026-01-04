<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>系统日志审计</title>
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
            <a href="/admin/roles"><i class="bi bi-shield-lock me-2"></i> 角色访问控制</a>
            <a href="/admin/alarms"><i class="bi bi-bell me-2"></i> 告警规则配置</a>
            <a href="/admin/logs" class="active"><i class="bi bi-journal-text me-2"></i> 系统日志审计</a>
        </div>

        <div class="col-md-10 p-4">
            <h4 class="mb-4"><i class="bi bi-clock-history"></i> 系统操作日志</h4>

            <div class="card">
                <div class="card-body p-0">
                    <table class="table table-striped mb-0">
                        <thead>
                        <tr>
                            <th>时间</th>
                            <th>操作用户</th>
                            <th>IP地址</th>
                            <th>操作模块</th>
                            <th>详情</th>
                            <th>结果</th>
                        </tr>
                        </thead>
                        <tbody class="small">
                        <tr>
                            <td>2023-12-19 10:42:01</td>
                            <td>admin</td>
                            <td>192.168.1.10</td>
                            <td>数据备份</td>
                            <td>执行全量数据库备份</td>
                            <td><span class="text-success">成功</span></td>
                        </tr>
                        <tr>
                            <td>2023-12-19 10:15:33</td>
                            <td>zhangsan</td>
                            <td>192.168.1.105</td>
                            <td>工单系统</td>
                            <td>提交报修工单 (WO-2023001)</td>
                            <td><span class="text-success">成功</span></td>
                        </tr>
                        <tr>
                            <td>2023-12-19 09:30:12</td>
                            <td>lisi</td>
                            <td>192.168.1.112</td>
                            <td>用户登录</td>
                            <td>尝试登录系统 (密码错误)</td>
                            <td><span class="text-danger">失败</span></td>
                        </tr>
                        <tr>
                            <td>2023-12-19 09:00:00</td>
                            <td>SYSTEM</td>
                            <td>localhost</td>
                            <td>自动任务</td>
                            <td>每日能耗数据归档</td>
                            <td><span class="text-success">成功</span></td>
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