CREATE TABLE Price_Changes_Log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    medicine_id INT NOT NULL,
    old_price DECIMAL(12, 2) NOT NULL,
    new_price DECIMAL(12, 2) NOT NULL,
    status VARCHAR(20) NOT NULL,
    price_difference DECIMAL(12, 2) NOT NULL,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //

CREATE TRIGGER trg_Medicines_Price_Monitor

BEFORE UPDATE ON Medicines

FOR EACH ROW

BEGIN
    IF NEW.price <= 0 THEN
        SET NEW.price = 'Lỗi: Giá thuốc mới không hợp lệ';
        
    ELSEIF NEW.price > OLD.price THEN
        INSERT INTO Price_Changes_Log (medicine_id, old_price, new_price, status, price_difference)
        VALUES (OLD.medicine_id, OLD.price, NEW.price, 'TĂNG GIÁ', NEW.price - OLD.price);
        
    ELSEIF NEW.price < OLD.price THEN
        INSERT INTO Price_Changes_Log (medicine_id, old_price, new_price, status, price_difference)
        VALUES (OLD.medicine_id, OLD.price, NEW.price, 'GIẢM GIÁ', OLD.price - NEW.price);
    END IF;
END //

DELIMITER ;

UPDATE medicines
SET price = 10000
WHERE medicine_id = 1;

UPDATE medicines
SET price = 1000
WHERE medicine_id = 1;

UPDATE medicines
SET stock = 1000
WHERE medicine_id = 1;

UPDATE medicines
SET price = -10000
WHERE medicine_id = 1;
