USE library;

-- F2.1  Books priced above the library average
SELECT title, price, ROUND((SELECT AVG(price) FROM book_details), 2) AS average_price
FROM book_details
WHERE price > (SELECT AVG(price) FROM book_details)
ORDER BY price DESC, title;

-- F2.2 (a) Books that were never borrowed
SELECT b.book_id, b.title
FROM book b
WHERE NOT EXISTS (SELECT * FROM loan l WHERE l.book_id = b.book_id)
ORDER BY b.book_id;

-- F2.2 (b) Members who never borrowed a book
SELECT m.member_id, m.name
FROM member m
WHERE NOT EXISTS (SELECT * FROM loan l WHERE l.member_id = m.member_id)
ORDER BY m.member_id;

-- F2.3 (a) Most expensive book in each category
SELECT b.category, b.title, b.price
FROM book_details b
WHERE b.price = (SELECT MAX(x.price) FROM book_details x
                 WHERE x.category_id = b.category_id)
ORDER BY b.category, b.title;

-- F2.3 (b) Books above their own category average
SELECT b.category, b.title, b.price,
       ROUND((SELECT AVG(x.price) FROM book_details x
              WHERE x.category_id = b.category_id), 2) AS average_price
FROM book_details b
WHERE b.price > (SELECT AVG(x.price) FROM book_details x
                 WHERE x.category_id = b.category_id)
ORDER BY b.category, b.price DESC, b.title;

-- F2.4 (a) Average loans per member (including members with zero loans)
SELECT ROUND(AVG(t.loans), 2) AS average_loans
FROM (SELECT m.member_id, COUNT(l.loan_id) AS loans
      FROM member m LEFT JOIN loan l ON l.member_id = m.member_id
      GROUP BY m.member_id) t;

-- F2.4 (a) Members with more loans than average
SELECT m.member_id, m.name, COUNT(l.loan_id) AS loans
FROM member m LEFT JOIN loan l ON l.member_id = m.member_id
GROUP BY m.member_id, m.name
HAVING COUNT(l.loan_id) > (
    SELECT AVG(t.loans)
    FROM (SELECT x.member_id, COUNT(y.loan_id) AS loans
          FROM member x LEFT JOIN loan y ON y.member_id = x.member_id
          GROUP BY x.member_id) t
)
ORDER BY loans DESC, m.name;

-- F2.4 (b) Authors with at least one borrowed book
SELECT a.author_id, a.name AS author
FROM author a
WHERE EXISTS (SELECT * FROM book b JOIN loan l ON l.book_id = b.book_id
              WHERE b.author_id = a.author_id)
ORDER BY a.name;

-- F2.5 (a) Review count, average rating and label for every book
SELECT b.book_id, b.title, COUNT(r.review_id) AS review_count,
       COALESCE(ROUND(AVG(r.rating), 2), 0) AS average_rating,
       CASE
           WHEN COUNT(r.review_id) = 0 THEN 'No review'
           WHEN AVG(r.rating) >= 4.5 THEN 'Excellent'
           WHEN AVG(r.rating) >= 3.5 THEN 'Good'
           ELSE 'Fair'
       END AS rating_label
FROM book b LEFT JOIN review r ON r.book_id = b.book_id
GROUP BY b.book_id, b.title
ORDER BY b.book_id;

-- F2.5 (b) Books rated above the average of all ratings
SELECT b.book_id, b.title, ROUND(AVG(r.rating), 2) AS average_rating
FROM book b JOIN review r ON r.book_id = b.book_id
GROUP BY b.book_id, b.title
HAVING AVG(r.rating) > (SELECT AVG(rating) FROM review)
ORDER BY average_rating DESC, b.title;

-- F2.6 (a) All author and publisher countries
SELECT country FROM author
UNION
SELECT country FROM publisher
ORDER BY country;

-- F2.6 (b) Countries with both an author and a publisher
SELECT country FROM author
INTERSECT
SELECT country FROM publisher
ORDER BY country;

-- F2.6 (c) Countries with an author but no publisher
SELECT country FROM author
EXCEPT
SELECT country FROM publisher
ORDER BY country;

-- F2.6 (d) Authors and members sorted by name
SELECT name, 'Author' AS type FROM author
UNION ALL
SELECT name, 'Member' AS type FROM member
ORDER BY name, type;
