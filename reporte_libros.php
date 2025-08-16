<?php
require('fpdf/fpdf.php');

// Conexión a la base de datos
$pdo = new PDO('mysql:host=localhost;dbname=biblioteca1', 'root', '');
$pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

// Consulta de libros con todos los campos
$stmt = $pdo->query('SELECT id, code, isbn, title, publisher_id, edition, publication_year, category_id, total_copies, location, status, created_at, updated_at FROM books');

class PDF extends FPDF {
    function Header() {
        $this->SetFont('Arial','B',14);
        $this->Cell(0,10,'Reporte de Libros',0,1,'C');
        $this->SetFont('Arial','',10);
        $this->Cell(0,10,'Fecha: '.date('d/m/Y'),0,1,'C');
        $this->Ln(5);
    }
    function Footer() {
        $this->SetY(-15);
        $this->SetFont('Arial','I',8);
        $this->Cell(0,10,'Pagina '.$this->PageNo().'/{nb}',0,0,'C');
    }
}

// Función para convertir status a texto
function statusTexto($status) {
    switch($status) {
        case 0: return 'Disponible';
        case 1: return 'Prestado';
        case 2: return 'Reservado';
        case 3: return 'Mantenimiento';
        default: return 'Desconocido';
    }
}

$pdf = new PDF('L', 'mm', 'A4'); // L = horizontal, más espacio para columnas
$pdf->AliasNbPages();
$pdf->AddPage();
$pdf->SetFont('Arial','B',8);

// Encabezados
$headers = ['ID', 'Código', 'ISBN', 'Título', 'Editorial', 'Edición', 'Año Pub.', 'Categoría', 'Copias', 'Ubicación', 'Estado', 'Creado', 'Actualizado'];
$widths = [10, 20, 25, 40, 20, 15, 20, 20, 15, 25, 25, 25, 25];

for($i=0; $i<count($headers); $i++) {
    $pdf->Cell($widths[$i], 7, $headers[$i], 1);
}
$pdf->Ln();

// Datos
$pdf->SetFont('Arial','',8);
while($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
    $pdf->Cell($widths[0], 6, $row['id'], 1);
    $pdf->Cell($widths[1], 6, $row['code'], 1);
    $pdf->Cell($widths[2], 6, $row['isbn'], 1);
    $pdf->Cell($widths[3], 6, $row['title'], 1);
    $pdf->Cell($widths[4], 6, $row['publisher_id'], 1);
    $pdf->Cell($widths[5], 6, $row['edition'], 1);
    $pdf->Cell($widths[6], 6, $row['publication_year'], 1);
    $pdf->Cell($widths[7], 6, $row['category_id'], 1);
    $pdf->Cell($widths[8], 6, $row['total_copies'], 1);
    $pdf->Cell($widths[9], 6, $row['location'], 1);
    $pdf->Cell($widths[10], 6, statusTexto($row['status']), 1);
    $pdf->Cell($widths[11], 6, $row['created_at'], 1);
    $pdf->Cell($widths[12], 6, $row['updated_at'], 1);
    $pdf->Ln();
}

$pdf->Output('I', 'reporte_libros.pdf');
?>
