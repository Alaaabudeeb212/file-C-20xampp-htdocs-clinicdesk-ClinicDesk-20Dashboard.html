<?php
// الاتصال بقاعدة البيانات
$conn = new mysqli("localhost", "root", "", "clinicdesk_db");
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}
$conn->set_charset("utf8");
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>ClinicDesk Dashboard</title>
    <link rel="stylesheet" href="style.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        /* الأساسيات */
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background: #f4f4f4;
            color: #333;
        }
        header {
            background: #3498db;
            color: #fff;
            padding: 15px;
            text-align: right;
        }
        header button {
            background: #fff;
            color: #3498db;
            border: none;
            padding: 10px 15px;
            cursor: pointer;
            font-weight: bold;
            border-radius: 5px;
        }
        header button:hover {
            background: #2980b9;
            color: #fff;
        }

        /* Counters */
        .stats-container {
            display: flex;
            justify-content: space-around;
            margin: 20px;
        }
        .stat-box {
            background: #fff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            text-align: center;
            width: 20%;
        }
        .stat-box h3 {
            margin-bottom: 10px;
            color: #3498db;
        }
        .count-number {
            font-size: 28px;
            font-weight: bold;
            color: #2c3e50;
        }

        /* الجداول */
        .table-box {
            margin: 20px;
            background: #fff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .table-box h2 {
            margin-bottom: 15px;
            color: #3498db;
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        table th, table td {
            padding: 10px;
            border: 1px solid #ddd;
            text-align: center;
        }
        table th {
            background: #3498db;
            color: #fff;
        }

        /* المخططات */
        .chart-box {
            margin: 20px;
            background: #fff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .chart-box h2 {
            margin-bottom: 15px;
            color: #3498db;
        }

        /* الوضع الليلي */
        body.dark-mode {
            background: #1e1e1e;
            color: #f4f4f4;
        }
        .dark-mode .stat-box,
        .dark-mode .table-box,
        .dark-mode .chart-box {
            background: #2c2c2c;
            color: #f4f4f4;
        }
        .dark-mode table th {
            background: #555;
        }
        .dark-mode header {
            background: #222;
        }
        .dark-mode header button {
            background: #444;
            color: #fff;
        }
    </style>
</head>
<body>
    <!-- زر Dark Mode -->
    <header>
        <button onclick="toggleDarkMode()">🌙 Toggle Dark Mode</button>
    </header>
    <!-- Counters -->
    <div class="stats-container">
        <div class="stat-box">
            <h3>Doctors</h3>
            <p id="doctorsCount" class="count-number"></p>
        </div>
        <div class="stat-box">
            <h3>Patients</h3>
            <p id="patientsCount" class="count-number"></p>
        </div>
        <div class="stat-box">
            <h3>Appointments</h3>
            <p id="appointmentsCount" class="count-number"></p>
        </div>
        <div class="stat-box">
            <h3>Prescriptions</h3>
            <p id="prescriptionsCount" class="count-number"></p>
        </div>
    </div>

    <style>
        /* تنسيقات إضافية للـ Counters */
        .stats-container {
            display: flex;
            justify-content: space-evenly;
            align-items: center;
            margin: 30px auto;
            width: 90%;
        }
        .stat-box {
            flex: 1;
            margin: 10px;
            background: #ffffff;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            transition: transform 0.3s ease;
        }
        .stat-box:hover {
            transform: translateY(-5px);
        }
        .stat-box h3 {
            font-size: 20px;
            margin-bottom: 15px;
            color: #3498db;
        }
        .count-number {
            font-size: 36px;
            font-weight: bold;
            color: #2c3e50;
        }
        /* الوضع الليلي للـ Counters */
        body.dark-mode .stat-box {
            background: #2c2c2c;
            color: #f4f4f4;
        }
        body.dark-mode .stat-box h3 {
            color: #1abc9c;
        }
        body.dark-mode .count-number {
            color: #f39c12;
        }
    </style>

    <script>
    // سكربت Animation للأرقام
    function animateCounter(id, target) {
        let count = 0;
        const speed = 20; // سرعة الحركة
        const step = Math.ceil(target / 100); // مقدار الزيادة كل مرة
        const counter = document.getElementById(id);
        const interval = setInterval(() => {
            count += step;
            if (count >= target) {
                count = target;
                clearInterval(interval);
            }
            counter.innerText = count;
        }, speed);
    }

    // تشغيل الـ Counters عند تحميل الصفحة
    window.onload = () => {
        animateCounter("doctorsCount", <?php echo $conn->query("SELECT COUNT(*) AS total FROM doctors")->fetch_assoc()['total']; ?>);
        animateCounter("patientsCount", <?php echo $conn->query("SELECT COUNT(*) AS total FROM patients")->fetch_assoc()['total']; ?>);
        animateCounter("appointmentsCount", <?php echo $conn->query("SELECT COUNT(*) AS total FROM appointments")->fetch_assoc()['total']; ?>);
        animateCounter("prescriptionsCount", <?php echo $conn->query("SELECT COUNT(*) AS total FROM prescriptions")->fetch_assoc()['total']; ?>);
    };
    </script>
    <!-- جدول الملخص الشهري -->
    <div class="table-box">
        <h2>Monthly Doctor-Patient Summary</h2>
        <table border="1">
            <tr>
                <th>Month</th>
                <th>Doctor</th>
                <th>Patient</th>
                <th>Total Prescriptions</th>
            </tr>
            <?php
            $result = $conn->query("SELECT * FROM monthly_doctor_patient_summary");
            while($row = $result->fetch_assoc()) {
                echo "<tr>
                        <td>{$row['month']}</td>
                        <td>{$row['doctor_name']}</td>
                        <td>{$row['patient_name']}</td>
                        <td>{$row['total_prescriptions']}</td>
                      </tr>";
            }
            ?>
        </table>
    </div>

    <style>
        /* تنسيقات إضافية للجداول */
        .table-box {
            margin: 30px auto;
            width: 95%;
            background: #ffffff;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .table-box h2 {
            margin-bottom: 20px;
            font-size: 22px;
            color: #3498db;
            text-align: center;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            font-size: 16px;
        }
        table th, table td {
            padding: 12px;
            border: 1px solid #ddd;
            text-align: center;
        }
        table th {
            background: #3498db;
            color: #fff;
            font-weight: bold;
        }
        table tr:nth-child(even) {
            background: #f9f9f9;
        }
        table tr:hover {
            background: #f1f1f1;
        }

        /* الوضع الليلي للجداول */
        body.dark-mode .table-box {
            background: #2c2c2c;
            color: #f4f4f4;
        }
        body.dark-mode table th {
            background: #555;
            color: #fff;
        }
        body.dark-mode table td {
            color: #f4f4f4;
        }
        body.dark-mode table tr:nth-child(even) {
            background: #3a3a3a;
        }
        body.dark-mode table tr:hover {
            background: #444;
        }
    </style>

    <!-- ملاحظات إضافية -->
    <div style="margin:20px; padding:15px; background:#ecf0f1; border-radius:8px;">
        <p style="font-size:16px; color:#2c3e50;">
            هذا الجدول يعرض ملخص شهري يوضح العلاقة بين الأطباء والمرضى وعدد الوصفات الطبية لكل شهر.
        </p>
        <p style="font-size:14px; color:#7f8c8d;">
            يمكنك استخدام هذا الجدول لمتابعة الأداء الشهري ومقارنة الأطباء والمرضى عبر الأشهر المختلفة.
        </p>
    </div>
    <!-- جدول أفضل 5 أطباء -->
    <div class="table-box highlight-table">
        <h2>Top 5 Doctors</h2>
        <table>
            <tr>
                <th>Doctor</th>
                <th>Total Prescriptions</th>
            </tr>
            <?php
            $resultTop = $conn->query("SELECT doctor_name, SUM(total_prescriptions) AS total 
                                       FROM monthly_doctor_patient_summary 
                                       GROUP BY doctor_name 
                                       ORDER BY total DESC 
                                       LIMIT 5");
            while($row = $resultTop->fetch_assoc()) {
                echo "<tr>
                        <td>{$row['doctor_name']}</td>
                        <td>{$row['total']}</td>
                      </tr>";
            }
            ?>
        </table>
    </div>

    <style>
        /* تنسيقات إضافية لجدول أفضل 5 أطباء */
        .highlight-table {
            margin: 30px auto;
            width: 80%;
            background: #ffffff;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .highlight-table h2 {
            margin-bottom: 20px;
            font-size: 22px;
            color: #e67e22;
            text-align: center;
        }
        .highlight-table table {
            width: 100%;
            border-collapse: collapse;
            font-size: 16px;
        }
        .highlight-table th, .highlight-table td {
            padding: 12px;
            border: 1px solid #ddd;
            text-align: center;
        }
        .highlight-table th {
            background: #e67e22;
            color: #fff;
            font-weight: bold;
        }
        .highlight-table tr:nth-child(even) {
            background: #f9f9f9;
        }
        .highlight-table tr:hover {
            background: #f1f1f1;
        }

        /* الوضع الليلي لجدول أفضل 5 أطباء */
        body.dark-mode .highlight-table {
            background: #2c2c2c;
            color: #f4f4f4;
        }
        body.dark-mode .highlight-table th {
            background: #8e44ad;
            color: #fff;
        }
        body.dark-mode .highlight-table td {
            color: #f4f4f4;
        }
        body.dark-mode .highlight-table tr:nth-child(even) {
            background: #3a3a3a;
        }
        body.dark-mode .highlight-table tr:hover {
            background: #444;
        }
    </style>

    <!-- ملاحظات إضافية -->
    <div style="margin:20px; padding:15px; background:#fef5e7; border-radius:8px; border:1px solid #e67e22;">
        <p style="font-size:16px; color:#2c3e50;">
            هذا الجدول يعرض أفضل خمسة أطباء بناءً على عدد الوصفات الطبية التي قاموا بكتابتها.
        </p>
        <p style="font-size:14px; color:#7f8c8d;">
            يساعد هذا الجدول في تحديد الأطباء الأكثر نشاطًا ومتابعة أدائهم بشكل دوري.
        </p>
        <p style="font-size:14px; color:#7f8c8d;">
            يمكن استخدام هذه البيانات لاتخاذ قرارات إدارية مثل توزيع المهام أو تقييم الأداء.
        </p>
    </div>
    <!-- مخطط المواعيد -->
    <div class="chart-box">
        <h2>Appointments per Month</h2>
        <canvas id="appointmentsPerMonthChart"></canvas>
        <p id="appointmentsSummary" style="text-align:center; color:#3498db; font-weight:bold;"></p>
    </div>

    <!-- مخطط الوصفات الشهرية (Bar Chart) -->
    <div class="chart-box">
        <h2>Prescriptions per Month (Bar Chart)</h2>
        <canvas id="barChart"></canvas>
        <p id="barSummary" style="text-align:center; color:#1abc9c; font-weight:bold;"></p>
    </div>

    <style>
        /* تنسيقات إضافية للمخططات */
        .chart-box {
            margin: 30px auto;
            width: 90%;
            background: #ffffff;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .chart-box h2 {
            margin-bottom: 20px;
            font-size: 22px;
            color: #3498db;
            text-align: center;
        }
        canvas {
            width: 100% !important;
            height: 400px !important;
        }

        /* الوضع الليلي للمخططات */
        body.dark-mode .chart-box {
            background: #2c2c2c;
            color: #f4f4f4;
        }
        body.dark-mode .chart-box h2 {
            color: #1abc9c;
        }
    </style>

    <script>
    // مخطط المواعيد
    const ctxMonth = document.getElementById('appointmentsPerMonthChart').getContext('2d');
    const appointmentsData = [12, 19, 3, 5, 2, 3]; // بيانات تجريبية
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'];
    new Chart(ctxMonth, {
        type: 'bar',
        data: {
            labels: months,
            datasets: [{
                label: 'Appointments',
                data: appointmentsData,
                backgroundColor: '#3498db'
            }]
        },
        options: {
            responsive: true,
            plugins: {
                legend: { display: false }
            }
        }
    });
    const maxAppointments = Math.max(...appointmentsData);
    const maxIndexAppointments = appointmentsData.indexOf(maxAppointments);
    document.getElementById('appointmentsSummary').innerText =
        `أكثر شهر للمواعيد هو ${months[maxIndexAppointments]} بعدد ${maxAppointments} موعد`;

    // مخطط Bar Chart للوصفات الشهرية
    const ctxBar = document.getElementById('barChart').getContext('2d');
    const monthsBar = [<?php
      $months = [];
      $totals = [];
      $result2 = $conn->query("SELECT month, SUM(total_prescriptions) AS total 
                               FROM monthly_doctor_patient_summary 
                               GROUP BY month");
      while($row = $result2->fetch_assoc()) {
        $months[] = "'".$row['month']."'";
        $totals[] = $row['total'];
      }
      echo implode(",", $months);
    ?>];
    const totalsBar = [<?= implode(",", $totals) ?>];

    new Chart(ctxBar, {
      type: 'bar',
      data: {
        labels: monthsBar,
        datasets: [{
          label: 'Prescriptions per Month',
          data: totalsBar,
          backgroundColor: 'rgba(75, 192, 192, 0.5)'
        }]
      },
      options: {
        responsive: true,
        plugins: {
            legend: { display: false }
        }
      }
    });

    // ملخص نصي تحت المخطط
    const maxBar = Math.max(...totalsBar);
    const maxIndexBar = totalsBar.indexOf(maxBar);
    document.getElementById('barSummary').innerText =
      `أكثر شهر للوصفات هو ${monthsBar[maxIndexBar]} بعدد ${maxBar} وصفة`;
    </script>

    <!-- ملاحظات إضافية -->
    <div style="margin:20px; padding:15px; background:#eafaf1; border-radius:8px; border:1px solid #1abc9c;">
        <p style="font-size:16px; color:#2c3e50;">
            المخطط الأول يعرض عدد المواعيد لكل شهر، مما يساعد على متابعة ضغط العمل الشهري.
        </p>
        <p style="font-size:14px; color:#7f8c8d;">
            المخطط الثاني يعرض عدد الوصفات الطبية لكل شهر، مما يساعد على تقييم النشاط الطبي عبر السنة.
        </p>
    </div>
    <!-- مخطط مساهمة الأطباء (Pie Chart) -->
    <div class="chart-box">
        <h2>Doctors Contribution (Pie Chart)</h2>
        <canvas id="pieChart"></canvas>
        <p id="pieSummary" style="text-align:center; color:#e74c3c; font-weight:bold;"></p>
    </div>

    <!-- مخطط الوصفات اليومية (Line Chart) -->
    <div class="chart-box">
        <h2>Daily Prescriptions (Line Chart)</h2>
        <canvas id="lineChart"></canvas>
        <p id="lineSummary" style="text-align:center; color:#9b59b6; font-weight:bold;"></p>
    </div>

    <style>
        .chart-box {
            margin: 30px auto;
            width: 90%;
            background: #ffffff;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .chart-box h2 {
            margin-bottom: 20px;
            font-size: 22px;
            text-align: center;
        }
        canvas {
            width: 100% !important;
            height: 400px !important;
        }
        body.dark-mode .chart-box {
            background: #2c2c2c;
            color: #f4f4f4;
        }
        body.dark-mode .chart-box h2 {
            color: #1abc9c;
        }
    </style>

    <script>
    // بيانات تجريبية للأطباء (Pie Chart)
    const doctorsPie = ['Dr. Ali','Dr. Sara','Dr. Omar','Dr. Lina','Dr. Ahmed'];
    const totalsPie = [15,20,10,8,12];

    const ctxPie = document.getElementById('pieChart').getContext('2d');
    new Chart(ctxPie, {
      type: 'pie',
      data: {
        labels: doctorsPie,
        datasets: [{
          data: totalsPie,
          backgroundColor: ['#3498db','#1abc9c','#f39c12','#e74c3c','#9b59b6']
        }]
      },
      options: {
        responsive: true,
        plugins: {
            legend: { position: 'bottom' }
        }
      }
    });

    // ملخص نصي للمخطط الدائري
    const maxPie = Math.max(...totalsPie);
    const maxIndexPie = totalsPie.indexOf(maxPie);
    document.getElementById('pieSummary').innerText =
      `أكثر طبيب مساهمة هو ${doctorsPie[maxIndexPie]} بعدد ${maxPie} وصفة`;

    // بيانات تجريبية للوصفات اليومية (Line Chart)
    const daysLine = ['2026-06-01','2026-06-02','2026-06-03','2026-06-04','2026-06-05'];
    const totalsLine = [5,8,12,7,10];

    const ctxLine = document.getElementById('lineChart').getContext('2d');
    new Chart(ctxLine, {
      type: 'line',
      data: {
        labels: daysLine,
        datasets: [{
          label: 'Daily Prescriptions',
          data: totalsLine,
          borderColor: '#9b59b6',
          fill: false,
          tension: 0.3
        }]
      },
      options: {
        responsive: true,
        plugins: {
            legend: { display: false }
        }
      }
    });

    // ملخص نصي للمخطط الخطي
    const maxLine = Math.max(...totalsLine);
    const maxIndexLine = totalsLine.indexOf(maxLine);
    document.getElementById('lineSummary').innerText =
      `أعلى يوم للوصفات هو ${daysLine[maxIndexLine]} بعدد ${maxLine} وصفة`;
    </script>

    <!-- ملاحظات إضافية -->
    <div style="margin:20px; padding:15px; background:#fef5e7; border-radius:8px; border:1px solid #e67e22;">
        <p style="font-size:16px; color:#2c3e50;">
            المخطط الدائري يعرض نسبة مساهمة كل طبيب في كتابة الوصفات الطبية.
        </p>
        <p style="font-size:14px; color:#7f8c8d;">
            المخطط الخطي يعرض عدد الوصفات اليومية، مما يساعد على متابعة النشاط الطبي بشكل يومي.
        </p>
    </div>
    <script>
    // Dark Mode
    function toggleDarkMode() {
        document.body.classList.toggle("dark-mode");
    }

    // Animation Counters
    function animateCounter(id, target) {
        let count = 0;
        const speed = 20; // سرعة الحركة
        const step = Math.ceil(target / 100); // مقدار الزيادة كل مرة
        const counter = document.getElementById(id);
        const interval = setInterval(() => {
            count += step;
            if (count >= target) {
                count = target;
                clearInterval(interval);
            }
            counter.innerText = count;
        }, speed);
    }

    // تشغيل الـ Counters عند تحميل الصفحة
    window.onload = () => {
        animateCounter("doctorsCount", <?php echo $conn->query("SELECT COUNT(*) AS total FROM doctors")->fetch_assoc()['total']; ?>);
        animateCounter("patientsCount", <?php echo $conn->query("SELECT COUNT(*) AS total FROM patients")->fetch_assoc()['total']; ?>);
        animateCounter("appointmentsCount", <?php echo $conn->query("SELECT COUNT(*) AS total FROM appointments")->fetch_assoc()['total']; ?>);
        animateCounter("prescriptionsCount", <?php echo $conn->query("SELECT COUNT(*) AS total FROM prescriptions")->fetch_assoc()['total']; ?>);
    };

    // -----------------------------
    // مخطط المواعيد (Appointments per Month)
    // -----------------------------
    const ctxMonth = document.getElementById('appointmentsPerMonthChart').getContext('2d');
    const appointmentsData = [12, 19, 3, 5, 2, 3]; // بيانات تجريبية
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'];
    new Chart(ctxMonth, {
        type: 'bar',
        data: {
            labels: months,
            datasets: [{
                label: 'Appointments',
                data: appointmentsData,
                backgroundColor: '#3498db'
            }]
        },
        options: {
            responsive: true,
            plugins: {
                legend: { display: false }
            }
        }
    });
    const maxAppointments = Math.max(...appointmentsData);
    const maxIndexAppointments = appointmentsData.indexOf(maxAppointments);
    document.getElementById('appointmentsSummary').innerText =
        `أكثر شهر للمواعيد هو ${months[maxIndexAppointments]} بعدد ${maxAppointments} موعد`;

    // -----------------------------
    // مخطط Bar Chart للوصفات الشهرية
    // -----------------------------
    const ctxBar = document.getElementById('barChart').getContext('2d');
    const monthsBar = ['Jan','Feb','Mar','Apr','May','Jun'];
    const totalsBar = [15,20,10,25,30,18];

    new Chart(ctxBar, {
      type: 'bar',
      data: {
        labels: monthsBar,
        datasets: [{
          label: 'Prescriptions per Month',
          data: totalsBar,
          backgroundColor: 'rgba(75, 192, 192, 0.5)'
        }]
      },
      options: {
        responsive: true,
        plugins: {
            legend: { display: false }
        }
      }
    });

    const maxBar = Math.max(...totalsBar);
    const maxIndexBar = totalsBar.indexOf(maxBar);
    document.getElementById('barSummary').innerText =
      `أكثر شهر للوصفات هو ${monthsBar[maxIndexBar]} بعدد ${maxBar} وصفة`;

    // -----------------------------
    // مخطط Pie Chart لمساهمة الأطباء
    // -----------------------------
    const ctxPie = document.getElementById('pieChart').getContext('2d');
    const doctorsPie = ['Dr. Ali','Dr. Sara','Dr. Omar','Dr. Lina','Dr. Ahmed'];
    const totalsPie = [15,20,10,8,12];

    new Chart(ctxPie, {
      type: 'pie',
      data: {
        labels: doctorsPie,
        datasets: [{
          data: totalsPie,
          backgroundColor: ['#3498db','#1abc9c','#f39c12','#e74c3c','#9b59b6']
        }]
      },
      options: {
        responsive: true,
        plugins: {
            legend: { position: 'bottom' }
        }
      }
    });

    const maxPie = Math.max(...totalsPie);
    const maxIndexPie = totalsPie.indexOf(maxPie);
    document.getElementById('pieSummary').innerText =
      `أكثر طبيب مساهمة هو ${doctorsPie[maxIndexPie]} بعدد ${maxPie} وصفة`;

    // -----------------------------
    // مخطط Line Chart للوصفات اليومية
    // -----------------------------
    const ctxLine = document.getElementById('lineChart').getContext('2d');
    const daysLine = ['2026-06-01','2026-06-02','2026-06-03','2026-06-04','2026-06-05'];
    const totalsLine = [5,8,12,7,10];

    new Chart(ctxLine, {
      type: 'line',
      data: {
        labels: daysLine,
        datasets: [{
          label: 'Daily Prescriptions',
          data: totalsLine,
          borderColor: '#9b59b6',
          fill: false,
          tension: 0.3
        }]
      },
      options: {
        responsive: true,
        plugins: {
            legend: { display: false }
        }
      }
    });

    const maxLine = Math.max(...totalsLine);
    const maxIndexLine = totalsLine.indexOf(maxLine);
    document.getElementById('lineSummary').innerText =
      `أعلى يوم للوصفات هو ${daysLine[maxIndexLine]} بعدد ${maxLine} وصفة`;
    </script>
</body>
</html>
