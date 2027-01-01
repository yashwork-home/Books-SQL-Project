select * from employees

alter table employees
drop column email

select * from employees
where age>=30 and salary>=70000;

select * from employees
where dept_name in ('IT', 'HR');

select * from costumer


create table products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price NUMERIC(10, 2),
    quantity INT,
    added_date DATE,
    discount_rate NUMERIC(5, 2)
);

select * from products

select sum(quantity) as total_quantity
from products;

select sum(quantity) as ele_quanity
from products
where category ='Electronics'


select count(*) as total_product
from products;

select count(*) as total_product
from products
where product_name like '%phone%'

select avg(price) as avg_price
from products
where category ='Electronics';

select max(price) as max_price,
min(price) as min_price
from products

select * from products

select upper(category) as category_capital
from products

Concatnate
select concat(first_name,' ',last_name) as full_name
from employees

select product_name, length(product_name) as count_of_character
from products

Date & Time

select current_date as Today_date;

select added_date, current_date, (current_date-added_date) as days_difference
from products;

select product_name,
extract(day from added_date) as day_added,
extract(month from added_date) as month_added,
extract(year from added_date) as year_added	
from products;

age() - Calcuate Age Between Dates

select product_name,
age(current_date, added_date) as age_since_added
from products

select product_name,
to_char(added_date,'dd-mon-yyyy') as formate_date
from products

select product_name, added_date,
date_part('dow', added_date) AS day_of_week
from products;

select product_name, added_date,
added_date + interval '20 days' AS new_day
from products;

select product_name, price,
	case
		when price>=50000 then 'expensive'
		when price>=10000 and price<=49999 then 'moderate'
		when price>=5000 then 'affordable'
		else 'cheap'
	end as price_category
from products;

-- assigement--

select product_name, quantity,
		case
			when quantity>=10 then 'In stock'
			when quantity>=5 and quantity<=7 then 'Limited stock'
			else 'Out of stock'
		end as quantity_available
	from products;

-- Same assigement for alphbets

select product_name, category,
		case
			when category like 'Electronics%' then 'Electronic item'
			when category like 'Furniture' then 'Furniture item'
			else 'Accessory item'
		end as Category_available
	from products;

-- Window funcation --

select product_name, category, price,
		row_number() over(partition by category order by price DESC) as row_num
from products;

select product_name, category, price,
	sum(price) over( partition by category order by price asc) as running_total
from products;

-- joiner --

select * from costumer

select e.first_name, e.last_name, 
	d.employees_id, d.salary
from employees e
inner join
costumer d
on e.employees_id= d.employees_id;


select e.first_name, e.last_name, 
	d.employees_id, d.salary
from employees e
left join
costumer d
on e.employees_id= d.employees_id;

select e.first_name, e.last_name, 
	d.employees_id, d.salary
from employees e
right join
costumer d
on e.employees_id= d.employees_id;

select e.first_name, e.last_name, 
	d.employees_id, d.salary
from employees e
full outer join
costumer d
on e.employees_id= d.employees_id;


select e.first_name, e.last_name, 
	d.employees_id, d.salary
from employees e
cross join
costumer d;

select e1.first_name as employee_name1,
	   e2.first_name as employee_name2,
	   d.dept_name
from employees e1 join employees e2
on e1.employees_id=e2.employees_id and e1.employees_id=e2.employees_id
join
employees d
on
e1.dept_name=e2.dept_name;


-- SQL Project ---


create table Books (
	Book_id serial primary key,
	Title varchar(100),
	Author varchar(100),
	Genre varchar(50),
	Published_Year INT,
	Price numeric(10,2),
	Stock INT);

select * from Books
	
COPY Books
FROM 'C:\Users\Win-10\Downloads\30_Day_SQL_practice_Files\Books.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE,
    DELIMITER ','
);

create table Customer (
	Customer_ID serial primary key,
	Name varchar(100),
	Email varchar(100),
	Phone varchar(15),
	City varchar(50),
	Country varchar(150)
	);

select * from customer

create table Orders (
	Order_ID serial primary key,
	Customer_ID INT,
	Book_ID INT,
	Order_Date date,
	Quantity int,
	Total_Amount numeric(10,2)
	);
select * from Books
select * from orders
select * from Customer

Questions

-- 1) Retrieve all books in the "Fiction" genre:

select * from books
where genre='Fiction';

-- 2) Find books published after the year 1950:

select * from books
where published_year>1950;

-- 3) List all customers from the Canada:

select * from customer
where Country='Canada';

-- 4) Show orders placed in November 2023:

select * from Orders
where order_date between '2024-11-01' and '2024-11-30';

-- 5) Retrieve the total stock of books available:

select sum(stock) as total_stock_of_books 
	from books

-- 6) Find the details of the most expensive book:

select * from books
order by price desc

-- 7) Show all customers who ordered more than 5 quantity 

select * from orders
where quantity >'5'

-- 8) Retrieve all orders where the total amount exceeds $150:

select * from orders
where total_amount >'150'

-- 9) List all genres available in the Books table:

select distinct genre from books

-- 10) Find the book with the lowest stock:

select * from books
order by stock asc

-- 11) Calculate the total revenue generated from all orders:

select sum(total_amount) as Revenue from orders

select * from Books
select * from orders
select * from Customer

-- Advance Questions : 

-- 1) Retrieve the total number of books sold for each genre:

select b.genre, sum(o.quantity) as total_sold_books
from orders o
join books b on o.book_id = b.book_id
group by genre;

-- 2) Find the average price of books in the "Fantasy" genre:

select avg(price)
from books
where genre = 'Fantasy';

-- 3) List customers name who have placed at least 2 orders:

select o.customer_id, c.name, count(o.order_id) as order_count
from orders o
join customer c on o.customer_id = c.customer_id
group by o.customer_id, c.name
having count(order_id) >=2;

-- 4) Find the most frequently ordered book name:

select o.book_id, b.title, count(o.order_id) as order_count
from orders o
join books b on o.book_id = b.book_id
group by o.book_id, b.title
order by order_count desc limit 1;

-- 5) Show the top 3 most expensive books of 'Fantasy' Gen

select * from books
where genre = 'Fantasy'
order by price desc limit 3;

-- 6) Retrieve the total quantity of books sold by each autho

select b.author, sum(o.quantity) as total_sold_books
from orders o
join books b on o.book_id = b.book_id
group by author;

-- 7) List the cities where customers who spent over $330 are located:

select distinct a.city,o.total_amount
from orders o
join customer a on o.customer_id = a.customer_id
where o.total_amount >=330;

-- 8) Find the customer who spent the most on orders:

select distinct c.name, sum(o.total_amount) as total_spend
from orders o
join customer c on o.customer_id = c.customer_id
group by c.customer_id, c.name
order by total_spend desc limit 1;

--9) Calculate the stock remaining after fulfilling all orders:

select b.book_id, b.title, b.stock , coalesce(sum(o.quantity),0) as order_quantity, 
b.stock - coalesce(sum(o.quantity),0) as remaning_quantity
from books b
left join orders o on o.book_id = b.book_id
group by b.book_id;