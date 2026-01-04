<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <title>设备台账 - 智慧能源</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">
</head>
<body class="bg-light p-4">
    <div class="container">
        
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="text-primary"><i class="bi bi-journal-album"></i> 设备台账管理 (能耗计量)</h2>
            <a href="/maint/home" class="btn btn-outline-secondary">返回工作台</a>
        </div>

        <div class="card shadow-sm mb-4">
            <div class="card-body">
                <form action="/maint/devices" method="get" class="row g-3 align-items-center">
                    <div class="col-auto">
                        <label class="col-form-label fw-bold">按厂区筛选：</label>
                    </div>
                    <div class="col-auto">
                        <select name="zoneId" class="form-select">
                            <option value="">-- 查看全部 --</option>
                            <c:forEach items="${zoneList}" var="zone">
                                <option value="${zone.zoneId}" <c:if test="${currentZoneId == zone.zoneId}">selected</c:if>>
                                    ${zone.zoneName}
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="col-auto">
                        <button type="submit" class="btn btn-primary"><i class="bi bi-search"></i> 查询</button>
                    </div>
                    <div class="col-auto ms-auto">
                        <button type="button" class="btn btn-success"><i class="bi bi-plus-lg"></i> 新增设备</button>
                    </div>
                </form>
            </div>
        </div>

        <div class="card shadow">
            <div class="card-body">
                <table class="table table-hover align-middle">
                    <thead class="table-light">
                        <tr>
                            <th>设备编号</th>
                            <th>设备名称</th>
                            <th>规格型号</th>
                            <th>所属厂区</th>
                            <th>能源类型</th>
                            <th>状态</th>
                            <th>操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${deviceList}" var="d">
                            <tr>
                                <td>${d.equipId}</td>
                                <td class="fw-bold">${d.equipName}</td>
                                <td>${d.model}</td>
                                <td><span class="badge bg-light text-dark border">${d.zoneName}</span></td>
                                <td>
                                    <c:if test="${d.energyType == '电'}"><i class="bi bi-lightning-charge-fill text-warning"></i> 电</c:if>
                                    <c:if test="${d.energyType == '水'}"><i class="bi bi-droplet-fill text-primary"></i> 水</c:if>
                                    <c:if test="${d.energyType != '电' && d.energyType != '水'}">${d.energyType}</c:if>
                                </td>
                                <td><span class="badge bg-success">${d.status}</span></td>
                                <td>
                                    <button class="btn btn-sm btn-link">详情</button>
                                    <button class="btn btn-sm btn-link text-danger">报修</button>
                                </td>
                            </tr>
                        </c:forEach>
                        
                        <c:if test="${empty deviceList}">
                            <tr>
                                <td colspan="7" class="text-center py-4 text-muted">
                                    <i class="bi bi-inbox fs-1"></i><br>
                                    暂无符合条件的设备数据
                                </td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>