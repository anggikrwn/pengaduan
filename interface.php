<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>HOME | PT Telkom Kancatel Pemangkat</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css" integrity="sha384-Gn5384xqQ1aoWXA+058RXPxPg6fy4IWvTNh0E263XmFcJlSAwiGgFAW/dAiS6JXm" crossorigin="anonymous">
    
   <style>
        @import url(//fonts.googleapis.com/css?family=Lato:300:400);
body {
    margin: 0;
}
h1 {
    font-family: 'Lato', sans-serif;
    font-weight: 300;
    letter-spacing: 1px;
    font-size: 40px;
}
p {
    font-family: 'Lato', sans-serif;
    letter-spacing: 1px;
    font-size: 14px;
    color: #333333;
}
.header {
    position: relative;
    text-align: center;
    background-image: url(image/telkom_home.jpeg);
    color: white;

}
.logo {
    width: 50px;
    fill: white;
    padding-right: 15px;
    display: inline-block;
    vertical-align: middle;
}
.inner-header {
    height: 85vh;
    width: 100%;
    margin: 0;
    padding: 0;
    
}
.flex {
    /*Flexbox for containers*/
    display: flex;
    justify-content: center;
    align-items: center;
    text-align: center;
}
.waves {
    position: relative;
    width: 100%;
    height: 15vh;
    margin-bottom: -7px;
    /*Fix for safari gap*/
    min-height: 100px;
    max-height: 150px;
}
.content {
    position: relative;
    height: 20vh;
    text-align: center;
    background-color: white;
}
.bg-light{
    transition:0.5s ease;
}
/*Shrinking for mobile*/
@media (max-width: 768px) {
    .waves {
        height: 40px;
        min-height: 40px;
    }
    .content {
        height: 30vh;
    }
    h1 {
        font-size: 24px;
    }
}
img{
    width: 150px;
    margin-left: 20px;
}
label{
    color: black;
}
h4{
    color: grey;
    float: left;
    font-size: 14px;
}
a{
    outline: none;
    color: white;
}
    </style>

    </style>
</head>
<body>
<div class="header">
<nav class="navbar navbar-expand-sm bg-light navbar-light fixed-top" style="height:70px;" id="navbar">
    <img src="image/logotelkom.png">
    <!-- <button class="navbar-toggler d-lg-none" type="button" data-toggle="collapse" data-target="#collapsibleNavId" aria-controls="collapsibleNavId"
        aria-expanded="false" aria-label="Toggle navigation">
        <span class="navbar-toggler-icon"></span>
    </button> -->
     <div class="collapse navbar-collapse ml-5 px-2" id="navbarNav" style="font-size:20px; ">
    <ul class="navbar-nav ml-3">
        <li class="nav-item">
            <a class="nav-link" href="interface.php">Home</a>
        </li>
        <li class="nav-item">
            <a class="nav-link" href="user/login-user.php">Pengaduan</a>
        </li>
        <li class="nav-item">
            <a class="nav-link" href="user/cek-pengaduan.php">Cek Pengaduan</a>
        </li>
         <li class="nav-item">
            <a class="nav-link" href="user/feedback.php">FeedBack</a>
        </li>
    </ul>
    </div>
    <div class="collapse navbar-collapse" id="collapsibleNavId">
        <ul class="navbar-nav mr-auto mt-0 mt-lg-0">
        </ul>
        <!-- <button class="btn btn-danger my-2 my-sm-0" type="button" style="margin-right:10px; width:100px;" data-toggle="modal" data-target="#modalMasuk">Login</button> -->
    </div>
</nav>
    <div class="inner-header" style="padding-top: 200px;">
    <h1>Layanan Pengaduan Online Pelanggan PT Telkom Pemangkat</h1><br>
    <h3>Sampaikan Keluhan Anda Langsung Kepada Kami  <br></h3>
    </div>


<div class="content flex">

</div>
</body>
<script src="https://code.jquery.com/jquery-3.2.1.slim.min.js" integrity="sha384-KJ3o2DKtIkvYIK3UENzmM7KCkRr/rE9/Qpg6aAZGJwFDMVNA/GpGFF93hXpG5KkN" crossorigin="anonymous"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.12.9/umd/popper.min.js" integrity="sha384-ApNbgh9B+Y1QKtv3Rn7W3mgPxhU9K/ScQsAP7hUibX39j7fakFPskvXusvfa0b4Q" crossorigin="anonymous"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/js/bootstrap.min.js" integrity="sha384-JZR6Spejh4U02d8jOt6vLEHfe/JQGiRRSQQxSfFWpi1MquVdAyjUar5+76PVCmYl" crossorigin="anonymous"></script>
<script>
    // When the user scrolls the page, execute myFunction
window.onscroll = function() {myFunction()};

// Get the navbar
var navbar = document.getElementById("navbar");

// Get the offset position of the navbar


// Add the sticky class to the navbar when you reach its scroll position. Remove "sticky" when you leave the scroll position
function myFunction() {
//   if (window.pageYOffset >= 50) {
//     // navbar.classList.add("fixed-top")
//     // navbar.classList.add("bg-light")    
//   } else {
//     navbar.classList.remove("bg-light")
//     // navbar.classList.remove("fixed-top")
//     // navbar.classList.add("bg-transaparent")
//   }
}

 </script>
</html>