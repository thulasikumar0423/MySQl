-- triggers is a database object that automaticlly executes a block of SQL
-- code in response to create to certain events on a table or view  - like Insert, update , or delete

use cts_db;
create table items (
id int primary key, -- clustered index
name varchar(255) not null,
price decimal(10,2) not null);

INSERT INTO items(id, name, price) 
VALUES (1, 'Item', 50.00);


CREATE TABLE item_changes (
    change_id INT PRIMARY KEY AUTO_INCREMENT,
    item_id INT,
    change_type VARCHAR(10),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (item_id) REFERENCES items(id)
);


DELIMITER // -- trigger before update  
CREATE TRIGGER before_price_update
BEFORE UPDATE
ON items
FOR EACH ROW
BEGIN
    IF NEW.price < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Price cannot be negative';
    END IF;
END;
//
 DELIMITER ;
 

delimiter // -- trigger after update 
create trigger update_items_trigger
after update
on items
for each row
begin
    insert into item_changes (item_id, change_type)
    values (new.id, 'update') ;
   end; 
   
   //
   
   update items set name='Laptop' where id=1; -- invoke the trigger
   -- insert into backup
   drop trigger update_items_trigger;
   drop trigger before_price_update;
   select * from items;
   select * from item_changes;
   

   
   update items set price=-45000 where id =1;
