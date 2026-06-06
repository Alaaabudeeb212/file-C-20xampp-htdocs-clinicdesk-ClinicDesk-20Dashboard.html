<?php
include 'db_connect.php';

// استعلام لجلب عدد الوصفات لكل يوم
$result = mysqli_query($conn, "
    SELECT DATE(created_at) AS day, COUNT(*) AS total
    FROM prescriptions
    GROUP BY day
    ORDER BY day
");

$data = [];
$maxDay = null;
$maxTotal = 0;

// تجهيز البيانات + تحديد أعلى يوم
while ($row = mysqli_fetch_assoc($result)) {
    $data[] = [
        "day" => $row['day'],
        "total" => (int)$row['total']
    ];
    if ($row['total'] > $maxTotal) {
        $maxTotal = $row['total'];
        $maxDay = $row['day'];
    }
}

// إخراج البيانات بصيغة JSON مع ملخص
header('Content-Type: application/json');
echo json_encode([
    "data" => $data,
    "summary" => "أعلى يوم للوصفات كان $maxDay بعدد $maxTotal وصفة"
]);

$conn->close();
?>



