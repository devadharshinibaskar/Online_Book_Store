  CREATE database OnlineBookStore;
  USE OnlineBookStore;
  DROP TABLE IF EXists Book;
  CREATE TABLE Book( BOOK_ID SERIAL PRIMARY KEY,TITLE VARCHAR(100),AUTHOR VARCHAR(100),GENRE VARCHAR(100), PUBLISHED_YEAR INT,PRICE NUMERIC(10,2),STOCK INT);
  DROP TABLE IF EXISTS Customer;
  CREATE TABLE Customer(Customer_Id SERIAL PRIMARY KEY ,Name Varchar(100), Email Varchar(100), Phone Varchar(15), city Varchar(50), Country Varchar(150));
  DROP TABLE IF EXISTS Orders;
  CREATE TABLE Orders (Order_id SERIAL PRIMARY KEY, Customer_Id INT REFERENCEs Customer(Customer_Id), BOOK_ID INT REFERENCES Book(BOOK_ID), Order_date DATE,quantity INT,Total_amount NUMERIC(10,2));
  
  
  -- Using LOAD DATA INFILE
  LOAD DATA INFILE "C:\Users\user\Desktop\sql\Books.csv" INTO TABLE Book FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n';
  SELECT * FROM book;
  SELECT * FROM customer;
  SELECT * FROM ORDERS;
  
-- 1) Retrieve all books in the "Fiction" genre
  SELECT * FROM BOOK WHERE GENRE='FICTION';
  SELECT BOOK_ID ,GENRE FROM BOOK WHERE GENRE='FICTION';
  
  
  -- 2) Find books published after the year 1950
  SELECT * FROM BOOK WHERE PUBLISHED_YEAR >1950;
  
  
-- 3) List all customers from the Canada
  SELECT * FROM CUSTOMER WHERE COUNTRY='Canada';
  
  
--  4) Show orders placed in May 2023
  SELECT * FROM ORDERS WHERE Order_date BETWEEN '2023-05-01' AND '2023-05-30';
  
  
 -- 5) Retrieve the total stock of books available
  SELECT SUM(STOCK) AS TOTAL_STOCKS FROM BOOK;
  
  
-- 6) Find the details of the most expensive book
  SELECT * FROM BOOK ORDER BY Price DESC LIMIT 1;
  
  
-- 7) Show all customers who ordered more than 1 quantity of a book
  SELECT * FROM ORDERS WHERE QUANTITY >1;
  
  
-- 8)Retrieve all orders where the total amount exceeds $20
  SELECT * FROM Orders WHERE total_amount>20;
  
  
-- 9) List all genres available in the Books table
  SELECT DISTINCT GENRE FROM BOOK;
  
  
-- 10) Find the book with the lowest stock
  SELECT * FROM BOOK ORDER BY STOCK LIMIT 1;
  
  
-- 11) Calculate the total revenue generated from all orders
  SELECT SUM(TOTAL_AMOUNT) AS TOTAL_REVENUE FROM ORDERS;
  
  
-- 12) List the cities where customers who spent over $30 are located
  Select distinct c.city ,total_amount from orders o join customer c on  o.customer_id=c.customer_id where o.total_amount >30;
  
  
  -- 13) Find the customer who spent the most on orders
  SELECT c.Name,c.Customer_Id ,sum(total_amount) as total_spent 
  From orders o 
  Join customer c on o.order_id = c.customer_id 
  Group by c.customer_id ,c.Name  
  Order by total_spent Desc limit 1;
  
  
-- 14) Retrieve the total revenue (amount) generated for each genre
  SELECT b.genre ,sum(Total_amount)
  From orders O
  Join book b on o.BOOK_ID = b.book_id
  Group by b.genre;


-- 15)Find the average price of books in the "Fantasy" genre
SELECT AVG(PRICE) AS AVERAGE_PRICE FROM BOOK WHERE GENRE ='FANTASY';


-- 16) List the top 2 customers who placed the highest number of orders
SELECT O.CUSTOMER_ID , C.NAME, COUNT(ORDER_ID) AS ORDER_COUNT
FROM ORDERS O
JOIN CUSTOMER ON O.CUSTOMER_ID= C.CUSTOMER_ID
ORDER BY ORDER_COUNT DESC LIMIT 2;


-- 17) List the top 2 customers who placed the highest number of orders
SELECT C.CUSTOMER_ID , C.NAME, COUNT(ORDER_ID) AS ORDER_COUNT
FROM ORDERS O
JOIN CUSTOMER C ON O.CUSTOMER_ID= C.CUSTOMER_ID
Group by O.CUSTOMER_ID ,C.NAME 
HAVING COUNT(ORDER_ID)>2;


-- 18) Find the most frequently ordered book
SELECT O.BOOK_ID ,B.TITLE, COUNT(O.ORDER_ID) AS ORDER_COUNT
FROM ORDERS O
JOIN BOOK B ON O.BOOK_ID=B.BOOK_ID
GROUP BY O.BOOK_ID, B.TITLE
ORDER BY ORDER_COUNT DESC LIMIT 1;


-- 19) List the top 3 most expensive books in the “Fantasy” genre
SELECT* FROM BOOK WHERE GENRE ='FANTASY' ORDER BY PRICE DESC LIMIT 3;


-- 20)  Retrieve the total quantity of books sold by each author
SELECT B.AUTHOR ,SUM(O.QUANTITY) AS TOTAL_QUANTITY 
FROM ORDERS O
JOIN BOOK B ON O.BOOK_ID =B.BOOK_ID
GROUP BY AUTHOR;


-- 21) Calculate remaining stock for each book after fulfilling all orders
SELECT B.BOOK_ID ,B.TITLE ,B.STOCK ,COALESCE(SUM(O.QUANTITY),0) AS ORDER_QUANTITY, 
 B.STOCK- coalesce(SUM(O.QUANTITY),0) AS REMAINING_QUANTITY
FROM BOOK B 
LEFT JOIN ORDERS O ON B.BOOK_ID =O.BOOK_ID
GROUP BY B.BOOK_ID ORDER BY B.BOOK_ID;






