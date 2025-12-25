<?php include 'konek.php'; ?>
<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
  <title>Halaman Login Pemohon</title>

  <link rel="stylesheet" href="main/vendors/mdi/css/materialdesignicons.min.css">
  <link rel="stylesheet" href="main/vendors/base/vendor.bundle.base.css">
  <link href="main/css/sweetalert.css" rel="stylesheet" type="text/css">
  <script src="main/js/sweetalert.min.js"></script>
  <link rel="stylesheet" href="main/css/style.css">

  <style>
    body {
      background-color: #d4edda;
    }

    .titleLogo {
      font-family: monospace;
      font-weight: bold;
    }

    .auth-form-light {
      transition: transform 0.3s ease, box-shadow 0.3s ease;
    }

    .auth-form-light:hover {
      transform: scale(1.05);
      box-shadow: 0px 10px 20px rgba(0, 0, 0, 0.5);
    }

    .auth-form-btn {
      transition: background-color 0.3s ease, transform 0.3s ease;
    }

    .auth-form-btn:hover {
      background-color: #0056b3 !important;
      transform: scale(1.02);
    }
  </style>
</head>

<body>
  <div class="container-scroller">
    <div class="container-fluid page-body-wrapper full-page-wrapper">
      <div class="content-wrapper d-flex align-items-center auth px-0">
        <div class="row w-100 mx-0">
          <div class="col-lg-4 mx-auto">
            <div class="auth-form-light text-left py-5 px-4 px-sm-5">
              <div class="brand-logo text-center">
                <img src="main/img/silandes-logo.png" alt="logo">
                <div class="titleLogo mt-5">SiLanDes</div>
              </div>
              <h6 class="text-center">LOGIN PEMOHON</h6>
              <form method="POST" class="pt-3">
                <div class="form-group">
                  <input type="text" name="nik" class="form-control form-control-xs text-bold" placeholder="NIK" oninput="javascript: if (this.value.length > this.maxLength) this.value = this.value.slice(0, this.maxLength);" maxlength="16" required autofocus>
                </div>
                <div class="form-group">
                  <input type="password" name="password" class="form-control form-control-xs" placeholder="Password." required>
                </div>
                <div class="mt-3">
                  <button type="submit" name="login" class="btn btn-block btn-primary btn-lg font-weight-medium auth-form-btn">
                    LOGIN
                  </button>
                </div>
                <br>
                <div class="mb-2">
                  <a class="btn btn-block btn-danger btn-lg font-weight-medium auth-form-btn" href="<?= $url_index; ?>">BATAL</a>
                </div>
                <div class="text-center mt-4 font-weight-light">
                  Belum punya akun? <a href="register.php" class="text-primary">Daftar disini</a>
                </div>
              </form>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>

  <?php
  if (isset($_POST['login'])) {
    $nik = $_POST['nik'];
    $password = $_POST['password'];

    $sql_login = "SELECT * FROM data_user WHERE nik='$nik' AND password='$password'";
    $query_login = mysqli_query($konek, $sql_login);
    $data_login = mysqli_fetch_array($query_login, MYSQLI_BOTH);
    $jumlah_login = mysqli_num_rows($query_login);

    if ($jumlah_login > 0) {
      session_start();
      $_SESSION['hak_akses'] = $data_login['hak_akses'];
      $_SESSION['nama'] = $data_login['nama'];
      $_SESSION['password'] = $data_login['password'];
      $_SESSION['nik'] = $data_login['nik'];

      echo "<script language='javascript'>swal('Selamat...', 'Login Berhasil!', 'success');</script>";
      echo '<meta http-equiv="refresh" content="3; url=demo1/main.php">';
    } else {
      echo "<script language='javascript'>swal('Gagal...', 'Login Gagal', 'error');</script>";
      echo '<meta http-equiv="refresh" content="3; url=login.php">';
    }
  }
  ?>

  <script src="main/vendors/base/vendor.bundle.base.js"></script>
  <script src="main/js/off-canvas.js"></script>
  <script src="main/js/hoverable-collapse.js"></script>
  <script src="main/js/template.js"></script>
  <script src="https://unpkg.com/sweetalert/dist/sweetalert.min.js"></script>
  <script src="http://code.jquery.com/jquery-3.0.0.min.js"></script>

</body>

</html>
