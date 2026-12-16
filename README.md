# API E-commerce (PHP + MySQL)

API REST para una tienda online, hecha en PHP puro (sin framework), con base de datos MySQL y autenticación por **JWT**. Pensada para usarse desde un frontend en **Angular** (`http://localhost:4200`).

Permite gestionar productos, usuarios, carrito, compras, favoritos y la generación de tickets en PDF.

---

## Tecnologías

- **PHP 8+** (usa `str_starts_with`)
- **MySQL / MariaDB** con **PDO**
- **Apache** con `mod_rewrite` (XAMPP, Laragon, WAMP, etc.)
- **JWT** propio (HS256), sin librerías externas
- **FPDF** para los tickets en PDF
- `password_hash` / `password_verify` para las contraseñas

---

## Estructura del proyecto

```
Api_e-commerce/
├── config/
│   └── Bd.php              # Conexión PDO a MySQL (singleton)
├── controllers/            # Reciben el pedido y arman la respuesta
│   ├── ProductoController.php
│   ├── UsuarioController.php
│   ├── CarritoController.php
│   ├── CompraController.php
│   ├── TicketController.php
│   └── FavoritoController.php
├── core/
│   └── Model.php           # Clase base: deja $this->pdo disponible en los modelos
├── models/                 # Consultas SQL
│   ├── Producto.php
│   ├── Usuario.php
│   ├── Carrito.php
│   ├── Compra.php
│   ├── Ticket.php
│   └── Favorito.php
├── public/
│   ├── index.php           # Punto de entrada: CORS y router
│   └── .htaccess           # Manda todas las URLs a index.php
├── routes/
│   └── Routes.php          # Router: URL + método HTTP -> controlador
└── utils/
    ├── Jwt.php             # Genera y verifica tokens
    ├── Hash.php            # Hashea contraseñas
    ├── Response.php        # Envía respuestas JSON
    └── fpdf.php            # Librería FPDF
```

**Flujo de un pedido:** `public/index.php` → `routes/Routes.php` → Controller → Model → MySQL → `Response::json()`

---

## Instalación

1. **Clonar el repo** dentro de la carpeta del servidor (por ejemplo `htdocs` en XAMPP). El código está en la rama `master`:
   ```bash
   git clone -b master https://github.com/Genaro-Parra/Api_e-commerce.git
   ```

2. **Habilitar `mod_rewrite`** en Apache y permitir `.htaccess` (`AllowOverride All`).

3. **Crear la base de datos** `proyecto` e importar las tablas (ver más abajo).

4. **Revisar la conexión** en `config/Bd.php`. Por defecto:
   ```php
   host: localhost | base: proyecto | usuario: root | contraseña: (vacía)
   ```

5. **Crear las carpetas para archivos subidos** (tienen que existir y tener permisos de escritura):
   ```
   public/uploads/
   public/uploads/tickets/
   ```

6. Probar en el navegador o en Postman:
   ```
   http://localhost/Api_e-commerce/public/productos
   ```

---

## Base de datos

Tablas que usa la API:

| Tabla              | Campos principales |
|--------------------|--------------------|
| `usuarios`         | `id`, `nombre`, `email`, `contraseña`, `rol`, `creado` |
| `productos`        | `id`, `nombre`, `descripcion`, `precio`, `imagen` |
| `carrito`          | `id_carrito`, `id_usuario`, `estado` (`abierto` / `cerrado`) |
| `detalles_carrito` | `id_carrito`, `id_producto`, `cantidad`, `precio_unitario` |
| `compras`          | `id_compra`, `id_usuario`, `total`, `fecha` |
| `detalles_compra`  | `id_compra`, `id_producto`, `cantidad`, `precio_unitario`, `subtotal` |
| `favoritos`        | `id`, `id_usuario`, `id_producto` |
| `tickets`          | `numero_ticket`, `id_compra`, `pdf_path`, `fecha` |

> El campo `rol` de `usuarios` es `user` por defecto al registrarse, o `admin`. Para tener un administrador, registrá un usuario y cambiale el rol a `admin` desde la base de datos.

---

## Autenticación

1. Iniciá sesión con `POST /usuarios/login`. La respuesta trae un `token`.
2. En las rutas protegidas, mandá el token en el header:
   ```
   Authorization: Bearer <token>
   ```
3. El token dura **24 horas** y lleva `id`, `email` y `rol` del usuario.

| Código | Significado |
|--------|-------------|
| `401`  | Falta el token, o es inválido o está vencido |
| `403`  | El usuario no tiene rol `admin` |

---

## Endpoints (23)

🌐 Público · 🔒 Requiere token · 👑 Requiere rol admin

### Productos (6)

