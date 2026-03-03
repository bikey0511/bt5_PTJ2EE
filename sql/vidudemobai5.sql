-- Tạo database
CREATE DATABASE IF NOT EXISTS vidudemobai5
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE vidudemobai5;

-- Bảng danh mục (Category)
CREATE TABLE IF NOT EXISTS category (
  id   INT          NOT NULL AUTO_INCREMENT,
  name VARCHAR(255) NOT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Bảng sản phẩm (Product)
CREATE TABLE IF NOT EXISTS product (
  id          BIGINT       NOT NULL AUTO_INCREMENT,
  name        VARCHAR(255) NOT NULL,
  price       BIGINT       NOT NULL,
  image       VARCHAR(200) DEFAULT NULL,
  category_id INT          NOT NULL,
  PRIMARY KEY (id),
  CONSTRAINT fk_product_category
    FOREIGN KEY (category_id)
    REFERENCES category (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
