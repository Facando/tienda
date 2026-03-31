-- ============================================
-- Base tienda_productos: productos (stock) y ventas
-- Importar en PHPMyAdmin sobre la base tienda_productos
-- ============================================
-- productos = stock (productos para vender)
-- ventas    = ventas realizadas (productos comprados)
-- ============================================

USE tienda_productos;

-- Tabla: productos (stock - productos para vender)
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
  INDEX idx_proveedor (proveedor)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla: ventas (ventas realizadas - productos comprados)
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

-- Datos de ejemplo: productos (stock)
INSERT INTO productos (nombre, proveedor, categoria, descripcion, precio, cantidad, fecha_venta) VALUES
('Laptop HP Pavilion', 'HP Argentina', 'Informática', 'Notebook 15", 8GB RAM, 256GB SSD', 850000.00, 5, NULL),
('Mouse Logitech MX Master', 'Logitech', 'Electrónica', 'Mouse inalámbrico ergonómico', 95000.00, 12, NULL),
('Teclado Mecánico RGB', 'Redragon', 'Informática', 'Teclado mecánico switches Red', 120000.00, 8, NULL),
('Monitor Samsung 27"', 'Samsung', 'Electrónica', 'Monitor Full HD 75Hz', 320000.00, 3, NULL),
('Auriculares Sony WH-1000XM4', 'Sony', 'Electrónica', 'Cancelación de ruido', 280000.00, 6, NULL);

-- Datos de ejemplo: ventas (solo si productos ya tiene filas con id 1, 2, 3...)
INSERT INTO ventas (producto_id, cliente, cantidad, total, estado, fecha_compra) VALUES
(1, 'Juan Pérez', 2, 1700000.00, 'Completada', '2024-01-15'),
(2, 'María González', 5, 475000.00, 'Completada', '2024-01-16'),
(3, 'Carlos Rodríguez', 3, 360000.00, 'En proceso', '2024-01-17'),
(4, 'Ana Martínez', 1, 320000.00, 'Completada', '2024-01-18'),
(5, 'Luis Fernández', 2, 560000.00, 'Completada', '2024-01-19');
