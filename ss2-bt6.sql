create database session2_bt6;
use session2_bt6;

create table book(
	book_id char(5) primary key,
    book_name varchar(200) not null,
    amount int not null check(amount>=0),
    price decimal(10,2) default 5000
);

alter table book
add column date_input date not null;

create table brrow_books(
	brrow_id int auto_increment primary key,
    book_id char(5) not null,
    brrow_date datetime default current_timestamp,
    foreign key(book_id) references book(book_id)
);