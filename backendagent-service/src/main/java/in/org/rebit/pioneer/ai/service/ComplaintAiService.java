package in.org.rebit.pioneer.ai.service;

import com.fasterxml.jackson.databind.ObjectMapper;
import in.org.rebit.pioneer.ai.dto.*;
import in.org.rebit.pioneer.ai.prompt.ComplaintPromptBuilder;
import in.org.rebit.pioneer.common.util.TextUtil;
import in.org.rebit.pioneer.request.entity.RequestEntity;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.ai.chat.client.ChatClient;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.util.List;

@Slf4j
@Service
@RequiredArgsConstructor
public class ComplaintAiService {

    private final ChatClient chatClient;
    private final ObjectMapper objectMapper;
    private final ComplaintPromptBuilder promptBuilder;
    private final TextUtil textUtil;

    public ComplaintIntakeResponse analyze(RequestEntity request) {
        log.info("Starting AI analysis. requestId={}", request.getRequestId());
        try {
            String prompt = promptBuilder.buildPrompt(request);
            String rawResponse = chatClient.prompt()
                    .user(prompt)
                    .call()
                    .content();

            log.info("AI raw response received. requestId={}", request.getRequestId());
            log.debug("AI raw response for requestId={}: {}", request.getRequestId(), rawResponse);

            String cleanJson = textUtil.cleanJson(rawResponse);
            ComplaintIntakeResponse response = objectMapper.readValue(cleanJson, ComplaintIntakeResponse.class);
            request.setRawLlmResponse(cleanJson);
            log.info("AI response parsed successfully. requestId={}", request.getRequestId());
            return response;
        } catch (Exception ex) {
            log.error("AI analysis failed. requestId={}", request.getRequestId(), ex);
            return fallbackResponse("Unable to analyze email using Spring AI: " + ex.getMessage());
        }
    }

    private ComplaintIntakeResponse fallbackResponse(String reason) {
        log.info("Building fallback AI response. reason={}", reason);
        return new ComplaintIntakeResponse(
                new CustomerInfo(null, null, null),
                new EntityInfo(null, "BANK"),
                new ComplaintInfo(null, null, null, null, null, null),
                new ClassificationInfo(
                        "INSUFFICIENT_INFORMATION",
                        BigDecimal.valueOf(0.50),
                        List.of("manualReviewRequired"),
                        reason
                )
        );
    }
}
