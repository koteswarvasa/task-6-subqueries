USE LibraryDB;

---------------------------------------------------------
-- 1. Scalar Subquery: Find the newest published book
---------------------------------------------------------
SELECT title, published_year
FROM Books
WHERE published_year = (SELECT MAX(published_year) FROM Books);

---------------------------------------------------------
-- 2. Subquery with IN: Members who borrowed a book
---------------------------------------------------------
SELECT full_name
FROM Members
WHERE member_id IN (SELECT member_id FROM Loans);

---------------------------------------------------------
-- 3. Subquery using NOT IN: Members who never borrowed books
---------------------------------------------------------
SELECT full_name
FROM Members
WHERE member_id NOT IN (SELECT member_id FROM Loans);

---------------------------------------------------------
-- 4. EXISTS: Find books that have been borrowed
---------------------------------------------------------
SELECT title
FROM Books b
WHERE EXISTS (
    SELECT 1 FROM Loans l WHERE l.book_id = b.book_id
);

---------------------------------------------------------
-- 5. NOT EXISTS: Books that have NEVER been borrowed
---------------------------------------------------------
SELECT title
FROM Books b
WHERE NOT EXISTS (
    SELECT 1 FROM Loans l WHERE l.book_id = b.book_id
);

---------------------------------------------------------
-- 6. Correlated Subquery: Books borrowed more than once
---------------------------------------------------------
SELECT b.title
FROM Books b
WHERE (SELECT COUNT(*) FROM Loans l WHERE l.book_id = b.book_id) > 1;

---------------------------------------------------------
-- 7. Subquery in SELECT: Show # of times each book was borrowed
---------------------------------------------------------
SELECT 
    b.title,
    (SELECT COUNT(*) FROM Loans l WHERE l.book_id = b.book_id) AS times_borrowed
FROM Books b;

---------------------------------------------------------
-- 8. Subquery in FROM (Derived Table)
---------------------------------------------------------
SELECT t.category_id, t.total_books
FROM (
    SELECT category_id, COUNT(*) AS total_books
    FROM Books
    GROUP BY category_id
) AS t;

---------------------------------------------------------
-- 9. Multi-row subquery using ANY
---------------------------------------------------------
SELECT title, published_year
FROM Books
WHERE published_year > ANY (SELECT published_year FROM Books WHERE category_id = 1);

---------------------------------------------------------
-- 10. Multi-row subquery using ALL
---------------------------------------------------------
SELECT title, published_year
FROM Books
WHERE published_year > ALL (SELECT published_year FROM Books WHERE category_id = 2);
