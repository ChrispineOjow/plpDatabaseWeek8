-- Create the E-commerce database
CREATE DATABASE IF NOT EXISTS `ecommerce_db`;
USE `ecommerce_db`;

-- -----------------------------------------------------
-- Table `Customers`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `Customers` (
  `customer_id` INT NOT NULL AUTO_INCREMENT,
  `first_name` VARCHAR(50) NOT NULL,
  `last_name` VARCHAR(50) NOT NULL,
  `email` VARCHAR(100) NOT NULL UNIQUE,
  `phone_number` VARCHAR(20) NULL,
  `address` VARCHAR(255) NULL,
  PRIMARY KEY (`customer_id`)
) ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `Products`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `Products` (
  `product_id` INT NOT NULL AUTO_INCREMENT,
  `product_name` VARCHAR(100) NOT NULL,
  `description` TEXT NULL,
  `price` DECIMAL(10, 2) NOT NULL,
  `stock_quantity` INT NOT NULL DEFAULT 0,
  PRIMARY KEY (`product_id`)
) ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `Orders`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `Orders` (
  `order_id` INT NOT NULL AUTO_INCREMENT,
  `order_date` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `customer_id` INT NOT NULL,
  `total_amount` DECIMAL(10, 2) NOT NULL,
  `status` ENUM('Pending', 'Shipped', 'Delivered', 'Cancelled') NOT NULL DEFAULT 'Pending',
  PRIMARY KEY (`order_id`),
  INDEX `fk_Orders_Customers1_idx` (`customer_id` ASC) VISIBLE,
  CONSTRAINT `fk_Orders_Customers1`
    FOREIGN KEY (`customer_id`)
    REFERENCES `Customers` (`customer_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION
) ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `Order_Details`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `Order_Details` (
  `order_id` INT NOT NULL,
  `product_id` INT NOT NULL,
  `quantity` INT NOT NULL,
  `price_at_time_of_purchase` DECIMAL(10, 2) NOT NULL,
  PRIMARY KEY (`order_id`, `product_id`),
  INDEX `fk_Order_Details_Products1_idx` (`product_id` ASC) VISIBLE,
  CONSTRAINT `fk_Order_Details_Orders1`
    FOREIGN KEY (`order_id`)
    REFERENCES `Orders` (`order_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Order_Details_Products1`
    FOREIGN KEY (`product_id`)
    REFERENCES `Products` (`product_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION
) ENGINE = InnoDB;

-- -----------------------------------------------------
-- Data Population (Optional, for demonstration)
-- -----------------------------------------------------

-- Insert sample data into Customers
INSERT INTO `Customers` (`first_name`, `last_name`, `email`, `phone_number`, `address`) VALUES
('John', 'Doe', 'john.doe@email.com', '123-456-7890', '123 Main St, Anytown'),
('Jane', 'Smith', 'jane.smith@email.com', '987-654-3210', '456 Oak Ave, Anytown');

-- Insert sample data into Products
INSERT INTO `Products` (`product_name`, `description`, `price`, `stock_quantity`) VALUES
('Laptop', 'A powerful laptop for all your needs', 1200.00, 50),
('Wireless Mouse', 'Ergonomic mouse with long battery life', 25.50, 200),
('Mechanical Keyboard', 'RGB mechanical keyboard with clicky switches', 89.99, 150);

-- Insert sample data into Orders
INSERT INTO `Orders` (`customer_id`, `total_amount`, `status`) VALUES
(1, 1225.50, 'Shipped'),
(2, 89.99, 'Delivered');

-- Insert sample data into Order_Details
INSERT INTO `Order_Details` (`order_id`, `product_id`, `quantity`, `price_at_time_of_purchase`) VALUES
(1, 1, 1, 1200.00),
(1, 2, 1, 25.50),
(2, 3, 1, 89.99);