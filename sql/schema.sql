create table orders (
	order_id VARCHAR(50),
	customer_id VARCHAR(50),
	order_status VARCHAR(30),
	order_purchase_timestamp TIMESTAMP,
	order_approved_at TIMESTAMP,
	order_delivered_carrier_date TIMESTAMP,
	order_delivered_customer_date TIMESTAMP,
	order_estimated_delivery_date TIMESTAMP
);

create table order_items (
	order_id VARCHAR(50),
	order_item_id INT,
	product_id VARCHAR(50),
	seller_id VARCHAR(50),
	shipping_limit_date TIMESTAMP,
	price DECIMAL(10,2),
	freight_value DECIMAL(10,2)
); 

create table order_payments(
	order_id VARCHAR(50),
	payment_sequential INT,
	payment_type VARCHAR(30),
	payment_installments INT,
	payment_value DECIMAL(10,2)
);

create table order_reviews(
	review_id VARCHAR(50),
	order_id VARCHAR(50),
	review_score INT,
	review_comment_title VARCHAR(100),
	review_comment_message TEXT,
	review_creation_date TIMESTAMP,
	review_answer_timestamp TIMESTAMP
);

drop table products;

create table products(
	product_id VARCHAR(100),
	product_category_name VARCHAR(200),
	product_name_lenght INT,
	product_description_lenght INT,
	product_photos_qty INT,
	product_weight_g INT,
	product_length_cm INT,
	product_height_cm INT,
	product_width_cm INT
);

create table customers(
	customer_id VARCHAR(50),
	customer_unique_id VARCHAR(50),
	customer_zip_code_prefix VARCHAR(10),
	customer_city VARCHAR(100),
	customer_state VARCHAR(10)
);

create table sellers(
	seller_id VARCHAR(100),
	seller_zip_code_prefix VARCHAR(50),
	seller_city VARCHAR(100),
	seller_state VARCHAR(50)
);

create table geolocation(
	geolocation_zip_code_prefix VARCHAR(10),
	geolocation_lat DECIMAL(18,15),
	geolocation_lng DECIMAL(18,15),
	geolocation_city VARCHAR(100),
	geolocation_state VARCHAR(10)
);

create table product_category_translation(
	product_category_name VARCHAR(100),
	product_category_name_english VARCHAR(100)
);

create table order_reviews(
	review_id VARCHAR(100),
	order_id VARCHAR(100),
	review_score INT,
	review_comment_title VARCHAR(100),
	review_comment_message TEXT,
	review_creation_date TIMESTAMP,
	review_answer_timestamp TIMESTAMP
);
