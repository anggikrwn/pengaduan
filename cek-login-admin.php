<?php 
// berfungsi mengaktifkan session
session_start();
 
// berfungsi menghubungkan koneksi ke database
include 'koneksi.php';
 
// berfungsi menangkap data yang dikirim
$username=$_POST['username'];
$password=$_POST['password'];
 
// berfungsi menyeleksi data user dengan username dan password yang sesuai
$sql = mysqli_query($con,"SELECT * FROM petugas WHERE username='$username' AND password='$password'");
//berfungsi menghitung jumlah data yang ditemukan
$cek = mysqli_num_rows($sql);

// berfungsi mengecek apakah username dan password ada pada database
if($cek > 0){
	$data = mysqli_fetch_assoc($sql);

	// berfungsi mengecek jika user login sebagai admin
	if($data['level']=="admin"){
		// berfungsi membuat session
		$_SESSION['username'] =  $data['username'];
		$_SESSION['level'] = "admin";
		$_SESSION['login'] = "Y";
		//berfungsi mengalihkan ke halaman admin
		header("location:admin/dashboard-admin.php");
	// berfungsi mengecek jika user login sebagai moderator
	}else if($data['level']=="pimpinan"){
		// berfungsi membuat session
		$_SESSION['username'] = $data['username'];
		$_SESSION['level'] = "pimpinan";
		// berfungsi mengalihkan ke halaman moderator
		header("location:pimpinan/index.php");

	}else{
		// berfungsi mengalihkan alihkan ke halaman login kembali
		header("location:index.php?alert=gagal");
	}	
}else{
	header("location:index.php?alert=gagal");
}
?>