-- =========================================
-- SAFE DUMMY DATA INSERTION FOR EXISTING DB
-- =========================================

-- =========================
-- 1. INSERT USERS (ONLY IF NOT EXISTS)
-- =========================
IF NOT EXISTS (SELECT 1 FROM Users WHERE Email = 'admin@serena.com')
BEGIN
    INSERT INTO Users (FullName, Email, PasswordHash, Phone, Address, Role, IsActive)
    VALUES ('Admin User', 'admin@serena.com', 'dummyhash', '9800000001', 'Kathmandu, Nepal', 'Admin', 1);
END

IF NOT EXISTS (SELECT 1 FROM Users WHERE Email = 'arpin@serena.com')
BEGIN
    INSERT INTO Users (FullName, Email, PasswordHash, Phone, Address, Role, IsActive)
    VALUES ('Arpin Tamang', 'arpin@serena.com', 'dummyhash', '9800000002', 'Bhaktapur, Nepal', 'Member', 1);
END

IF NOT EXISTS (SELECT 1 FROM Users WHERE Email = 'john@serena.com')
BEGIN
    INSERT INTO Users (FullName, Email, PasswordHash, Phone, Address, Role, IsActive)
    VALUES ('John Smith', 'john@serena.com', 'dummyhash', '9800000003', 'Lalitpur, Nepal', 'Member', 1);
END

IF NOT EXISTS (SELECT 1 FROM Users WHERE Email = 'emma@serena.com')
BEGIN
    INSERT INTO Users (FullName, Email, PasswordHash, Phone, Address, Role, IsActive)
    VALUES ('Emma Wilson', 'emma@serena.com', 'dummyhash', '9800000004', 'Pokhara, Nepal', 'Member', 1);
END

IF NOT EXISTS (SELECT 1 FROM Users WHERE Email = 'sophie@serena.com')
BEGIN
    INSERT INTO Users (FullName, Email, PasswordHash, Phone, Address, Role, IsActive)
    VALUES ('Sophie Brown', 'sophie@serena.com', 'dummyhash', '9800000005', 'Chitwan, Nepal', 'Member', 1);
END


-- =========================
-- 2. INSERT PRODUCTS (ONLY IF NOT EXISTS)
-- =========================
IF NOT EXISTS (SELECT 1 FROM Products WHERE ProductName = 'Wooden Turtle')
BEGIN
    INSERT INTO Products (ProductName, Description, Price, Stock, ImageURL, IsActive)
    VALUES ('Wooden Turtle', 'Handcrafted wooden turtle souvenir.', 19.00, 50, 'wooden-turtle.jpg', 1);
END

IF NOT EXISTS (SELECT 1 FROM Products WHERE ProductName = 'Beaded Necklace')
BEGIN
    INSERT INTO Products (ProductName, Description, Price, Stock, ImageURL, IsActive)
    VALUES ('Beaded Necklace', 'Traditional handmade beaded necklace.', 15.00, 40, 'beaded-necklace.jpg', 1);
END

IF NOT EXISTS (SELECT 1 FROM Products WHERE ProductName = 'Mini Prayer Wheel')
BEGIN
    INSERT INTO Products (ProductName, Description, Price, Stock, ImageURL, IsActive)
    VALUES ('Mini Prayer Wheel', 'Decorative prayer wheel souvenir.', 20.50, 30, 'prayer-wheel.jpg', 1);
END

IF NOT EXISTS (SELECT 1 FROM Products WHERE ProductName = 'Ceramic Mug')
BEGIN
    INSERT INTO Products (ProductName, Description, Price, Stock, ImageURL, IsActive)
    VALUES ('Ceramic Mug', 'Custom Serena souvenir mug.', 15.00, 25, 'ceramic-mug.jpg', 1);
END

IF NOT EXISTS (SELECT 1 FROM Products WHERE ProductName = 'Keychain Set')
BEGIN
    INSERT INTO Products (ProductName, Description, Price, Stock, ImageURL, IsActive)
    VALUES ('Keychain Set', 'Colorful souvenir keychain pack.', 11.00, 100, 'keychain-set.jpg', 1);
END


-- =========================
-- 3. GET USER IDS
-- =========================
DECLARE @ArpinUserID INT = (SELECT TOP 1 UserID FROM Users WHERE Email = 'arpin@serena.com');
DECLARE @JohnUserID INT = (SELECT TOP 1 UserID FROM Users WHERE Email = 'john@serena.com');
DECLARE @EmmaUserID INT = (SELECT TOP 1 UserID FROM Users WHERE Email = 'emma@serena.com');
DECLARE @SophieUserID INT = (SELECT TOP 1 UserID FROM Users WHERE Email = 'sophie@serena.com');

-- =========================
-- 4. GET PRODUCT IDS
-- =========================
DECLARE @WoodenTurtleID INT = (SELECT TOP 1 ProductID FROM Products WHERE ProductName = 'Wooden Turtle');
DECLARE @BeadedNecklaceID INT = (SELECT TOP 1 ProductID FROM Products WHERE ProductName = 'Beaded Necklace');
DECLARE @PrayerWheelID INT = (SELECT TOP 1 ProductID FROM Products WHERE ProductName = 'Mini Prayer Wheel');
DECLARE @CeramicMugID INT = (SELECT TOP 1 ProductID FROM Products WHERE ProductName = 'Ceramic Mug');
DECLARE @KeychainSetID INT = (SELECT TOP 1 ProductID FROM Products WHERE ProductName = 'Keychain Set');


