package in.org.rebit.pioneer.policy.service;

import in.org.rebit.pioneer.common.util.TextUtil;
import in.org.rebit.pioneer.policy.entity.PolicyMasterEntity;
import in.org.rebit.pioneer.policy.repository.PolicyMasterRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.util.Collections;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import java.util.regex.Pattern;

/**
 * Retrieves the policy_master rows most relevant to a complaint using Postgres full-text
 * search (ts_rank against the existing GIN index) instead of vector-embedding similarity.
 * This is a deliberate stand-in for embeddings/pgvector based RAG until that is built.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class PolicyRetrievalService {

    private static final int TOP_N = 5;
    private static final int MAX_KEYWORDS = 15;
    private static final Pattern WORD_PATTERN = Pattern.compile("[a-zA-Z0-9]+");

    // Common English stopwords plus complaint-email filler words that add no retrieval
    // signal. Filtering these out before building the OR-tsquery keeps every remaining
    // term meaningful, so to_tsquery never has to OR an empty/near-empty lexeme.
    private static final Set<String> STOPWORDS = Set.of(
            "the", "and", "for", "are", "but", "not", "you", "your", "his", "her", "its",
            "our", "their", "this", "that", "these", "those", "with", "from", "into", "onto",
            "over", "under", "than", "then", "else", "when", "where", "why", "how", "all",
            "any", "both", "each", "few", "more", "most", "other", "some", "such", "only",
            "own", "same", "very", "can", "will", "just", "should", "now", "was", "were",
            "been", "being", "have", "has", "had", "does", "did", "said", "says", "say",
            "about", "after", "before", "again", "here", "there", "what", "who", "whom",
            "which", "while", "also", "please", "kindly", "regarding", "complaint", "issue",
            "email", "customer", "account", "bank", "dear", "sir", "madam", "team", "thanks",
            "thank", "regards"
    );

    private final PolicyMasterRepository policyMasterRepository;
    private final TextUtil textUtil;

    public List<PolicyMasterEntity> findRelevantPolicies(String complaintCategory, String searchText) {
        String orQuery = buildOrTsQuery(searchText);
        if (orQuery == null) {
            log.warn("Skipping policy retrieval because no usable keywords were extracted");
            return Collections.emptyList();
        }

        if (textUtil.hasText(complaintCategory)) {
            List<PolicyMasterEntity> categoryMatches =
                    policyMasterRepository.findTopMatchesByCategory(complaintCategory, orQuery, TOP_N);
            if (!categoryMatches.isEmpty()) {
                log.info("Policy matches found in category={}, count={}", complaintCategory, categoryMatches.size());
                return categoryMatches;
            }
            log.info("No policy matches in category={}, falling back to all categories", complaintCategory);
        }

        return policyMasterRepository.findTopMatchesAnyCategory(orQuery, TOP_N);
    }

    /**
     * Extracts significant keywords from free-text (investigation summary / complaint
     * description) and joins them into a Postgres tsquery OR expression, e.g. "upi | debited |
     * beneficiary". OR semantics matter here: websearch_to_tsquery/plainto_tsquery AND every
     * word by default, which almost never matches because a full sentence rarely overlaps
     * 100% with a short, focused policy excerpt. Ranking by overlap (OR + ts_rank) instead
     * surfaces the policy that shares the most concepts with the complaint.
     */
    private String buildOrTsQuery(String text) {
        if (!textUtil.hasText(text)) {
            return null;
        }

        Set<String> keywords = new LinkedHashSet<>();
        var matcher = WORD_PATTERN.matcher(text.toLowerCase());
        while (matcher.find() && keywords.size() < MAX_KEYWORDS) {
            String word = matcher.group();
            if (word.length() >= 3 && !STOPWORDS.contains(word)) {
                keywords.add(word);
            }
        }

        if (keywords.isEmpty()) {
            return null;
        }

        return String.join(" | ", keywords);
    }
}
