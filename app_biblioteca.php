<?php
// ======= CONEXIÓN BASE DE DATOS =======
$host = "localhost";
$user = "root"; 
$pass = "";
$db   = "biblioteca1";
$conn = new mysqli($host, $user, $pass, $db);
if ($conn->connect_error) { die("Error conexión: " . $conn->connect_error); }

// ======= CREAR TABLAS SI NO EXISTEN =======
$conn->query("CREATE TABLE IF NOT EXISTS usuarios(
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
)");
$conn->query("CREATE TABLE IF NOT EXISTS libros(
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    autor VARCHAR(100) NOT NULL,
    disponible BOOLEAN DEFAULT TRUE
)");
$conn->query("CREATE TABLE IF NOT EXISTS prestamos(
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT,
    libro_id INT,
    fecha_prestamo DATE,
    fecha_devolucion DATE,
    devuelto BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
    FOREIGN KEY (libro_id) REFERENCES libros(id)
)");

// ======= AGREGAR USUARIO =======
if (isset($_POST['agregar_usuario'])) {
    $nombre = $_POST['nombre'];
    $email = $_POST['email'];
    $conn->query("INSERT INTO usuarios(nombre,email) VALUES('$nombre','$email')");
}

// ======= AGREGAR LIBRO =======
if (isset($_POST['agregar_libro'])) {
    $titulo = $_POST['titulo'];
    $autor = $_POST['autor'];
    $conn->query("INSERT INTO libros(titulo,autor) VALUES('$titulo','$autor')");
}

// ======= REGISTRAR PRESTAMO =======
if (isset($_POST['guardar_prestamo'])) {
    $usuario = $_POST['usuario_id'];
    $libro = $_POST['libro_id'];
    $fprestamo = $_POST['fecha_prestamo'];
    $fdevolucion = $_POST['fecha_devolucion'];
    $conn->query("INSERT INTO prestamos(usuario_id,libro_id,fecha_prestamo,fecha_devolucion)
                  VALUES('$usuario','$libro','$fprestamo','$fdevolucion')");
    $conn->query("UPDATE libros SET disponible=0 WHERE id='$libro'");
}

// ======= DEVOLVER LIBRO =======
if (isset($_POST['devolver'])) {
    $idprestamo = $_POST['id_prestamo'];
    $conn->query("UPDATE prestamos SET devuelto=1 WHERE id='$idprestamo'");
    $libro = $conn->query("SELECT libro_id FROM prestamos WHERE id='$idprestamo'")->fetch_assoc()['libro_id'];
    $conn->query("UPDATE libros SET disponible=1 WHERE id='$libro'");
}
?>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Sistema Biblioteca</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      background: #f4f6f9;
      margin: 0;
      padding: 20px;
    }
    h1 {
      text-align: center;
      color: #2c3e50;
    }
    h2 {
      color: #34495e;
      margin-top: 30px;
    }
    form {
      background: #fff;
      padding: 15px;
      margin-bottom: 20px;
      border-radius: 8px;
      box-shadow: 0 2px 6px rgba(0,0,0,0.1);
      max-width: 500px;
    }
    input, select, button {
      margin: 5px 0;
      padding: 8px;
      width: 95%;
      border: 1px solid #ccc;
      border-radius: 4px;
    }
    button {
      background: #2980b9;
      color: white;
      cursor: pointer;
      border: none;
      transition: background 0.3s;
    }
    button:hover {
      background: #1c5985;
    }
    table {
      border-collapse: collapse;
      width: 100%;
      margin-top: 15px;
      background: #fff;
      box-shadow: 0 2px 6px rgba(0,0,0,0.1);
    }
    table th, table td {
      border: 1px solid #ddd;
      padding: 10px;
      text-align: center;
    }
    table th {
      background: #2980b9;
      color: white;
    }
    .container {
      display: flex;
      flex-wrap: wrap;
      gap: 20px;
      justify-content: center;
    }
    .box {
      flex: 1;
      min-width: 300px;
    }
  </style>
