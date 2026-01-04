<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>编辑/新增告警规则</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-5" style="max-width: 600px;">
    <div class="card shadow">
        <div class="card-header bg-danger text-white">
            <h4>告警规则详情</h4>
        </div>
        <div class="card-body">
            <form action="/admin/alarm/save" method="post">
                <input type="hidden" name="id" value="${rule.id}">

                <div class="mb-3">
                    <label>规则名称</label>
                    <input type="text" name="ruleName" class="form-control" value="${rule.ruleName}" required placeholder="例如：变压器温度过高">
                </div>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label>监控指标</label>
                        <select name="metric" class="form-select">
                            <option value="Temperature" ${rule.metric == 'Temperature' ? 'selected' : ''}>温度 (Temperature)</option>
                            <option value="Voltage" ${rule.metric == 'Voltage' ? 'selected' : ''}>电压 (Voltage)</option>
                            <option value="Current" ${rule.metric == 'Current' ? 'selected' : ''}>电流 (Current)</option>
                            <option value="Power" ${rule.metric == 'Power' ? 'selected' : ''}>功率 (Power)</option>
                        </select>
                    </div>
                    
                    <div class="col-md-6 mb-3">
                        <label>判断符号</label>
                        <select name="operator" class="form-select">
                            <option value="&gt;" ${rule.operator == '>' ? 'selected' : ''}>大于 (&gt;)</option>
                            
                            <option value="&lt;" ${rule.operator == '<' ? 'selected' : ''}>小于 (&lt;)</option>
                            
                            <option value="=" ${rule.operator == '=' ? 'selected' : ''}>等于 (=)</option>
                        </select>
                    </div>
                    </div>

                <div class="mb-3">
                    <label>阈值 (数值)</label>
                    <input type="number" step="0.01" name="threshold" class="form-control" value="${rule.threshold}" required>
                </div>

                <div class="mb-3">
                    <label>接收人 (ID或姓名)</label>
                    <input type="text" name="receiver" class="form-control" value="${rule.receiver}">
                </div>

                <div class="d-grid gap-2">
                    <button type="submit" class="btn btn-success">💾 保存配置</button>
                    <a href="/admin/alarms" class="btn btn-secondary">返回列表</a>
                </div>
            </form>
        </div>
    </div>
</div>
</body>
</html>