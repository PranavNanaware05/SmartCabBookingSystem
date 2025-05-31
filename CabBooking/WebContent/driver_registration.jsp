<%@ include file="Header.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Driver Registration - Cab Booking</title>
  <link rel="stylesheet" href="style.css" />
</head>

<body style="margin: 0; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: linear-gradient(to right, #000000, #333333); color: #222;">

  <div style="max-width: 480px; margin: 50px auto; background: #fffbe6; padding: 35px 45px; border-radius: 14px; box-shadow: 0 8px 25px rgba(0,0,0,0.3);">
    <h2 style="text-align: center; color: #f1c40f; font-size: 28px;"> Driver Registration</h2>

    <form action="registerDriver" method="post">
    
      <label style="display: block; margin-top: 20px; font-weight: bold; color: #333;">Registration Date</label>
     <input type="date" id="regDate" name="regdate" required style="width: 100%; padding: 12px; border-radius: 8px; border: 2px solid #f1c40f; margin-top: 5px; background: #fff;">
      
         <script>
           window.onload = function() {
         const today = new Date().toISOString().split('T')[0];
            document.getElementById('regDate').value = today;
              };
         </script>
         
      <label style="display: block; margin-top: 20px; font-weight: bold; color: #333;">Driver Name</label>
      <input type="text" placeholder="Enter your full name" name="name" required style="width: 100%; padding: 12px; border-radius: 8px; border: 2px solid #f1c40f; margin-top: 5px; background: #fff;">

      <label style="display: block; margin-top: 20px; font-weight: bold; color: #333;">Address</label>
      <input type="text" placeholder="Address" name="address" required style="width: 100%; padding: 12px; border-radius: 8px; border: 2px solid #f1c40f; margin-top: 5px; background: #fff;">

      <label style="display: block; margin-top: 20px; font-weight: bold; color: #333;">Phone Number</label>
      <input type="text" placeholder="Enter your phone number" name="number" required style="width: 100%; padding: 12px; border-radius: 8px; border: 2px solid #f1c40f; margin-top: 5px; background: #fff;">

      <label style="display: block; margin-top: 20px; font-weight: bold; color: #333;">Email</label>
      <input type="email" placeholder="email" name="email" required style="width: 100%; padding: 12px; border-radius: 8px; border: 2px solid #f1c40f; margin-top: 5px; background: #fff;">

      <label style="display: block; margin-top: 20px; font-weight: bold; color: #333;">Password</label>
      <input type="password" placeholder="******" name="password" required style="width: 100%; padding: 12px; border-radius: 8px; border: 2px solid #f1c40f; margin-top: 5px; background: #fff;">

      <label style="display: block; margin-top: 20px; font-weight: bold; color: #333;">Vehicle Number</label>
      <input type="text" placeholder="Enter vehicle number" name="vehicle_no" required style="width: 100%; padding: 12px; border-radius: 8px; border: 2px solid #f1c40f; margin-top: 5px; background: #fff;">

      <label style="display: block; margin-top: 20px; font-weight: bold; color: #333;">Vehicle photo</label>
      <input type="file" placeholder="upload vehicle photo" name="vehicle_photo" required style="width: 100%; padding: 12px; border-radius: 8px; border: 2px solid #f1c40f; margin-top: 5px; background: #fff;">
   
      <label style="display: block; margin-top: 20px; font-weight: bold; color: #333;">Vehicle type</label>
      <input type="text" placeholder="vehicle type" name="vehicle_type" required style="width: 100%; padding: 12px; border-radius: 8px; border: 2px solid #f1c40f; margin-top: 5px; background: #fff;">
       
      <label style="display: block; margin-top: 20px; font-weight: bold; color: #333;">Vehicle Capacity</label>
      <input type="text" placeholder="Vehicle Capacity" name="capacity" required style="width: 100%; padding: 12px; border-radius: 8px; border: 2px solid #f1c40f; margin-top: 5px; background: #fff;">

      <label style="display: block; margin-top: 20px; font-weight: bold; color: #333;">License Number</label>
      <input type="text" placeholder="Enter license number" name="lno" required style="width: 100%; padding: 12px; border-radius: 8px; border: 2px solid #f1c40f; margin-top: 5px; background: #fff;">

      <label style="display: block; margin-top: 20px; font-weight: bold; color: #333;">License photo</label>
      <input type="file" placeholder="upload license photo" name="lphoto" required style="width: 100%; padding: 12px; border-radius: 8px; border: 2px solid #f1c40f; margin-top: 5px; background: #fff;">
       

      <label style="display: block; margin-top: 20px; font-weight: bold; color: #333;">Experience (in years)</label>
      <input type="text" placeholder="Experience" name="exp" required style="width: 100%; padding: 12px; border-radius: 8px; border: 2px solid #f1c40f; margin-top: 5px; background: #fff;">

      <button type="submit" style="margin-top: 30px; width: 100%; background: #f1c40f; color: #000; padding: 14px; font-weight: bold; border: none; border-radius: 8px; font-size: 17px; cursor: pointer; transition: background 0.3s;">
        Register
      </button>
    </form>

    <p style="text-align: center; margin-top: 20px; font-size: 14px; color: #555;">Already have an account? 
      <a href="driverlogin.jsp" style="color: #000; font-weight: bold; text-decoration: underline;">Login</a>
    </p>
  </div>
</body>
</html>
