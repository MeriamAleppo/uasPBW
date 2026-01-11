<?php
//memulai session atau melanjutkan session yang sudah ada
session_start();

//menyertakan code dari file koneksi
include "koneksi.php";

if ($_SERVER["REQUEST_METHOD"] == "POST") {
  $username = $_POST['user'];
  
  //menggunakan fungsi enkripsi md5 supaya sama dengan password  yang tersimpan di database
  $password = md5($_POST['pass']);

	//prepared statement
  $stmt = $conn->prepare("SELECT username 
                          FROM user 
                          WHERE username=? AND password=?");

	//parameter binding 
  $stmt->bind_param("ss", $username, $password);//username string dan password string
  
  //database executes the statement
  $stmt->execute();
  
  //menampung hasil eksekusi
  $hasil = $stmt->get_result();
  
  //mengambil baris dari hasil sebagai array asosiatif
  $row = $hasil->fetch_array(MYSQLI_ASSOC);

  //check apakah ada baris hasil data user yang cocok
  if (!empty($row)) {
    //jika ada, simpan variable username pada session
    $_SESSION['username'] = $row['username'];
//check jika sudah ada user yang login arahkan ke halaman admin
if (isset($_SESSION['username'])) { 
	header("location:admin.php"); 
}
    //mengalihkan ke halaman admin
    header("location:admin.php");
  } else {
	  //jika tidak ada (gagal), alihkan kembali ke halaman login
    header("location:login.php");
  }

	//menutup koneksi database
  $stmt->close();
  $conn->close();
} else {
?>

<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Login | My Daily Journal</title>
  <link rel="icon" href="img/logo.webp" type="image/webp" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:ital,wght@0,100;0,200;0,300;0,400;0,500;0,600;0,700;0,800;0,900;1,100;1,200;1,300;1,400;1,500;1,600;1,700;1,800;1,900&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="style.css" />
</head>

<body class="login-page d-flex justify-content-center align-items-center">

  <div class="login-container">
    <!-- Theme toggle -->
    <div class="theme-toggle-login">
      <button id="tombolIreng" class="btn btn-dark me-2">
        <i class="bi bi-moon-fill"></i>
      </button>
      <button id="tombolPth" class="btn btn-light border">
        <i class="bi bi-sun-fill"></i>
      </button>
    </div>

    <div class="login-card card shadow-lg border-0 rounded-4 p-4">
      <div class="text-center mb-3">
        <div class="login-icon-wrapper">
          <i class="bi bi-person-circle display-1 login-icon"></i>
        </div>
        <h4 class="mt-3 fw-bold login-title">My Daily Journal</h4>
        <p class="text-muted login-subtitle">Silahkan login untuk melanjutkan</p>
      </div>
      <hr class="login-divider">

      <form action="" method="post">
        <div class="mb-3">
          <div class="input-group">
            <span class="input-group-text login-input-icon"><i class="bi bi-person-fill"></i></span>
            <input type="text" name="user" class="form-control form-control-lg login-input" placeholder="Username" required>
          </div>
        </div>
        <div class="mb-4">
          <div class="input-group">
            <span class="input-group-text login-input-icon"><i class="bi bi-lock-fill"></i></span>
            <input type="password" name="pass" class="form-control form-control-lg login-input" placeholder="Password" required>
          </div>
        </div>

        <button type="submit" class="btn login-btn w-100 rounded-4 py-2 fw-semibold">
          <i class="bi bi-box-arrow-in-right me-2"></i>Login
        </button>
      </form>

      <div class="text-center mt-4">
        <a href="index.php" class="login-back-link">
          <i class="bi bi-arrow-left me-1"></i>Kembali ke Halaman Utama
        </a>
      </div>
    </div>

    <div class="login-footer text-center mt-3">
      <small>Nayyara Rauf Ghani Al Khayri &copy; 2025</small>
    </div>
  </div>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
  <script>
    const tombolIreng = document.getElementById('tombolIreng');
    const tombolPth = document.getElementById('tombolPth');
    
    if (localStorage.getItem('theme') === 'dark') {
        document.body.classList.add('dark-mode');
    }
    
    tombolIreng.addEventListener('click', function() {
        document.body.classList.add('dark-mode');
        localStorage.setItem('theme', 'dark');
    });
    
    tombolPth.addEventListener('click', function() {
        document.body.classList.remove('dark-mode');
        localStorage.setItem('theme', 'light');
    });
  </script>
</body>
</html>
<?php
}
?>