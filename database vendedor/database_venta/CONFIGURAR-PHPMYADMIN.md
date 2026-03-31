# Sincronizar con PHPMyAdmin (localhost WAMP)

Sigue estos pasos para que la app use la misma base de datos que ves en PHPMyAdmin.

**La app usa tu base `tienda_productos` con dos tablas:**

- **productos** = stock (productos para vender) → se muestra en `/productos`
- **ventas** = ventas realizadas (productos comprados) → se muestra en `/` (Inicio)

---

## 1. Iniciar WAMP

- Abre **WAMP Server** y espera a que el icono esté **verde**.
- Si está naranja o rojo: clic en el icono → **Start All Services**.

---

## 2. Base de datos en PHPMyAdmin

Ya tienes la base **tienda_productos**.

Necesitas **dos tablas**:

1. **productos** (stock – productos para vender): columnas `id`, `nombre`, `proveedor`, `categoria`, `descripcion`, `precio`, `cantidad`, `fecha_venta`.
2. **ventas** (ventas realizadas): columnas `id`, `producto_id`, `cliente`, `cantidad`, `total`, `estado`, `fecha_compra`. La columna `producto_id` referencia a `productos(id)`.

Para crearlas con datos de ejemplo, importa en PHPMyAdmin (sobre la base **tienda_productos**) el archivo **`tienda_productos.sql`**.

---

## 3. Configurar la app para localhost

El archivo **`.env`** en la raíz del proyecto debe tener estos valores (ya configurado para **tienda_productos**):

```
DB_HOST=127.0.0.1
DB_PORT=3306
DB_USER=root
DB_PASSWORD=
DB_NAME=tienda_productos
```

- **WAMP por defecto**: usuario `root`, contraseña vacía.
- Si en WAMP configuraste contraseña para `root`, ponla en `DB_PASSWORD=tu_password`.

---

## 4. Instalar dependencias e iniciar la app

En la carpeta del proyecto (`database_venta`):

```bash
npm install
npm start
```

En la consola deberías ver:

- `Servidor corriendo en http://localhost:3000`
- `✓ Conexión MySQL correcta (tienda_productos)`

Si aparece un error de MySQL, revisa el paso 1 (WAMP verde) y el paso 3 (`.env`).

---

## 5. Comprobar que está sincronizado

1. **En PHPMyAdmin**:  
   http://localhost/phpmyadmin → base de datos **tienda_productos** → tabla **stock**.  
   Aquí agregas, editas o borras filas.

2. **En la app**:  
   http://localhost:3000/productos  
   Ahí se muestran los mismos datos que en PHPMyAdmin.

Todo cambio que hagas en la tabla **stock** en PHPMyAdmin se verá al recargar **http://localhost:3000/productos**; no hace falta reiniciar la app.

---

## Resumen

| Dónde           | Qué hacer                                                                                                            |
| --------------- | -------------------------------------------------------------------------------------------------------------------- |
| WAMP            | Icono en verde (MySQL y Apache activos).                                                                             |
| PHPMyAdmin      | Base **tienda_productos**: tablas **productos** (stock) y **ventas**. Importar `tienda_productos.sql` si no existen. |
| Proyecto `.env` | `DB_HOST=127.0.0.1`, `DB_NAME=tienda_productos`, usuario/contraseña de MySQL.                                        |
| Proyecto        | `npm install` y `npm start`.                                                                                         |
| Ver datos       | Inicio: http://localhost:3000 (tabla **ventas**). Productos: http://localhost:3000/productos (tabla **productos**).  |

Ambos (PHPMyAdmin y la app) usan la misma base **tienda_productos**: tabla **productos** (stock) y tabla **ventas** (ventas realizadas).
