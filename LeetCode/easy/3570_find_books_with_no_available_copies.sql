-- problem link: https://leetcode.com/problems/find-books-with-no-available-copies/description/?envType=problem-list-v2&envId=database

WITH cte(book_id, current_borrowers) AS(
    SELECT book_id, count(*)
    FROM borrowing_records
    WHERE return_date IS NULL
    GROUP BY book_id
)
SELECT
    l.book_id,
    l.title,
    l.author,
    l.genre,
    l.publication_year,
    cte.current_borrowers
FROM
    library_books AS l
    JOIN cte
    ON l.book_id = cte.book_id AND l.total_copies = cte.current_borrowers
ORDER BY current_borrowers DESC, title;