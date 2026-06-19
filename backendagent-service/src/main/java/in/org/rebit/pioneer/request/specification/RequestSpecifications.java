package in.org.rebit.pioneer.request.specification;

import in.org.rebit.pioneer.request.entity.RequestEntity;
import jakarta.persistence.criteria.Predicate;
import org.springframework.data.jpa.domain.Specification;

import java.util.ArrayList;
import java.util.List;

/**
 * Dynamic filter/search criteria for the request list API.
 */
public final class RequestSpecifications {

    private RequestSpecifications() {
    }

    public static Specification<RequestEntity> withFilters(String sourceType, String requestStatus, String decision, String search) {
        return (root, query, cb) -> {
            List<Predicate> predicates = new ArrayList<>();

            if (sourceType != null && !sourceType.isBlank()) {
                predicates.add(cb.equal(root.get("sourceType"), sourceType));
            }
            if (requestStatus != null && !requestStatus.isBlank()) {
                predicates.add(cb.equal(root.get("requestStatus"), requestStatus));
            }
            if (decision != null && !decision.isBlank()) {
                predicates.add(cb.equal(root.get("requestDecision"), decision));
            }
            if (search != null && !search.isBlank()) {
                String likePattern = "%" + search.toLowerCase() + "%";
                predicates.add(cb.or(
                        cb.like(cb.lower(root.get("senderEmail")), likePattern),
                        cb.like(cb.lower(root.get("customerName")), likePattern),
                        cb.like(cb.lower(root.get("customerEmail")), likePattern),
                        cb.like(cb.lower(root.get("customerMobile")), likePattern),
                        cb.like(cb.lower(root.get("entityName")), likePattern),
                        cb.like(cb.lower(root.get("referenceNumber")), likePattern)
                ));
            }

            return cb.and(predicates.toArray(new Predicate[0]));
        };
    }
}