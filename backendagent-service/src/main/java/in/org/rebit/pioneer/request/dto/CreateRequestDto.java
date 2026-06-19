package in.org.rebit.pioneer.request.dto;

import jakarta.validation.constraints.NotBlank;

public record CreateRequestDto(
        @NotBlank String senderEmail,
        @NotBlank String subject,
        @NotBlank String body
) {}
