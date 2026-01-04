<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html>
<head>
    <title>工单调度中心 - 智慧能源管理系统</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">
    <style>
        body { background-color: #f4f6f9; overflow-x: hidden; }
        /* 侧边栏样式优化 */
        .sidebar { min-height: 100vh; background: #212529; color: white; padding-top: 20px; }
        .nav-pills .nav-link { 
            color: rgba(255,255,255,.75); 
            margin-bottom: 8px; 
            border-radius: 8px;
            text-align: left;
            padding: 12px 20px;
        }
        .nav-pills .nav-link:hover { color: white; background: rgba(255,255,255,.1); }
        .nav-pills .nav-link.active { background-color: #0d6efd; color: white; box-shadow: 0 4px 6px rgba(0,0,0,0.2); }
        
        /* 卡片特效 */
        .stat-card { transition: transform 0.2s; border: none; border-radius: 12px; }
        .stat-card:hover { transform: translateY(-5px); }
        
        .main-content { padding: 30px; }
        .fade-in { animation: fadeIn 0.5s ease-in-out; }
        @keyframes fadeIn { from { opacity: 0; } to { opacity: 1; } }
    </style>
</head>
<body>

<div class="container-fluid">
    <div class="row">
        
        <div class="col-md-2 sidebar d-flex flex-column">
            <h4 class="mb-4 text-center text-white"><i class="bi bi-tools"></i> 调度中心</h4>
            
            <div class="d-flex align-items-center mb-4 px-3">
                <div class="bg-secondary rounded-circle p-2 text-center" style="width: 45px; height: 45px;">
                    <i class="bi bi-person-fill text-white"></i>
                </div>
                <div class="ms-3">
                    <div class="fw-bold text-white">${currentUsername}</div>
                    <small class="text-white-50" style="font-size: 0.8rem;">工单管理员</small>
                </div>
            </div>

            <div class="nav flex-column nav-pills me-3" id="v-pills-tab" role="tablist" aria-orientation="vertical">
                <button class="nav-link active" id="v-pills-home-tab" data-bs-toggle="pill" data-bs-target="#v-pills-home" type="button" role="tab">
                    <i class="bi bi-speedometer2 me-2"></i> 工作概览
                </button>
                
                <button class="nav-link" id="v-pills-profile-tab" data-bs-toggle="pill" data-bs-target="#v-pills-profile" type="button" role="tab">
                    <i class="bi bi-list-check me-2"></i> 全部工单历史
                </button>
                
                <button class="nav-link" id="v-pills-messages-tab" data-bs-toggle="pill" data-bs-target="#v-pills-messages" type="button" role="tab">
                    <i class="bi bi-people me-2"></i> 人员状态监控
                </button>
            </div>

            <div class="mt-auto mb-4 px-3">
                <a href="/logout" class="btn btn-outline-danger w-100">
                    <i class="bi bi-box-arrow-left me-2"></i> 退出系统
                </a>
            </div>
        </div>

        <div class="col-md-10 main-content bg-light">
            
            <c:if test="${not empty msg}">
                <div class="alert alert-success alert-dismissible fade show shadow-sm" role="alert">
                    <i class="bi bi-check-circle-fill me-2"></i> ${msg}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <div class="tab-content" id="v-pills-tabContent">
                
                <div class="tab-pane fade show active fade-in" id="v-pills-home" role="tabpanel">
                    <h4 class="mb-4 text-dark border-start border-4 border-primary ps-3">工作台概览</h4>
                    
                    <div class="row mb-4">
                        <div class="col-md-3">
                            <div class="card stat-card bg-primary text-white p-3 h-100">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <h6 class="mb-0 text-white-50">待复查工单</h6>
                                        <h2 class="mb-0 fw-bold mt-2">${auditCount}</h2>
                                    </div>
                                    <i class="bi bi-clipboard-check fs-1 opacity-50"></i>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="card stat-card bg-white text-dark p-3 h-100 shadow-sm border-0">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <h6 class="mb-0 text-muted">处理中工单</h6>
                                        <h2 class="mb-0 fw-bold mt-2 text-warning">${processingCount}</h2>
                                    </div>
                                    <i class="bi bi-gear-wide-connected fs-1 text-warning opacity-50"></i>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="card stat-card bg-white text-dark p-3 h-100 shadow-sm border-0">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <h6 class="mb-0 text-muted">今日已完成</h6>
                                        <h2 class="mb-0 fw-bold mt-2 text-success">${completedCount}</h2>
                                    </div>
                                    <i class="bi bi-check-circle fs-1 text-success opacity-50"></i>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="card stat-card bg-info text-white p-3 h-100">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <h6 class="mb-0 text-white-50">在岗人员</h6>
                                        <h2 class="mb-0 fw-bold mt-2">${activeStaffCount}</h2>
                                    </div>
                                    <i class="bi bi-person-badge fs-1 opacity-50"></i>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="card shadow-sm border-0">
                        <div class="card-header bg-white py-3">
                            <h5 class="mb-0 text-primary"><i class="bi bi-exclamation-circle"></i> 待办：工单验收</h5>
                        </div>
                        <div class="card-body p-0">
                            <table class="table table-hover mb-0 align-middle">
                                <thead class="table-light">
                                    <tr>
                                        <th>工单号</th>
                                        <th>故障/原因</th>
                                        <th>执行人</th>
                                        <th>提交时间</th>
                                        <th class="text-end">操作</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${pendingOrders}" var="order">
                                        <tr>
                                            <td class="fw-bold text-primary">${order.orderId}</td>
                                            <td>${order.result}</td>
                                            <td><span class="badge bg-light text-dark border">${order.staffId}</span></td>
                                            <td><fmt:formatDate value="${order.dispatchTime}" pattern="yyyy-MM-dd HH:mm"/></td>
                                            <td class="text-end">
                                                <form action="/work-order-mgr/audit/process" method="post" class="d-inline-block">
                                                    <input type="hidden" name="orderId" value="${order.orderId}">
                                                    <button type="submit" name="action" value="PASS" class="btn btn-sm btn-success me-1">
                                                        <i class="bi bi-check-lg"></i> 通过
                                                    </button>
                                                    <button type="submit" name="action" value="REJECT" class="btn btn-sm btn-outline-danger">
                                                        <i class="bi bi-x-lg"></i> 驳回
                                                    </button>
                                                </form>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                    <c:if test="${empty pendingOrders}">
                                        <tr>
                                            <td colspan="5" class="text-center py-5 text-muted">
                                                <i class="bi bi-emoji-smile fs-1 d-block mb-3"></i>
                                                太棒了！所有待办工单已全部处理完毕。
                                            </td>
                                        </tr>
                                    </c:if>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <div class="tab-pane fade fade-in" id="v-pills-profile" role="tabpanel">
                    <h4 class="mb-4 text-dark border-start border-4 border-info ps-3">全部工单历史记录</h4>
                    
                    <div class="card shadow-sm border-0">
                        <div class="card-body">
                            <table class="table table-striped table-hover align-middle">
                                <thead class="table-dark">
                                    <tr>
                                        <th>状态</th>
                                        <th>工单ID</th>
                                        <th>故障描述</th>
                                        <th>运维人员</th>
                                        <th>下发时间</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${allOrders}" var="o">
                                        <tr>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${o.checkStatus == '已存档'}"><span class="badge bg-success">已完成</span></c:when>
                                                    <c:when test="${o.checkStatus == '待复查'}"><span class="badge bg-primary">待复查</span></c:when>
                                                    <c:when test="${o.checkStatus == '未通过'}"><span class="badge bg-danger">被驳回</span></c:when>
                                                    <c:otherwise><span class="badge bg-warning text-dark">${o.checkStatus}</span></c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td class="font-monospace">${o.orderId}</td>
                                            <td>${o.result}</td>
                                            <td>${o.staffId != null ? o.staffId : '<span class="text-muted">未指派</span>'}</td>
                                            <td><fmt:formatDate value="${o.dispatchTime}" pattern="yyyy-MM-dd HH:mm"/></td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <div class="tab-pane fade fade-in" id="v-pills-messages" role="tabpanel">
                    <h4 class="mb-4 text-dark border-start border-4 border-success ps-3">维修人员状态监控</h4>
                    
                    <div class="row g-4">
                        <c:forEach items="${staffList}" var="staff">
                            <div class="col-md-4">
                                <div class="card shadow-sm border-0 h-100">
                                    <div class="card-body d-flex align-items-center">
                                        <div class="flex-shrink-0">
                                            <div class="bg-light rounded-circle p-3 text-primary">
                                                <i class="bi bi-person-bounding-box fs-3"></i>
                                            </div>
                                        </div>
                                        <div class="flex-grow-1 ms-3">
                                            <h5 class="mb-1">${staff.staffName}</h5>
                                            <p class="mb-1 text-muted small">工号: <span class="font-monospace">${staff.staffId}</span></p>
                                            <span class="badge bg-success bg-opacity-10 text-success border border-success">
                                                <span class="spinner-grow spinner-grow-sm me-1" role="status" style="width: 0.5rem; height: 0.5rem;"></span>
                                                状态: 空闲 / 在岗
                                            </span>
                                        </div>
                                    </div>
                                    <div class="card-footer bg-white border-top-0 text-end">
									    <button class="btn btn-sm btn-outline-primary" 
									            onclick="showStaffHistory('${staff.staffId}', '${staff.staffName}')">
									        <i class="bi bi-clock-history me-1"></i> 查看任务记录
									    </button>
									</div>
                                </div>
                            </div>
                        </c:forEach>
                        
                        <c:if test="${empty staffList}">
                            <div class="col-12 text-center text-muted py-5">
                                暂无人员数据，请联系管理员添加维修工档案。
                            </div>
                        </c:if>
                    </div>
                </div>

            </div> </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
    // 定义 API 路径 (对应 Controller 里的 @GetMapping("/work-order-mgr/api/history"))
    const API_URL = "/work-order-mgr/api/history";

    function showStaffHistory(targetStaffId, targetStaffName) {
        
        // 1. 设置弹窗标题
        document.getElementById('modalStaffName').innerText = targetStaffName;
        
        // 2. 获取 DOM 元素
        var tbody = document.getElementById('modalTableBody');
        var noRecordTip = document.getElementById('noRecordTip');
        var errorTip = document.getElementById('errorTip');
        
        // 3. 重置 UI 状态 (显示加载动画)
        noRecordTip.style.display = 'none';
        errorTip.style.display = 'none';
        tbody.innerHTML = `
            <tr>
                <td colspan="4" class="text-center py-4">
                    <div class="spinner-border text-primary" role="status"></div>
                    <div class="mt-2 text-muted">正在从服务器加载数据...</div>
                </td>
            </tr>
        `;

        // 4. 显示弹窗
        var myModal = new bootstrap.Modal(document.getElementById('staffHistoryModal'));
        myModal.show();

        // 5. 发起 AJAX 请求
        fetch(API_URL + "?staffId=" + targetStaffId)
            .then(response => {
                if (!response.ok) throw new Error("Network response was not ok");
                return response.json();
            })
            .then(data => {
                // 清空加载动画
                tbody.innerHTML = "";

                if (data.length === 0) {
                    noRecordTip.style.display = 'block';
                } else {
                    // 循环渲染每一行数据
                    data.forEach(order => {
                        // 根据状态决定颜色 (前端逻辑)
                        let badgeClass = "bg-secondary";
                        let statusText = order.status || "未知";

                        if (statusText === '已存档' || statusText === '完成') badgeClass = "bg-success";
                        else if (statusText === '待复查') badgeClass = "bg-primary";
                        else if (statusText === '处理中') badgeClass = "bg-warning text-dark";
                        else if (statusText === '未通过') badgeClass = "bg-danger";

                        let row = `
                            <tr>
                                <td><span class="badge ` + badgeClass + `">` + statusText + `</span></td>
                                <td class="font-monospace">` + order.orderId + `</td>
                                <td>` + (order.result || '<span class="text-muted fst-italic">暂无描述</span>') + `</td>
                                <td>` + order.dispatchTime + `</td>
                            </tr>
                        `;
                        tbody.innerHTML += row;
                    });
                }
            })
            .catch(error => {
                console.error('Fetch error:', error);
                tbody.innerHTML = "";
                errorTip.style.display = 'block';
            });
    }
</script>
<div class="modal fade" id="staffHistoryModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header bg-primary text-white">
                <h5 class="modal-title">
                    <i class="bi bi-person-lines-fill me-2"></i> 
                    <span id="modalStaffName"></span> 的维修记录
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <table class="table table-hover align-middle">
                    <thead class="table-light">
                        <tr>
                            <th style="width: 15%">状态</th>
                            <th style="width: 20%">工单号</th>
                            <th style="width: 40%">故障/处理结果</th>
                            <th style="width: 25%">下发时间</th>
                        </tr>
                    </thead>
                    <tbody id="modalTableBody">
                        </tbody>
                </table>

                <div id="noRecordTip" class="text-center text-muted py-4" style="display:none;">
                    <i class="bi bi-inbox fs-1 d-block mb-2"></i>
                    该员工暂无历史维修记录
                </div>
                
                <div id="errorTip" class="text-center text-danger py-4" style="display:none;">
                    <i class="bi bi-exclamation-triangle fs-1 d-block mb-2"></i>
                    数据加载失败，请检查网络或联系管理员
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">关闭</button>
            </div>
        </div>
    </div>
</div>
</body>
</html>