-- =========================
-- 5. INSERT CART ITEMS
-- =========================
IF @ArpinUserID IS NOT NULL AND @WoodenTurtleID IS NOT NULL
BEGIN
    INSERT INTO Cart (UserID, ProductID, Quantity)
    VALUES (@ArpinUserID, @WoodenTurtleID, 1);
END

IF @ArpinUserID IS NOT NULL AND @PrayerWheelID IS NOT NULL
BEGIN
    INSERT INTO Cart (UserID, ProductID, Quantity)
    VALUES (@ArpinUserID, @PrayerWheelID, 2);
END

IF @JohnUserID IS NOT NULL AND @BeadedNecklaceID IS NOT NULL
BEGIN
    INSERT INTO Cart (UserID, ProductID, Quantity)
    VALUES (@JohnUserID, @BeadedNecklaceID, 1);
END


-- =========================
-- 6. INSERT ORDERS
-- =========================
DECLARE @Order1 INT, @Order2 INT, @Order3 INT, @Order4 INT;

IF @ArpinUserID IS NOT NULL
BEGIN
    INSERT INTO Orders (UserID, OrderDate, TotalAmount, PaymentMethod, OrderStatus, DeliveryAddress)
    VALUES (@ArpinUserID, '2026-03-15 10:30:00', 49.00, 'Cash on Delivery', 'Delivered', 'Kathmandu, Nepal');
    SET @Order1 = SCOPE_IDENTITY();

    INSERT INTO Orders (UserID, OrderDate, TotalAmount, PaymentMethod, OrderStatus, DeliveryAddress)
    VALUES (@ArpinUserID, '2026-03-20 14:10:00', 35.50, 'Credit Card', 'Shipped', 'Kathmandu, Nepal');
    SET @Order2 = SCOPE_IDENTITY();
END

IF @JohnUserID IS NOT NULL
BEGIN
    INSERT INTO Orders (UserID, OrderDate, TotalAmount, PaymentMethod, OrderStatus, DeliveryAddress)
    VALUES (@JohnUserID, '2026-03-25 09:20:00', 22.00, 'Cash on Delivery', 'Pending', 'Bhaktapur, Nepal');
    SET @Order3 = SCOPE_IDENTITY();
END

IF @EmmaUserID IS NOT NULL
BEGIN
    INSERT INTO Orders (UserID, OrderDate, TotalAmount, PaymentMethod, OrderStatus, DeliveryAddress)
    VALUES (@EmmaUserID, '2026-03-28 17:45:00', 26.00, 'Credit Card', 'Processing', 'Pokhara, Nepal');
    SET @Order4 = SCOPE_IDENTITY();
END


-- =========================
-- 7. INSERT ORDER ITEMS
-- =========================
IF @Order1 IS NOT NULL
BEGIN
    INSERT INTO OrderItems (OrderID, ProductID, Quantity, UnitPrice, SubTotal)
    VALUES
    (@Order1, @WoodenTurtleID, 1, 19.00, 19.00),
    (@Order1, @BeadedNecklaceID, 2, 15.00, 30.00);
END

IF @Order2 IS NOT NULL
BEGIN
    INSERT INTO OrderItems (OrderID, ProductID, Quantity, UnitPrice, SubTotal)
    VALUES
    (@Order2, @PrayerWheelID, 1, 20.50, 20.50),
    (@Order2, @CeramicMugID, 1, 15.00, 15.00);
END

IF @Order3 IS NOT NULL
BEGIN
    INSERT INTO OrderItems (OrderID, ProductID, Quantity, UnitPrice, SubTotal)
    VALUES
    (@Order3, @KeychainSetID, 2, 11.00, 22.00);
END

IF @Order4 IS NOT NULL
BEGIN
    INSERT INTO OrderItems (OrderID, ProductID, Quantity, UnitPrice, SubTotal)
    VALUES
    (@Order4, @BeadedNecklaceID, 1, 15.00, 15.00),
    (@Order4, @KeychainSetID, 1, 11.00, 11.00);
END


-- =========================
-- 8. INSERT FEEDBACK
-- =========================
IF @ArpinUserID IS NOT NULL
BEGIN
    INSERT INTO Feedback (UserID, Name, Email, Message)
    VALUES (@ArpinUserID, 'Arpin Tamang', 'arpin@serena.com', 'Loved the wooden souvenirs. Great quality and fast delivery!');
END

IF @JohnUserID IS NOT NULL
BEGIN
    INSERT INTO Feedback (UserID, Name, Email, Message)
    VALUES (@JohnUserID, 'John Smith', 'john@serena.com', 'Very nice products and packaging. Highly recommended.');
END

IF @EmmaUserID IS NOT NULL
BEGIN
    INSERT INTO Feedback (UserID, Name, Email, Message)
    VALUES (@EmmaUserID, 'Emma Wilson', 'emma@serena.com', 'The decorative mask was beautiful and arrived on time.');
END

INSERT INTO Feedback (UserID, Name, Email, Message)
VALUES (NULL, 'Guest User', 'guest@example.com', 'Amazing collection of souvenirs.');