<?php
include 'db_connect.php';

// استعلام لجلب الملخص الشهري
$result = mysqli_query($conn, "
    SELECT month, doctor_name, patient_name, total_prescriptions
    FROM monthly_doctor_patient_summary
    ORDER BY month, doctor_name
");

echo "<table border='1'>
        <tr>
            <th>Month</th>
            <th>Doctor</th>
            <th>Patient</th>
            <th>Total Prescriptions</th>
        </tr>";

while ($row = mysqli_fetch_assoc($result)) {
    echo "<tr>
            <td>{$row['month']}</td>
            <td>{$row['doctor_name']}</td>
            <td>{$row['patient_name']}</td>
            <td>{$row['total_prescriptions']}</td>
          </tr>";
}

echo "</table>";

$conn->close();
?>
