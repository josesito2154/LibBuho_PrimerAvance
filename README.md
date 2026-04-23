<<<<<<< HEAD
# LibBuho

Avance 1:
Sistema académico de autenticación de usuarios desarrollado con Java, Maven, Apache Tomcat y MySQL.

## Requisitos Previos

- Java 17 o superior
- Apache Tomcat 10.1 o superior
- MySQL 8.0 o superior
- Maven 3.8.1 o superior
- Apache NetBeans (recomendado)
- mysql-connector-j 9.6.0 (ya incluido en pom.xml)

## Instalación

### 1. Crear la Base de Datos

Ejecuta manualmente en MySQL Workbench las siguientes líneas de comando:

```sql
CREATE DATABASE IF NOT EXISTS libbuho;

USE libbuho;

CREATE TABLE IF NOT EXISTS usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    sexo VARCHAR(20) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    correo VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE UNIQUE INDEX idx_correo ON usuarios(correo);
```

### 2. Configurar Credenciales de Base de Datos

Edita el archivo `src/main/java/pe/edu/utp/dwi/libbuho/util/ConexionBD.java`:

```java
private static final String URL = "jdbc:mysql://localhost:3306/libbuho";
private static final String USUARIO = "root";        // Tu usuario MySQL
private static final String CONTRASEÑA = "";         // Tu contraseña MySQL
```

### 3. Desplegar en Tomcat

- Abre el proyecto en NetBeans
- Click derecho en el proyecto → Run (o F6)

## Estructura del Proyecto

```
LibBuho/
├── src/main/
│   ├── java/pe/edu/utp/dwi/libbuho/
│   │   ├── model/
│   │   │   └── Usuario.java
│   │   ├── dao/
│   │   │   └── UsuarioDAO.java
│   │   ├── util/
│   │   │   └── ConexionBD.java
│   │   └── servlet/
│   │       ├── LoginServlet.java
│   │       └── RegisterServlet.java
│   ├── resources/
│   │   └── META-INF/persistence.xml
│   └── webapp/
│       ├── css/
│       │   └── styles.css
│       ├── jsp/
│       │   ├── header.jsp
│       │   ├── login.jsp
│       │   └── registro.jsp
│       ├── index.jsp
│       └── WEB-INF/
│           └── web.xml
├── pom.xml
└── database.sql
```

## Rutas de Acceso

Una vez desplegado en Tomcat (contexto: LibBuho-1.0):

- **Login**: `http://localhost:8080/LibBuho-1.0/account/login`
- **Registro**: `http://localhost:8080/LibBuho-1.0/account/create`
- **Inicio**: `http://localhost:8080/LibBuho-1.0/`

## Funcionalidades

### Componentes

**Header Global (header.jsp)**
- Logo "LibBuho"
- Barra de búsqueda (visual)
- Icono de carrito (visual)
- Icono de usuario (enlace a login)

**Página de Login (login.jsp)**
- Formulario con correo y contraseña
- Validación de credenciales
- Mensaje de éxito/error
- Enlace a registro

**Página de Registro (registro.jsp)**
- Información personal: nombre, apellido, fecha nacimiento, sexo, teléfono
- Información de login: correo, contraseña, confirmar contraseña
- Validación de campos obligatorios
- Validación de coincidencia de contraseñas
- Validación de correo único
- Mensaje de éxito/error

### Servlets

**LoginServlet** (`/account/login`)
- GET: Muestra formulario de login
- POST: Valida credenciales contra BD

**RegisterServlet** (`/account/create`)
- GET: Muestra formulario de registro
- POST: Registra nuevo usuario en BD

## Notas Académicas

- No incluye encriptación de contraseñas (requisito académico)
- No implementa sesiones complejas
- No usa frameworks (Spring, Hibernate)
- JDBC puro para operaciones básicas
- Validaciones básicas en servidor
- Estructura de capas clara para aprendizaje

## Troubleshooting

### Error: "Unable to load driver"
Verifica que mysql-connector-j 9.6.0 esté en el classpath (incluido en pom.xml)

### Error: "Access denied for user 'root'@'localhost'"
Revisa las credenciales en ConexionBD.java

### Error: "Database 'libbuho' doesn't exist"
Ejecuta el script database.sql

### Error: "Duplicate entry for key 'idx_correo'"
El correo ya está registrado. Usa uno diferente.

## Autor

Equipo 8
=======
# LibBuho_PrimerAvance
>>>>>>> 9e69ae476a7d830da90d1feba3365abbdf0f1425
