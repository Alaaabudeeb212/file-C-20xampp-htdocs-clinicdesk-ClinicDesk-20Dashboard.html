<?php
include 'db_connect.php';

// استعلام لجلب أفضل 5 أطباء حسب عدد الوصفات مع تجاهل الصفوف الفارغة
$result = mysqli_query($conn, "
    SELECT doctor_name, SUM(total_prescriptions) AS total
    FROM monthly_doctor_patient_summary
    WHERE doctor_name IS NOT NULL AND doctor_name <> ''
    GROUP BY doctor_name
    ORDER BY total DESC
    LIMIT 5
");

echo "<table border='1'>
        <tr>
            <th>Doctor</th>
            <th>Total Prescriptions</th>
        </tr>";

while ($row = mysqli_fetch_assoc($result)) {
    echo "<tr>
            <td>{$row['doctor_name']}</td>
            <td>{$row['total']}</td>
          </tr>";
}

echo "</table>";

$conn->close();
?>
