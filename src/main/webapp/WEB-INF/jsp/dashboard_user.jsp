<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html>
<head>
    <title>企业报修中心</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">
    <style>
        body { background-color: #f4f6f9; font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif; }
        .hero-header {
            background: linear-gradient(135deg, #0d6efd 0%, #0dcaf0 100%);
            color: white;
            padding: 3rem 0;
            margin-bottom: -3rem; /* 让卡片嵌入背景 */
            border-radius: 0 0 20px 20px;
        }
        .main-card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 0.5rem 1rem rgba(0, 0, 0, 0.1);
            background: white;
        }
        .status-badge { font-size: 0.85em; padding: 0.5em 0.8em; }
    </style>
</head>
<body>

<div class="hero-header text-center">
    <div class="container">
        <h2 class="fw-bold"><i class="bi bi-tools"></i> 故障报修服务台</h2>
        <p class="opacity-75">填写下方信息，运维团队将迅速响应</p>
        <div class="badge bg-white text-primary bg-opacity-75 text-dark">
            <i class="bi bi-person-circle"></i> 当前用户: ${currentUser}
        </div>
    </div>
</div>

<div class="container pb-5">
    <div class="row justify-content-center">
        <div class="col-lg-9">
            
            <c:if test="${param.success}">
                <div class="alert alert-success alert-dismissible fade show mt-5 shadow-sm" role="alert">
                    <i class="bi bi-check-circle-fill me-2"></i> <strong>提交成功！</strong> 工单已生成，请在下方查看进度。
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <div class="card main-card mt-5 mb-5">
                <div class="card-header bg-white border-0 pt-4 px-4 pb-0">
                    <h5 class="fw-bold text-primary"><i class="bi bi-pencil-square"></i> 新增报修申请</h5>
                </div>
                <div class="card-body p-4">
                    <form action="/user/submit" method="post">
                        <div class="row g-3">
                            
                            <div class="col-md-12">
                                <label class="form-label fw-bold">故障区域 <span class="text-danger">*</span></label>
                                <div class="input-group">
                                    <span class="input-group-text bg-light"><i class="bi bi-geo-alt"></i></span>
                                    <select name="location" class="form-select" required>
                                        <option value="" selected disabled>-- 请选择故障所在的区域 --</option>
                                        <c:forEach items="${zoneList}" var="zone">
                                            <option value="${zone.zoneName}">${zone.zoneName}</option>
                                        </c:forEach>
                                    </select>
                                </div>
                            </div>

                            <div class="col-md-12">
                                <label class="form-label fw-bold">关联设备 (可选)</label>
                                <div class="input-group">
                                    <span class="input-group-text bg-light"><i class="bi bi-hdd-rack"></i></span>
                                    <select name="equipId" class="form-select">
                                        <option value="" selected>-- 不关联特定设备 (仅区域报修) --</option>
                                        <c:forEach items="${equipList}" var="item">
                                            <option value="${item.equipId}">
                                                ${item.equipName} (ID: ${item.equipId})
                                            </option>
                                        </c:forEach>
                                    </select>
                                </div>
                                <div class="form-text text-muted small">若是具体设备故障，请务必选择设备，以便系统自动生成告警。</div>
                            </div>

                            <div class="col-md-12">
                                <label class="form-label fw-bold">紧急程度</label>
                                <div class="bg-light p-2 rounded border d-flex gap-4">
                                    <div class="form-check">
                                        <input class="form-check-input" type="radio" name="priority" id="p1" value="一般" checked>
                                        <label class="form-check-label" for="p1">
                                            <span class="badge bg-secondary">一般</span> 日常维修
                                        </label>
                                    </div>
                                    <div class="form-check">
                                        <input class="form-check-input" type="radio" name="priority" id="p2" value="紧急">
                                        <label class="form-check-label" for="p2">
                                            <span class="badge bg-danger">紧急</span> 阻断业务
                                        </label>
                                    </div>
                                </div>
                            </div>

                            <div class="col-12">
                                <label class="form-label fw-bold">故障详情 <span class="text-danger">*</span></label>
                                <textarea name="description" class="form-control" rows="3" placeholder="请描述具体故障现象..." required></textarea>
                            </div>

                            <div class="col-12 text-end">
                                <button type="submit" class="btn btn-primary px-5 fw-bold">
                                    <i class="bi bi-send-fill me-1"></i> 立即提交
                                </button>
                            </div>
                        </div>
                    </form>
                </div>
            </div>

            <h5 class="mb-3 border-start border-4 border-primary ps-3 fw-bold">以往报修记录</h5>
            <div class="card border-0 shadow-sm">
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead class="table-light">
                            <tr>
                                <th scope="col">状态</th>
                                <th scope="col">报修时间</th>
                                <th scope="col">类型</th>
                                <th scope="col">处理结果 / 描述</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${myRequests}" var="req">
                                <tr>
                                    <td>
                                        <c:choose>
                                            <c:when test="${req.checkStatus == '待派单'}">
                                                <span class="badge bg-secondary status-badge">等待接单</span>
                                            </c:when>
                                            <c:when test="${req.checkStatus == '处理中'}">
                                                <span class="badge bg-warning text-dark status-badge">维修中</span>
                                            </c:when>
                                            <c:when test="${req.checkStatus == '已存档'}">
                                                <span class="badge bg-success status-badge">已完成</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-info text-dark status-badge">${req.checkStatus}</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>

                                    <td class="text-muted small">
                                        <fmt:formatDate value="${req.dispatchTime}" pattern="yyyy-MM-dd HH:mm"/>
                                    </td>

                                    <td>
                                        <c:if test="${not empty req.alarmId}">
                                            <span class="badge bg-warning text-dark mb-1">
                                                <i class="bi bi-exclamation-triangle-fill"></i> 设备告警
                                            </span>
                                        </c:if>
                                        
                                        <c:if test="${empty req.alarmId}">
                                            <span class="badge bg-info text-dark bg-opacity-10 border border-info">
                                                <i class="bi bi-person-fill"></i> 区域报修
                                            </span>
                                        </c:if>
                                    </td>

                                    <td>
                                        <div style="max-width: 300px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis;">
                                            <c:if test="${empty req.result}"><span class="text-muted">-</span></c:if>
                                            ${req.result}
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                            
                            <c:if test="${empty myRequests}">
                                <tr>
                                    <td colspan="4" class="text-center py-5 text-muted">
                                        <i class="bi bi-inbox fs-1 d-block mb-3"></i>
                                        暂无报修记录
                                    </td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
            
            <div class="text-center mt-4">
                 <a href="/logout" class="text-decoration-none text-muted small">退出登录</a>
            </div>

        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>