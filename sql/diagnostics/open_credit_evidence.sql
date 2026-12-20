-- One row per unresolved reference. Two POX records share an identity question.
SELECT b.book_id, b.title, b.authors AS displayed_credit, b.publisher,
 r.original_credit AS unresolved_part, r.candidate AS unverified_candidate,
 r.reason, r.url, prev.url AS previous_source
FROM credit_review_08 r JOIN book b USING(book_id)
JOIN book_record br USING(book_id) JOIN credit_review_11 prev USING(book_id)
WHERE br.unresolved_authors=r.original_credit
ORDER BY b.book_id;
