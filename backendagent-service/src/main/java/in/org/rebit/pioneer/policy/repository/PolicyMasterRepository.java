package in.org.rebit.pioneer.policy.repository;

import in.org.rebit.pioneer.policy.entity.PolicyMasterEntity;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.UUID;

public interface PolicyMasterRepository extends JpaRepository<PolicyMasterEntity, UUID> {

    /**
     * Ranks active policies for the given category using Postgres full-text search against
     * the GIN index defined in schema.sql. This stands in for vector-embedding retrieval
     * until pgvector/RAG is added.
     *
     * orQuery must already be a valid OR-joined tsquery string (e.g. "upi | debited | refund"),
     * built by PolicyRetrievalService from the complaint's significant keywords. Plain
     * websearch_to_tsquery/plainto_tsquery AND every word together by default, which almost
     * never matches a short policy excerpt against a full descriptive complaint sentence.
     */
    @Query(value = """
            SELECT pm.* FROM policy_master pm
            WHERE pm.active = true
              AND pm.complaint_category = :category
              AND to_tsvector('english',
                    coalesce(pm.policy_title, '') || ' ' ||
                    coalesce(pm.summary, '') || ' ' ||
                    coalesce(pm.policy_text, '') || ' ' ||
                    coalesce(pm.keywords, ''))
                  @@ to_tsquery('english', :orQuery)
            ORDER BY ts_rank(
                    to_tsvector('english',
                        coalesce(pm.policy_title, '') || ' ' ||
                        coalesce(pm.summary, '') || ' ' ||
                        coalesce(pm.policy_text, '') || ' ' ||
                        coalesce(pm.keywords, '')),
                    to_tsquery('english', :orQuery)) DESC,
                pm.priority_weight DESC
            LIMIT :limit
            """, nativeQuery = true)
    List<PolicyMasterEntity> findTopMatchesByCategory(
            @Param("category") String category,
            @Param("orQuery") String orQuery,
            @Param("limit") int limit
    );

    /**
     * Fallback used when no policy matches the complaint's own category (e.g. the AI
     * classified it slightly differently from how the policy is tagged).
     */
    @Query(value = """
            SELECT pm.* FROM policy_master pm
            WHERE pm.active = true
              AND to_tsvector('english',
                    coalesce(pm.policy_title, '') || ' ' ||
                    coalesce(pm.summary, '') || ' ' ||
                    coalesce(pm.policy_text, '') || ' ' ||
                    coalesce(pm.keywords, ''))
                  @@ to_tsquery('english', :orQuery)
            ORDER BY ts_rank(
                    to_tsvector('english',
                        coalesce(pm.policy_title, '') || ' ' ||
                        coalesce(pm.summary, '') || ' ' ||
                        coalesce(pm.policy_text, '') || ' ' ||
                        coalesce(pm.keywords, '')),
                    to_tsquery('english', :orQuery)) DESC,
                pm.priority_weight DESC
            LIMIT :limit
            """, nativeQuery = true)
    List<PolicyMasterEntity> findTopMatchesAnyCategory(
            @Param("orQuery") String orQuery,
            @Param("limit") int limit
    );
}
