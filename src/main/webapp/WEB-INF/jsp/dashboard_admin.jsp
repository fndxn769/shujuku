<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>系统管理员工作台 - 智慧能源管理系统</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">
    <style>
        .sidebar { min-height: 100vh; background-color: #343a40; }
        .sidebar a { color: #adb5bd; text-decoration: none; padding: 10px 20px; display: block; border-left: 3px solid transparent; }
        .sidebar a:hover { color: #fff; background-color: #495057; border-left-color: #0d6efd; }
        .sidebar a.active { color: #fff; background-color: #495057; border-left-color: #0d6efd; }
        .stat-card { transition: transform 0.2s; cursor: pointer; }
        .stat-card:hover { transform: translateY(-5px); }
    </style>
</head>
<body>

<nav class="navbar navbar-dark bg-dark px-3 shadow">
    <a class="navbar-brand" href="#">
        <i class="bi bi-cpu-fill me-2"></i>智慧能源管理系统 <span class="badge bg-danger">ADMIN</span>
    </a>
    <div class="d-flex align-items-center text-white">
        <span class="me-3"><i class="bi bi-person-circle"></i> ${currentUsername}</span>
        <form action="/logout" method="post" class="m-0">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
            <button class="btn btn-outline-light btn-sm" type="submit">退出</button>
        </form>
    </div>
</nav>

<div class="container-fluid">
    <div class="row">
        <div class="col-md-2 sidebar p-0">
		    <h5 class="text-white p-3 border-bottom border-secondary m-0">系统管理</h5>
		    
		    <a href="/admin/dashboard" class="active"><i class="bi bi-speedometer2 me-2"></i> 运行监控</a>
		    
		    <a href="/admin/users"><i class="bi bi-people me-2"></i> 用户与权限管理</a>
		    
		    <a href="/admin/roles"><i class="bi bi-shield-lock me-2"></i> 角色访问控制</a>
		    
		    <a href="/admin/alarms"><i class="bi bi-bell me-2"></i> 告警规则配置</a>
		    
		    <a href="/admin/logs"><i class="bi bi-journal-text me-2"></i> 系统日志审计</a>
		    
		    <form action="/admin/backup" method="post" id="navBackupForm">
		        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
		        <a href="javascript:document.getElementById('navBackupForm').submit();"><i class="bi bi-database me-2"></i> 数据备份恢复</a>
		    </form>
		</div>

        <div class="col-md-10 p-4 bg-light">
            
            <c:if test="${not empty msg}">
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    <i class="bi bi-check-circle-fill me-2"></i> ${msg}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <div class="d-flex justify-content-between align-items-center mb-4">
                <h4>系统运行概览</h4>
                <small class="text-muted">系统时间：<fmt:formatDate value="${serverTime}" pattern="yyyy-MM-dd HH:mm:ss"/></small>
            </div>

            <div class="row mb-4">
                <div class="col-md-4">
                    <div class="card stat-card text-white bg-primary mb-3" onclick="window.location.href='/admin/users'">
                        <div class="card-body">
                            <h5 class="card-title"><i class="bi bi-people-fill"></i> 系统总用户</h5>
                            <h2 class="display-4 fw-bold">${userCount}</h2>
                            <p class="card-text">当前活跃账号</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
				    <div class="card stat-card text-white bg-warning mb-3" style="cursor: pointer;" onclick="window.location.href='/admin/audit'">
				        <div class="card-body">
				            <h5 class="card-title"><i class="bi bi-clipboard-check"></i> 待办工单</h5>
				            <h2 class="display-4 fw-bold">${pendingAudit}</h2>
				            <p class="card-text">等待复查审核</p>
				        </div>
				    </div>
				</div>
                <div class="col-md-4">
				    <div class="card stat-card text-white bg-success mb-3" style="cursor: pointer;" onclick="window.location.href='/admin/staffs'">
				        <div class="card-body">
				            <h5 class="card-title"><i class="bi bi-tools"></i> 运维团队</h5>
				            <h2 class="display-4 fw-bold"><i class="bi bi-person-lines-fill"></i></h2>
				            <p class="card-text">查看所有维修人员档案</p>
				        </div>
				    </div>
				</div>
            </div>

            <div class="card shadow-sm">
                <div class="card-header bg-white">
                    <h5 class="mb-0">快速操作</h5>
                </div>
                <div class="card-body">
                    <button class="btn btn-outline-primary me-2" data-bs-toggle="modal" data-bs-target="#createUserModal">
                        <i class="bi bi-person-plus"></i> 新建用户
                    </button>
                    
                    <a href="#" class="btn btn-outline-danger me-2" onclick="alert('正在提取最近的 Error Log...')">
                        <i class="bi bi-bug"></i> 查看异常日志
                    </a>

                    <form action="/admin/backup" method="post" style="display:inline;">
                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                        <button class="btn btn-outline-secondary" type="submit" onclick="return confirm('确定要立即执行全量备份吗？可能需要几秒钟。')">
                            <i class="bi bi-cloud-arrow-down"></i> 立即备份数据库<br/>(请根据给出的地址在文件夹上方输入地址并回车)
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="modal fade" id="createUserModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <form action="/admin/createUser" method="post">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                
                <div class="modal-header">
                    <h5 class="modal-title">快速添加用户</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">用户名</label>
                        <input type="text" name="newUsername" class="form-control" required placeholder="例如: admin2">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">分配角色</label>
                        <select name="newRole" class="form-select">
                             <option value="ENERGY_MGR">能源主管 (Energy Manager)</option>
			                <option value="MAINT">运维工程师 (Maintenance Staff)</option>
			                <option value="ZONE_MGR">厂区负责人 (Zone Manager)</option>
			          		<option value="AUDITOR">安全审计员 (Security Auditor)</option>
			              	<option value="USER">普通员工 (General User)</option>
                        </select>
                    </div>
                    <div class="alert alert-warning small">
                        <i class="bi bi-exclamation-triangle"></i> 默认密码将设置为: 123456
                    </div>
                </div>
                
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
                    <button type="submit" class="btn btn-primary">确认创建</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>