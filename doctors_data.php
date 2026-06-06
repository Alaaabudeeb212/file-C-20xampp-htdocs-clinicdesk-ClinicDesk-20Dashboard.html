<?php
include 'db_connect.php';

$data = [];
$result = mysqli_query($conn, "
    SELECT doctor_name, SUM(total_prescriptions) AS total
    FROM monthly_doctor_patient_summary
    GROUP BY doctor_name
");

$maxDoctor = null;
$maxTotal = 0;

while ($row = mysqli_fetch_assoc($result)) {
    $data[] = $row;
    if ($row['total'] > $maxTotal) {
        $maxTotal = $row['total'];
        $maxDoctor = $row['doctor_name'];
    }
}

header('Content-Type: application/json');
echo json_encode([
    "data" => $data,
    "summary" => "أكثر طبيب مساهمة هو $maxDoctor بعدد $maxTotal وصفة"
]);

$conn->close();
?>