</head>
<body>
<h1>📚 Panel de Bibliotecario</h1>

<div class="container">

  <!-- FORMULARIO USUARIOS -->
  <div class="box">
    <h2>Registrar Usuario</h2>
    <form method="POST">
        <input type="text" name="nombre" placeholder="Nombre" required>
        <input type="email" name="email" placeholder="Correo" required>
        <button type="submit" name="agregar_usuario">Guardar Usuario</button>
    </form>
  </div>

  <!-- FORMULARIO LIBROS -->
  <div class="box">
    <h2>Agregar Libro</h2>
    <form method="POST">
        <input type="text" name="titulo" placeholder="Título" required>
        <input type="text" name="autor" placeholder="Autor" required>
        <button type="submit" name="agregar_libro">Guardar Libro</button>
    </form>
  </div>

  <!-- FORMULARIO PRESTAMO -->
  <div class="box">
    <h2>Registrar Préstamo</h2>
    <form method="POST">
        <select name="usuario_id" required>
            <option value="">Seleccione Usuario</option>
            <?php
            $usuarios = $conn->query("SELECT * FROM usuarios");
            while($u = $usuarios->fetch_assoc()){
                echo "<option value='".$u['id']."'>".$u['nombre']."</option>";
            }
            ?>
        </select>
        <select name="libro_id" required>
            <option value="">Seleccione Libro</option>
            <?php
            $libros = $conn->query("SELECT * FROM libros WHERE disponible=1");
            while($l = $libros->fetch_assoc()){
                echo "<option value='".$l['id']."'>".$l['titulo']." - ".$l['autor']."</option>";
            }
            ?>
        </select>
        <input type="date" name="fecha_prestamo" required>
        <input type="date" name="fecha_devolucion" required>
        <button type="submit" name="guardar_prestamo">Guardar Préstamo</button>
    </form>
  </div>
</div>

<!-- PRESTAMOS ACTIVOS -->
<h2>Préstamos Activos</h2>
<table>
  <tr><th>ID</th><th>Usuario</th><th>Libro</th><th>Préstamo</th><th>Devolución</th><th>Acción</th></tr>
  <?php
  $prestamos = $conn->query("SELECT p.id,u.nombre,l.titulo,p.fecha_prestamo,p.fecha_devolucion 
                              FROM prestamos p
                              JOIN usuarios u ON p.usuario_id=u.id
                              JOIN libros l ON p.libro_id=l.id
                              WHERE p.devuelto=0");
  while($p = $prestamos->fetch_assoc()){
      echo "<tr>
              <td>".$p['id']."</td>
              <td>".$p['nombre']."</td>
              <td>".$p['titulo']."</td>
              <td>".$p['fecha_prestamo']."</td>
              <td>".$p['fecha_devolucion']."</td>
              <td>
                <form method='POST'>
                  <input type='hidden' name='id_prestamo' value='".$p['id']."'>
                  <button type='submit' name='devolver'>Devolver</button>
                </form>
              </td>
            </tr>";
  }
  ?>
</table>

<!-- HISTORIAL -->
<h2>Historial de Préstamos</h2>
<table>
  <tr><th>ID</th><th>Usuario</th><th>Libro</th><th>Préstamo</th><th>Devolución</th><th>Estado</th></tr>
  <?php
  $historial = $conn->query("SELECT p.id,u.nombre,l.titulo,p.fecha_prestamo,p.fecha_devolucion,p.devuelto 
                              FROM prestamos p
                              JOIN usuarios u ON p.usuario_id=u.id
                              JOIN libros l ON p.libro_id=l.id");
  while($h = $historial->fetch_assoc()){
      echo "<tr>
              <td>".$h['id']."</td>
              <td>".$h['nombre']."</td>
              <td>".$h['titulo']."</td>
              <td>".$h['fecha_prestamo']."</td>
              <td>".$h['fecha_devolucion']."</td>
              <td>".($h['devuelto'] ? "✅ Devuelto" : "⏳ Pendiente")."</td>
            </tr>";
  }
  ?>
</table>

</body>
</html>