| Método | Ruta | Acceso | Descripción |
|--------|------|--------|-------------|
| GET    | `/productos` | 🌐 | Lista todos. Acepta `?buscar=texto` |
| GET    | `/productos/{id}` | 🌐 | Ver un producto |
| POST   | `/productos` | 👑 | Crear producto |
| POST   | `/productos/imagen` | 👑 | Subir imagen (form-data, campo `imagen`) |
| PUT    | `/productos/{id}` | 👑 | Editar producto |
| DELETE | `/productos/{id}` | 👑 | Eliminar producto |

```json
// POST /productos  y  PUT /productos/{id}
{ "nombre": "Remera", "descripcion": "Algodón", "precio": 15000, "imagen": "img_65f2a1.png" }
```

La subida de imagen acepta `jpg`, `jpeg`, `png` o `webp` y devuelve el nombre del archivo guardado: `{ "imagen": "img_65f2a1.png" }`.

### Usuarios (4)

| Método | Ruta | Acceso | Descripción |
|--------|------|--------|-------------|
| POST   | `/usuarios/registro` | 🌐 | Registrar usuario |
| POST   | `/usuarios/login` | 🌐 | Iniciar sesión (devuelve token) |
| GET    | `/usuarios` | 🔒 | Ver mi perfil |
| GET    | `/usuarios/todos` | 👑 | Listar todos los usuarios |

```json
// POST /usuarios/registro
{ "nombre": "Ana", "email": "ana@mail.com", "contraseña": "1234" }

// POST /usuarios/login
{ "email": "ana@mail.com", "contraseña": "1234" }

// Respuesta del login
{ "token": "eyJ...", "usuario": { "id": 1, "nombre": "Ana", "rol": "user" } }
```

### Carrito (5)

| Método | Ruta | Acceso | Descripción |
|--------|------|--------|-------------|
| GET    | `/carrito` | 🔒 | Ver mi carrito |
| POST   | `/carrito/agregar` | 🔒 | Agregar producto |
| PUT    | `/carrito/actualizar/{id_producto}` | 🔒 | Cambiar cantidad |
| DELETE | `/carrito/eliminar/{id_producto}` | 🔒 | Quitar producto |
| DELETE | `/carrito/vaciar` | 🔒 | Vaciar carrito |

```json
// POST /carrito/agregar
{ "id_producto": 3, "cantidad": 2 }

// PUT /carrito/actualizar/3
{ "cantidad": 5 }
```

El carrito se crea solo la primera vez que el usuario lo usa.

### Compras (3)

| Método | Ruta | Acceso | Descripción |
|--------|------|--------|-------------|
| POST   | `/compras/finalizar` | 🔒 | Convierte el carrito en una compra |
| GET    | `/compras` | 🔒 | Mi historial de compras |
| GET    | `/compras/todas` | 👑 | Todas las ventas |

Al finalizar, se guarda la compra con su detalle, el carrito pasa a estado `cerrado` y se devuelve el `id_compra`. Si el carrito está vacío, responde `400`.

### Tickets (2)

| Método | Ruta | Acceso | Descripción |
|--------|------|--------|-------------|
| POST   | `/tickets/generar/{id_compra}` | 🔒 | Genera el PDF del ticket |
| GET    | `/tickets/{id_compra}` | 🔒 | Ver datos del ticket |

El PDF se guarda en `public/uploads/tickets/`.

### Favoritos (3)

| Método | Ruta | Acceso | Descripción |
|--------|------|--------|-------------|
| GET    | `/favoritos` | 🔒 | Mis favoritos |
| POST   | `/favoritos/agregar` | 🔒 | Agregar favorito |
| DELETE | `/favoritos/eliminar/{id_producto}` | 🔒 | Quitar favorito |

```json
// POST /favoritos/agregar
{ "id_producto": 3 }
```

---

## Flujo típico de compra

1. `POST /usuarios/registro` → crear cuenta
2. `POST /usuarios/login` → obtener token
3. `GET /productos` → ver catálogo
4. `POST /carrito/agregar` → sumar productos
5. `POST /compras/finalizar` → comprar (devuelve `id_compra`)
6. `POST /tickets/generar/{id_compra}` → generar el PDF

---

## CORS

`public/index.php` solo acepta pedidos desde `http://localhost:4200` (Angular). Si el frontend corre en otra dirección, cambiá el header `Access-Control-Allow-Origin`.

---

## Notas

- La clave del JWT está escrita en `utils/Jwt.php`. En un proyecto real conviene moverla a un archivo `.env`.
- Las credenciales de la base de datos están en `config/Bd.php`.
- Todas las respuestas son JSON. Si la ruta no existe, se devuelve `404` con `{ "error": "Ruta no válida" }`.
