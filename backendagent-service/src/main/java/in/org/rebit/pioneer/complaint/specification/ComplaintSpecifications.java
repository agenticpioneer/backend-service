package in.org.rebit.pioneer.complaint.specification;

import in.org.rebit.pioneer.complaint.entity.ComplaintEntity;
import jakarta.persistence.criteria.Predicate;
import org.springframework.data.jpa.domain.Specification;

import java.util.ArrayList;
import java.util.List;

/**
 * Dynamic filter/search criteria for the complaint list API.
 */
public final class ComplaintSpecifications {

    private ComplaintSpecifications() {
    }

    public static Specification<ComplaintEntity> withFilters(String status, String category, String search) {
        return (root, query, cb) -> {
            List<Predicate> predicates = new ArrayList<>();

            if (status != null && !status.isBlank()) {
                predicates.add(cb.equal(root.get("complaintStatus"), status));
            }
            if (category != null && !category.isBlank()) {
                predicates.add(cb.equal(root.get("complaintCategory"), category));
            }
            if (search != null && !search.isBlank()) {
                String likePattern = "%" + search.toLowerCase() + "%";
                predicates.add(cb.or(
                        cb.like(cb.lower(root.get("complaintNumber")), likePattern),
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