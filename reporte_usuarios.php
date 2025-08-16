<?php
require('fpdf/fpdf.php');

// Conexión a la base de datos
$pdo = new PDO('mysql:host=localhost;dbname=biblioteca1', 'root', '');
$pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

// Consulta de usuarios
$stmt = $pdo->query('SELECT id, name, email, type FROM users');

class PDF extends FPDF {
    function Header() {
        $this->SetFont('Arial','B',16);
        $this->Cell(0,10,'Reporte de Usuarios',0,1,'C');
        $this->SetFont('Arial','',12);
        $this->Cell(0,10,'Fecha: '.date('d/m/Y'),0,1,'C');
        $this->Ln(5);
    }
    function Footer() {
        $this->SetY(-15);
        $this->SetFont('Arial','I',8);
        $this->Cell(0,10,'Pagina '.$this->PageNo().'/{nb}',0,0,'C');
    }
}

$pdf = new PDF();
$pdf->AliasNbPages();
$pdf->AddPage();
$pdf->SetFont('Arial','B',12);
$pdf->Cell(20,10,'ID',1);
$pdf->Cell(60,10,'Nombre',1);
$pdf->Cell(70,10,'Email',1);
$pdf->Cell(30,10,'Rol',1);
$pdf->Ln();

$pdf->SetFont('Arial','',12);
while($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
   $pdf->Cell(20,10,$row['id'],1);
    $pdf->Cell(60,10,$row['name'],1);
    $pdf->Cell(70,10,$row['email'],1);
    $pdf->Cell(30,10,$row['type'],1);
    $pdf->Ln();
}

$pdf->Output('I', 'reporte_usuarios.pdf');
?>
