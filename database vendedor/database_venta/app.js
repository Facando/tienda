const express = require('express');
const path = require('path');
const cookieParser = require('cookie-parser');
const logger = require('morgan');
require('dotenv').config();

const db = require('./config/database');
const app = express();

// Configurar Handlebars
const { engine } = require('express-handlebars');
app.engine('hbs', engine({
  extname: '.hbs',
  defaultLayout: 'main',
  layoutsDir: path.join(__dirname, 'views/layouts'),
  partialsDir: path.join(__dirname, 'views/partials'),
  helpers: {
    eq: function (a, b) {
      return a === b;
    },
    gt: function (a, b) {
      return a > b;
    }
  }
}));
app.set('view engine', 'hbs');
app.set('views', path.join(__dirname, 'views'));

// Middlewares
app.use(logger('dev'));
app.use(express.json());
app.use(express.urlencoded({ extended: false }));
app.use(cookieParser());
app.use(express.static(path.join(__dirname, 'public')));

// Helper para formatear números con separadores de miles
function formatearPrecio(precio) {
  if (precio == null) return '0';
  return Number(precio).toString().replace(/\B(?=(\d{3})+(?!\d))/g, ".");
}

// Formatear filas de MySQL para las vistas (productos = stock para vender)
function formatearProductos(rows) {
  return (rows || []).map((row) => ({
    id: row.id,
    nombre: row.nombre,
    proveedor: row.proveedor,
    categoria: row.categoria,
    descripcion: row.descripcion || '',
    precio: Number(row.precio),
    cantidad: Number(row.cantidad),
    fechaVenta: row.fecha_venta ? (row.fecha_venta instanceof Date ? row.fecha_venta.toISOString().slice(0, 10) : String(row.fecha_venta).slice(0, 10)) : '',
    precioFormateado: formatearPrecio(row.precio)
  }));
}

// Formatear filas de ventas (JOIN productos) para index (productos comprados)
function formatearVentas(rows) {
  return (rows || []).map((row) => {
    const total = Number(row.total);
    const precio = Number(row.precio);
    const cantidad = Number(row.cantidad);
    const fechaCompra = row.fecha_compra ? (row.fecha_compra instanceof Date ? row.fecha_compra.toISOString().slice(0, 10) : String(row.fecha_compra).slice(0, 10)) : '';
    return {
      id: row.id,
      nombre: row.nombre || 'Sin nombre',
      cliente: row.cliente,
      precio,
      cantidad,
      total,
      fechaCompra,
      estado: row.estado || 'Completada',
      precioFormateado: formatearPrecio(precio),
      totalFormateado: formatearPrecio(total)
    };
  });
}

// Fallback para inicio (si MySQL no está disponible)
const productosCompradosFallback = [
  { id: 1, nombre: 'Laptop HP Pavilion', precio: 850000, cantidad: 2, fechaCompra: '2024-01-15', cliente: 'Juan Pérez', estado: 'Completada', total: 1700000, precioFormateado: '850.000', totalFormateado: '1.700.000' },
  { id: 2, nombre: 'Mouse Logitech MX Master', precio: 95000, cantidad: 5, fechaCompra: '2024-01-16', cliente: 'María González', estado: 'Completada', total: 475000, precioFormateado: '95.000', totalFormateado: '475.000' }
];

// Ruta principal - ventas realizadas (tabla ventas + productos)
app.get('/', async (req, res) => {
  try {
    const rows = await db.query(
      `SELECT v.id, v.cliente, v.cantidad, v.total, v.estado, v.fecha_compra, p.nombre, p.precio 
       FROM ventas v 
       LEFT JOIN productos p ON v.producto_id = p.id 
       ORDER BY v.id`
    );
    const ventas = formatearVentas(rows);
    const totalVentas = ventas.reduce((sum, p) => sum + p.total, 0);
    const totalProductos = ventas.reduce((sum, p) => sum + p.cantidad, 0);

    res.render('index', {
      title: 'Ventas realizadas',
      productos: ventas,
      totalVentas: formatearPrecio(totalVentas),
      totalProductos
    });
  } catch (err) {
    console.error('Error cargando ventas desde MySQL:', err.message);
    const totalVentas = productosCompradosFallback.reduce((sum, p) => sum + p.total, 0);
    const totalProductos = productosCompradosFallback.reduce((sum, p) => sum + p.cantidad, 0);
    res.render('index', {
      title: 'Productos Comprados',
      productos: productosCompradosFallback,
      totalVentas: formatearPrecio(totalVentas),
      totalProductos
    });
  }
});

// Ruta: productos para vender (desde MySQL / PHPMyAdmin)
app.get('/productos', async (req, res, next) => {
  try {
    const rows = await db.query('SELECT id, nombre, proveedor, categoria, descripcion, precio, cantidad, fecha_venta FROM productos ORDER BY id');
    const productos = formatearProductos(rows);
    const totalProductos = productos.reduce((sum, p) => sum + p.cantidad, 0);

    res.render('DataProduct', {
      title: 'Productos para Vender',
      productos,
      totalVentas: formatearPrecio(productos.reduce((s, p) => s + p.precio * p.cantidad, 0)),
      totalProductos
    });
  } catch (err) {
    console.error('Error cargando productos desde MySQL:', err.message);
    // Fallback con datos de ejemplo si la BD no está disponible
    const fallback = [
      { id: 1, nombre: 'Laptop HP Pavilion', proveedor: 'HP', categoria: 'Informática', descripcion: 'Notebook 15"', precio: 850000, cantidad: 5, fechaVenta: '2024-01-15', precioFormateado: formatearPrecio(850000) },
      { id: 2, nombre: 'Mouse Logitech', proveedor: 'Logitech', categoria: 'Electrónica', descripcion: 'Mouse inalámbrico', precio: 95000, cantidad: 12, fechaVenta: '2024-01-16', precioFormateado: formatearPrecio(95000) }
    ];
    const totalProductos = fallback.reduce((s, p) => s + p.cantidad, 0);
    res.render('DataProduct', {
      title: 'Productos para Vender',
      productos: fallback,
      totalVentas: formatearPrecio(fallback.reduce((s, p) => s + p.precio * p.cantidad, 0)),
      totalProductos
    });
  }
});

// Manejo de errores
app.use((req, res, next) => {
  const err = new Error('No encontrado');
  err.status = 404;
  next(err);
});

app.use((err, req, res, next) => {
  res.locals.message = err.message;
  res.locals.error = req.app.get('env') === 'development' ? err : {};
  res.status(err.status || 500);
  res.render('error');
});

const PORT = process.env.PORT || 3000;

app.listen(PORT, async () => {
  console.log(`Servidor corriendo en http://localhost:${PORT}`);
  await db.testConnection();
});

module.exports = app;
