<?php
  require_once(__DIR__.'/config.php');
  $sql=mysqli_connect(DB_HOST,DB_USER,DB_PASS,DB_NAME);

  if(!$sql)
  {
     die('Cannot connect to the database: '.mysqli_connect_error());
  }
?>
