<!doctype html>
<html lang="en">
  <head>
    <!-- Required meta tags -->
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">

    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.4.1/css/bootstrap.min.css" integrity="sha384-Vkoo8x4CGsO3+Hhxv8T/Q5PaXtkKtu6ug5TOeNV6gBiFeWPGFN9MuhOf23Q9Ifjh" crossorigin="anonymous">
    <link rel="stylesheet" type="text/css" href="http://maxcdn.bootstrapcdn.com/font-awesome/4.3.0/css/font-awesome.min.css">

    <style type="text/css">
    	body{
    		background:  #6665ee;
    		background-size:auto;
            background-repeat: repeat;
    	}
    	.container{
    		width: 30%;
    		margin-top: 9%;
    		box-shadow: 0 3px 20px rgba(0,0,0,0.3);
    		padding: 40px;
    		background-color: white
    	}	
    	button{
    		width: 45%;
    	}

    </style>
    <title>LOGIN ADMIN | PT Telkom Kancatel Pemangkat</title>
  </head>
  <body>

  <div class="container">

  	<h4 class="text-center">LOGIN ADMIN</h4>
  	<hr style="width: 70%;">
  	<form action="cek-login-admin.php" method="post">

  		<div class="form-group">
  			<label>Username</label>
  			<div class="input-group">
				<div class="input-group-prepend">
  					<div class="input-group-text"><i class="fa fa-user"></i></div>
  				 </div>
  			<input type="text" name="username" class="form-control" placeholder="Masukkan Username Anda!">
  			</div>
  		</div>

  		<div class="form-group">
  			<label>Password</label>
  			<div class="input-group">
  			<div class="input-group-prepend">
  				<div class="input-group-text"><i class="fa fa-key"></i></div>
  			</div>
  			<input type="password" name="password" class="form-control" placeholder="Masukkan Password Anda!">
  			</div>
  		</div>

  		<button type="submit" class="btn btn-primary">SUBMIT</button>
  		<button type="reset" class="btn btn-danger">RESET</button>

  	</form>
  </div>


    <!-- Optional JavaScript -->
    <!-- jQuery first, then Popper.js, then Bootstrap JS -->
    <script src="https://code.jquery.com/jquery-3.4.1.slim.min.js" integrity="sha384-J6qa4849blE2+poT4WnyKhv5vZF5SrPo0iEjwBvKU7imGFAV0wwj1yYfoRSJoZ+n" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.0/dist/umd/popper.min.js" integrity="sha384-Q6E9RHvbIyZFJoft+2mJbHaEWldlvI9IOYy5n3zV9zzTtmI3UksdQRVvoxMfooAo" crossorigin="anonymous"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.4.1/js/bootstrap.min.js" integrity="sha384-wfSDF2E50Y2D1uUdj0O3uMBJnjuUD4Ih7YwaYd1iqfktj0Uod8GCExl3Og8ifwB6" crossorigin="anonymous"></script>
  </body>
</html>