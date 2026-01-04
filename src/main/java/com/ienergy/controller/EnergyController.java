package com.ienergy.controller;

import com.ienergy.entity.*;
import com.ienergy.repository.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

// ▼▼▼ Apache POI 的包 (确保你 pom 引入了 poi-ooxml) ▼▼▼
import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import javax.servlet.ServletOutputStream;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.net.URLEncoder;
import java.security.Principal;
import java.util.*;
import java.util.stream.Collectors;

@Controller
@RequestMapping("/energy")
public class EnergyController {

    @Autowired private MeterDataRepository meterDataRepo;
    @Autowired private FactoryZoneRepository factoryZoneRepo;
    @Autowired private WorkOrderRepository workOrderRepo;
    @Autowired private PeakValleyRepository peakValleyRepo;
    @Autowired private MaintStaffRepository staffRepo; 

    @GetMapping("/dashboard")
    public String dashboard(@RequestParam(defaultValue = "report") String tab, 
                            @RequestParam(defaultValue = "电") String type, 
                            Model model, Principal principal) {
        
        // 1. 基础数据准备
        String currentUserName = (principal != null) ? principal.getName() : "管理员";
        model.addAttribute("currentUser", currentUserName);
        model.addAttribute("activeTab", tab); 
        model.addAttribute("selectedType", type);

        List<FactoryZone> allZones = factoryZoneRepo.findAll();
        Map<String, String> zoneNameMap = allZones.stream()
                .collect(Collectors.toMap(FactoryZone::getZoneId, FactoryZone::getZoneName, (v1,v2)->v1));
        
        List<PeakValley> stats = peakValleyRepo.findAll();
        Map<String, Double> zoneReport = new TreeMap<>();
        allZones.forEach(z -> zoneReport.put(z.getZoneName(), 0.0));

        BigDecimal totalPeak = BigDecimal.ZERO; 
        BigDecimal totalValley = BigDecimal.ZERO; 
        BigDecimal totalElecAll = BigDecimal.ZERO;

        for (PeakValley stat : stats) {
            String zName = zoneNameMap.getOrDefault(stat.getZoneId(), "未知区域");
            BigDecimal s = (stat.getValSharp() != null) ? stat.getValSharp() : BigDecimal.ZERO;
            BigDecimal p = (stat.getValPeak() != null) ? stat.getValPeak() : BigDecimal.ZERO;
            BigDecimal f = (stat.getValFlat() != null) ? stat.getValFlat() : BigDecimal.ZERO;
            BigDecimal v = (stat.getValValley() != null) ? stat.getValValley() : BigDecimal.ZERO;
            BigDecimal rowSum = s.add(p).add(f).add(v);
            
            if (type.equals(stat.getEnergyType())) {
                zoneReport.put(zName, zoneReport.getOrDefault(zName, 0.0) + rowSum.doubleValue());
            }
            if ("电".equals(stat.getEnergyType())) {
                totalPeak = totalPeak.add(s).add(p);
                totalValley = totalValley.add(v);
                totalElecAll = totalElecAll.add(rowSum);
            }
        }
        
        model.addAttribute("zoneReport", zoneReport);
        int pPer = 0, vPer = 0;
        if (totalElecAll.compareTo(BigDecimal.ZERO) > 0) {
            pPer = totalPeak.multiply(new BigDecimal(100)).divide(totalElecAll, 0, RoundingMode.HALF_UP).intValue();
            vPer = totalValley.multiply(new BigDecimal(100)).divide(totalElecAll, 0, RoundingMode.HALF_UP).intValue();
        }
        model.addAttribute("peakPercent", pPer);
        model.addAttribute("valleyPercent", vPer);
        model.addAttribute("allStaff", staffRepo.findAll());
        model.addAttribute("reportData", meterDataRepo.findAll());
        model.addAttribute("planList", workOrderRepo.findAll().stream()
                .filter(o -> o.getResult() != null && (o.getResult().contains("【现场排查】") || o.getResult().contains("【节能优化】")))
                .sorted(Comparator.comparing(WorkOrder::getDispatchTime).reversed())
                .collect(Collectors.toList()));

        return "dashboard_energy";
    }

    @PostMapping("/inspection/add")
    public String addInspection(@RequestParam String title, @RequestParam String staffId) {
        WorkOrder insp = new WorkOrder();
        insp.setOrderId("INSP-" + UUID.randomUUID().toString().substring(0, 8));
        insp.setStaffId(staffId);
        insp.setDispatchTime(new Date());
        insp.setCheckStatus("排查中");
        insp.setResult("【现场排查】" + title);
        workOrderRepo.save(insp);
        return "redirect:/energy/dashboard?tab=audit";
    }

