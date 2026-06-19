package in.org.rebit.pioneer.ai.service;

import in.org.rebit.pioneer.ai.entity.AgentDecisionLogEntity;
import in.org.rebit.pioneer.ai.repository.AgentDecisionLogRepository;
import in.org.rebit.pioneer.request.entity.RequestEntity;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.UUID;

@Slf4j
@Service
@RequiredArgsConstructor
public class AgentDecisionLogService {

    private final AgentDecisionLogRepository repository;

    @Value("${spring.ai.openai.chat.options.model:unknown}")
    private String modelName;

    @Transactional
    public void saveDecisionLog(RequestEntity request) {
        log.info("Saving agent decision log. requestId={}", request.getRequestId());
        AgentDecisionLogEntity entity = AgentDecisionLogEntity.builder()
                .decisionId(UUID.randomUUID())
                .requestId(request.getRequestId())
                .modelName(modelName)
                .promptVersion("v1")
                .decision(request.getRequestDecision())
                .confidenceScore(request.getConfidenceScore())
                .rawResponse(request.getRawLlmResponse())
                .createdAt(LocalDateTime.now())
                .build();
        repository.save(entity);
        log.info("Agent decision log saved. requestId={}", request.getRequestId());
    }
}
