-- ============================================
-- Estructura de la tabla "stock" para la app
-- Ejecutar en PHPMyAdmin sobre la base tienda_productos
-- ============================================
-- Si tu tabla "stock" ya existe con otras columnas,
-- puedes agregar las que falten con ALTER TABLE
-- o crear esta estructura desde cero.
-- ============================================

USE tienda_productos;

-- Opción A: Si la tabla stock NO existe o quieres recrearla
DROP TABLE IF EXISTS stock;

CREATE TABLE stock (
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

-- Datos de ejemplo
INSERT INTO stock (nombre, proveedor, categoria, descripcion, precio, cantidad, fecha_venta) VALUES
('Laptop HP Pavilion', 'HP Argentina', 'Informática', 'Notebook 15", 8GB RAM', 850000.00, 5, '2024-01-15'),
('Mouse Logitech MX Master', 'Logitech', 'Electrónica', 'Mouse inalámbrico ergonómico', 95000.00, 12, '2024-01-16'),
('Teclado Mecánico RGB', 'Redragon', 'Informática', 'Teclado mecánico switches Red', 120000.00, 8, '2024-01-17'),
('Monitor Samsung 27"', 'Samsung', 'Electrónica', 'Monitor Full HD 75Hz', 320000.00, 3, '2024-01-18');

-- ============================================
-- Opción B: Si ya tienes la tabla "stock" con
-- columnas distintas, agrega las que falten:
-- ============================================
-- ALTER TABLE stock ADD COLUMN nombre VARCHAR(255);
-- ALTER TABLE stock ADD COLUMN proveedor VARCHAR(150);
-- ALTER TABLE stock ADD COLUMN categoria VARCHAR(100);
-- ALTER TABLE stock ADD COLUMN descripcion TEXT;
-- ALTER TABLE stock ADD COLUMN precio DECIMAL(12,2) DEFAULT 0;
-- ALTER TABLE stock ADD COLUMN cantidad INT DEFAULT 0;
-- ALTER TABLE stock ADD COLUMN fecha_venta DATE;
