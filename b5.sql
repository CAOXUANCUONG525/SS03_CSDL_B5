CREATE TABLE CART_ITEMS(
CartItemID INT PRIMARY KEY auto_increment,
UserID INT, 
ProductID INT, 
Quantity INT,
AddedDate DATETIME DEFAULT CURRENT_TIMESTAMP

);

INSERT INTO CART_ITEMS (UserID, ProductID, Quantity)
VALUES (1, 101, 1)
-- TH:Khách hàng bấm "Add to cart" đúng mặt hàng đã có sẵn trong giỏ => tăng thêm số lượng mặt hàng đó trong giỏ
ON DUPLICATE KEY UPDATE 
Quantity = Quantity + VALUES(Quantity);

-- TH:Khách hàng cố tình nhập số lượng (Quantity) là một số âm => thêm ràng buộc quantity >0
ALTER TABLE CART_ITEMS
ADD CONSTRAINT chk_quantity CHECK (Quantity > 0);

SELECT ProductID, Quantity, AddedDate
FROM CART_ITEMS
WHERE UserID = 1;

UPDATE CART_ITEMS
SET Quantity = 5
WHERE UserID = 1 AND ProductID = 101;

DELETE FROM CART_ITEMS
WHERE UserID = 1 AND ProductID = 101;