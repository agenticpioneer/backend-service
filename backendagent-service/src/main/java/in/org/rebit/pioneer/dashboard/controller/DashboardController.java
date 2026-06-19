package in.org.rebit.pioneer.dashboard.controller;

import in.org.rebit.pioneer.dashboard.dto.DashboardKpiResponse;
import in.org.rebit.pioneer.dashboard.service.DashboardService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@Slf4j
@RestController
@RequestMapping("/api/dashboard")
@RequiredArgsConstructor
public class DashboardController {

    private final DashboardService dashboardService;

    /**
     * Returns the KPI numbers shown on the dashboard summary cards.
     */
    @GetMapping("/kpis")
    public DashboardKpiResponse getKpis() {
        log.info("Get dashboard KPIs API called");
        return dashboardService.getKpis();
    }
}