-- ============================================
-- Base de datos para integración con WAMP
-- Importar este archivo en PHPMyAdmin
-- ============================================

-- Crear base de datos
CREATE DATABASE IF NOT EXISTS database_venta
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;

USE database_venta;

-- Tabla: productos (para vender)
CREATE TABLE IF NOT EXISTS productos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(255) NOT NULL,
  proveedor VARCHAR(150) NOT NULL,
  categoria VARCHAR(100) NOT NULL,
  descripcion TEXT,
  precio DECIMAL(12, 2) NOT NULL DEFAULT 0,
  cantidad INT NOT NULL DEFAULT 0,
  fecha_venta DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_nombre (nombre),
  INDEX idx_categoria (categoria),
  INDEX idx_proveedor (proveedor),
  INDEX idx_fecha_venta (fecha_venta)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Datos de ejemplo
INSERT INTO productos (nombre, proveedor, categoria, descripcion, precio, cantidad, fecha_venta) VALUES
('Laptop HP Pavilion', 'HP Argentina', 'Informática', 'Notebook 15 pulgadas, 8GB RAM, 256GB SSD', 850000.00, 5, '2024-01-15'),
('Mouse Logitech MX Master', 'Logitech', 'Electrónica', 'Mouse inalámbrico ergonómico', 95000.00, 12, '2024-01-16'),
('Teclado Mecánico RGB', 'Redragon', 'Informática', 'Teclado mecánico switches Red', 120000.00, 8, '2024-01-17'),
('Monitor Samsung 27"', 'Samsung', 'Electrónica', 'Monitor Full HD 75Hz', 320000.00, 3, '2024-01-18'),
('Auriculares Sony WH-1000XM4', 'Sony', 'Electrónica', 'Auriculares con cancelación de ruido', 280000.00, 6, '2024-01-19'),
('Webcam HD 1080p', 'Logitech', 'Electrónica', 'Cámara para streaming y videollamadas', 45000.00, 15, '2024-01-20'),
('Disco externo 1TB', 'WD', 'Informática', 'Disco duro externo USB 3.0', 35000.00, 20, '2024-01-21'),
('Silla gamer', 'Noblechair', 'Hogar', 'Silla ergonómica para oficina y gaming', 180000.00, 4, '2024-01-22');

-- Opcional: tabla de productos comprados (ventas realizadas)
CREATE TABLE IF NOT EXISTS ventas (
  id INT AUTO_INCREMENT PRIMARY KEY,
  producto_id INT,
  cliente VARCHAR(150) NOT NULL,
  cantidad INT NOT NULL,
  total DECIMAL(12, 2) NOT NULL,
  estado ENUM('Completada', 'En proceso', 'Pendiente') DEFAULT 'Completada',
  fecha_compra DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (producto_id) REFERENCES productos(id) ON DELETE SET NULL,
  INDEX idx_fecha (fecha_compra),
  INDEX idx_estado (estado)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Usuario para Node (opcional, si no quieres usar root)
-- En WAMP por defecto usas root sin contraseña
-- CREATE USER IF NOT EXISTS 'app_venta'@'localhost' IDENTIFIED BY 'tu_password';
-- GRANT ALL PRIVILEGES ON database_venta.* TO 'app_venta'@'localhost';
-- FLUSH PRIVILEGES;
