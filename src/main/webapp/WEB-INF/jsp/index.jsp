<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>系统首页 - 智慧能源管理系统</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { 
            background-color: #f8f9fa; 
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            margin: 0;
        }
        .header { 
            background-color: #0d6efd; 
            color: white; 
            padding: 15px 20px;
        }
        .container {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 30px 0;
        }
        .welcome-card {
            width: 100%;
            max-width: 800px; /* 加宽一点以容纳更多按钮 */
            background: white;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            text-align: center;
        }
        .role-btn-group {
            margin-top: 30px;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); /* 自动网格布局 */
            gap: 20px;
        }
        .role-btn {
            padding: 15px;
            font-size: 1.1rem;
            border-radius: 8px;
            transition: transform 0.2s;
        }
        .role-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.15);
        }
        .logout-btn {
            margin-left: auto;
        }
        .user-badge {
            background-color: rgba(255,255,255,0.2);
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 0.9rem;
        }
    </style>
</head>
<body>

    <div class="header d-flex align-items-center">
        <h4 class="mb-0">⚡ 智慧能源管理系统</h4>
        <div class="logout-btn d-flex align-items-center">
            <span class="me-3 user-badge">
                <i class="bi bi-person-circle"></i> 
                当前用户：${pageContext.request.userPrincipal.name}
            </span>
            <a href="/logout" class="btn btn-outline-light btn-sm">退出登录</a>
        </div>
    </div>

    <% 
        // 获取当前用户的所有角色权限状态
        // 注意：这里假设 Spring Security 自动加了 ROLE_ 前缀。
        // 如果你的数据库存的是 ADMIN 且没加前缀，这里可能需要去掉 "ROLE_"，或者在 SecurityConfig 里统一处理。
        boolean isAdmin = request.isUserInRole("ADMIN");
        boolean isBoss = request.isUserInRole("ZONE_MGR");
        boolean isAnalyst = request.isUserInRole("AUDITOR");
        boolean isEnergy = request.isUserInRole("ENERGY_MGR");
        boolean isMaint = request.isUserInRole("MAINT");
        boolean isWoMgr = request.isUserInRole("WORK_ORDER_MGR");

        // 管理员拥有所有入口的可见权限（可选逻辑）
        if (isAdmin) {
            isBoss = true; isAnalyst = true; isEnergy = true; isMaint = true; isWoMgr = true;
        }
        
        boolean hasAnyRole = isAdmin || isBoss || isAnalyst || isEnergy || isMaint || isWoMgr;
    %>

    <div class="container">
        <div class="welcome-card">
            <h2 class="text-primary mb-3">欢迎回来，${pageContext.request.userPrincipal.name}</h2>
            <p class="text-muted">请选择您的工作台进入系统</p>

            <div class="role-btn-group">

                <% if (isBoss) { %>
                <a href="/boss/dashboard" class="btn btn-dark role-btn">
                    📊 决策管理大屏<br><small class="text-white-50">KPI / 成本核算</small>
                </a>
                <% } %>

                <% if (isAnalyst) { %>
                <a href="/analyst/dashboard" class="btn btn-info text-white role-btn">
                    📈 数据分析工作台<br><small class="text-white-50">模型预测 / 报表审计</small>
                </a>
                <% } %>

                <% if (isEnergy) { %>
                <a href="/energy/dashboard" class="btn btn-success role-btn">
                    🌱 能源监控中心<br><small class="text-white-50">能耗报表 / 峰谷分析</small>
                </a>
                <% } %>

                <% if (isWoMgr) { %>
                <a href="/work-order-mgr/dashboard" class="btn btn-secondary role-btn">
                    📋 工单调度中心<br><small class="text-white-50">审核派单 / 进度追踪</small>
                </a>
                <% } %>

                <% if (isMaint) { %>
                <a href="/maint/dashboard" class="btn btn-warning text-dark role-btn">
                    🛠️ 现场运维终端<br><small class="text-black-50">接单维修 / 结果反馈</small>
                </a>
                <% } %>

                <% if (isAdmin) { %>
                <a href="/admin/dashboard" class="btn btn-danger role-btn">
                    ⚙️ 系统管理后台<br><small class="text-white-50">用户配置 / 规则设置</small>
                </a>
                <% } %>

            </div>

            <% if (!hasAnyRole) { %>
                <div class="alert alert-warning mt-5">
                    <strong>⚠️ 账号未授权</strong><br>
                    您的账号暂无访问权限，请联系系统管理员分配角色。<br>
                    <small>当前账号: ${pageContext.request.userPrincipal.name}</small>
                </div>
            <% } %>

        </div>
    </div>

</body>
</html>