package in.org.rebit.pioneer.ai.dto;

import java.time.LocalDate;

public record ComplaintInfo(
        String complaintCategory,
        String complaintSubject,
        String complaintDescription,
        String summary,
        String referenceNumber,
        LocalDate incidentDate
) {}
