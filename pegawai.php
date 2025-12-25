<?php include 'konek.php'; ?>
<!DOCTYPE html>
<html lang="en">

<head>
 
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
  <title>Halaman Login Pegawai</title>
  
  <link rel="stylesheet" href="main/vendors/mdi/css/materialdesignicons.min.css">
  <link rel="stylesheet" href="main/vendors/base/vendor.bundle.base.css">
  <link href="main/css/sweetalert.css" rel="stylesheet" type="text/css">
  <script src="main/js/jquery-2.1.3.min.js"></script>
  <script src="main/js/sweetalert.min.js"></script>
  <script src="main/js/sweetalert-dev.js"></script>
  
  <link rel="stylesheet" href="main/css/style.css">

  <style>
    .titleLogo {
      font-family: monospace;
      font-weight: bold;
    }
    .auth-form-light {
      transition: transform 0.3s ease, box-shadow 0.3s ease;
    }
    .auth-form-light:hover {
      transform: scale(1.05);
      box-shadow: 0 8px 16px rgba(0, 0, 0, 0.5);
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
              <h6 class="text-center">LOGIN PEGAWAI</h6>
              <form method="POST" class="pt-3">
                <div class="form-group">
                  <select name="hak_akses" id="" class="form-control text-uppercase">
                    <option value="" selected="selected">Login sebagai</option>
                    <?php
                    $SQL = "SELECT DISTINCT hak_akses FROM data_user WHERE hak_akses IN ('Staf', 'Lurah')";
                    $QUERY = mysqli_query($konek, $SQL);
                    while ($data = mysqli_fetch_array($QUERY, MYSQLI_BOTH)) {
                        $hak_akses = $data['hak_akses'];
                    ?>
                    <option value="<?php echo $hak_akses; ?>"><?php echo $hak_akses; ?></option>
                    <?php
                    }
                    ?>
                  </select>
                </div>
                <div class="form-group">
                  <input type="password" name="password" class="form-control form-control-xs text-uppercase" placeholder="Password" required autofocus>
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
              </form>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>

  <?php
  if (isset($_POST['login'])) {
    $password = $_POST['password'];
    $hak_akses = $_POST['hak_akses'];

    $sql_login = "SELECT * FROM data_user WHERE hak_akses='$hak_akses' AND password='$password'";
    $query_login = mysqli_query($konek, $sql_login);
    $data_login = mysqli_fetch_array($query_login, MYSQLI_BOTH);
    $jumlah_login = mysqli_num_rows($query_login);

    if ($jumlah_login > 0) {
      session_start();
      $_SESSION['hak_akses'] = $data_login['hak_akses'];
      $_SESSION['password'] = $data_login['password'];

      echo "<script language='javascript'>swal('Selamat...', 'Login Berhasil!', 'success');</script>";
      echo '<meta http-equiv="refresh" content="3; url=demo1/main2.php">';
    } else {
      echo "<script language='javascript'>swal('Gagal...', 'Login Gagal', 'error');</script>";
      echo '<meta http-equiv="refresh" content="3; url=pegawai.php">';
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