    @PostMapping("/plan/add")
    public String addPlan(@RequestParam String title, @RequestParam String measure, @RequestParam String staffId) {
        WorkOrder plan = new WorkOrder();
        plan.setOrderId("PLAN-" + UUID.randomUUID().toString().substring(0, 8));
        plan.setStaffId(staffId);
        plan.setDispatchTime(new Date());
        plan.setCheckStatus("方案实施中");
        plan.setResult("【节能优化】" + title + " | 措施：" + measure);
        workOrderRepo.save(plan);
        return "redirect:/energy/dashboard?tab=plan";
    }

    @GetMapping("/audit/{id}/{action}")
    public String auditData(@PathVariable String id, @PathVariable String action) {
        MeterData data = meterDataRepo.findById(id).orElse(null);
        if (data != null) {
            data.setVerifyStatus("已核实");
            if ("approve".equals(action)) data.setQuality("优");
            else if ("reject".equals(action)) data.setQuality("差");
            meterDataRepo.save(data);
        }
        return "redirect:/energy/dashboard?tab=audit";
    }

    /**
     * ==========================================
     * 【最终版】原生 Excel 导出 (.xlsx)
     * 使用 Apache POI 生成带样式的 Excel 文件
     * ==========================================
     */
    @GetMapping("/export")
    public void exportData(@RequestParam(defaultValue = "电") String type, 
                           HttpServletResponse response) throws IOException {
        
        // 1. 创建工作簿 (XSSFWorkbook 对应 .xlsx 格式)
        try (Workbook workbook = new XSSFWorkbook()) {
            Sheet sheet = workbook.createSheet(type + "能耗报表");

            // 2. 设置表头样式 (加粗、居中、灰色背景)
            CellStyle headerStyle = workbook.createCellStyle();
            Font headerFont = workbook.createFont();
            headerFont.setBold(true);
            headerStyle.setFont(headerFont);
            headerStyle.setAlignment(HorizontalAlignment.CENTER);
            headerStyle.setFillForegroundColor(IndexedColors.GREY_25_PERCENT.getIndex());
            headerStyle.setFillPattern(FillPatternType.SOLID_FOREGROUND);
            headerStyle.setBorderBottom(BorderStyle.THIN);

            // 3. 创建表头行
            Row headerRow = sheet.createRow(0);
            String[] headers = {"区域ID", "区域名称", "能源类型", "尖 (Sharp)", "峰 (Peak)", "平 (Flat)", "谷 (Valley)", "总计"};
            for (int i = 0; i < headers.length; i++) {
                Cell cell = headerRow.createCell(i);
                cell.setCellValue(headers[i]);
                cell.setCellStyle(headerStyle);
            }

            // 4. 填充数据
            List<FactoryZone> allZones = factoryZoneRepo.findAll();
            Map<String, String> zoneNameMap = allZones.stream()
                    .collect(Collectors.toMap(FactoryZone::getZoneId, FactoryZone::getZoneName, (v1, v2) -> v1));
            List<PeakValley> stats = peakValleyRepo.findAll();

            int rowNum = 1;
            for (PeakValley stat : stats) {
                if (type.equals(stat.getEnergyType())) {
                    Row row = sheet.createRow(rowNum++);
                    String zName = zoneNameMap.getOrDefault(stat.getZoneId(), "未知区域");

                    BigDecimal s = (stat.getValSharp() != null) ? stat.getValSharp() : BigDecimal.ZERO;
                    BigDecimal p = (stat.getValPeak() != null) ? stat.getValPeak() : BigDecimal.ZERO;
                    BigDecimal f = (stat.getValFlat() != null) ? stat.getValFlat() : BigDecimal.ZERO;
                    BigDecimal v = (stat.getValValley() != null) ? stat.getValValley() : BigDecimal.ZERO;
                    BigDecimal total = s.add(p).add(f).add(v);

                    row.createCell(0).setCellValue(stat.getZoneId());
                    row.createCell(1).setCellValue(zName);
                    row.createCell(2).setCellValue(stat.getEnergyType());
                    row.createCell(3).setCellValue(s.doubleValue());
                    row.createCell(4).setCellValue(p.doubleValue());
                    row.createCell(5).setCellValue(f.doubleValue());
                    row.createCell(6).setCellValue(v.doubleValue());
                    row.createCell(7).setCellValue(total.doubleValue());
                }
            }

            // 5. 自动调整列宽 (让表格更好看)
            for (int i = 0; i < headers.length; i++) {
                sheet.autoSizeColumn(i);
            }

            // 6. 设置响应头，输出文件
            response.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");
            String fileName = URLEncoder.encode(type + "能耗统计表.xlsx", "UTF-8"); // 注意后缀是 .xlsx
            response.setHeader("Content-Disposition", "attachment; filename=\"" + fileName + "\"");

            ServletOutputStream out = response.getOutputStream();
            workbook.write(out);
            out.flush();
        }
    }
}