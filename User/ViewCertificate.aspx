<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ViewCertificate.aspx.cs" Inherits="User_Certificate" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
     <title>Certificate Page</title>
     <style>
        /* Set background image */
        body {
            background-image: url('<%= ResolveUrl("~/images/Certificate-Final.png") %>');
            background-size: contain; /* Ensures the image scales to fit within the container */
            background-position: center center; /* Centers the image */
            background-repeat: no-repeat; /* Prevents the image from repeating */
            height: 100vh; /* Ensures the body takes up the full viewport height */
            margin: 0;
        }
        
          /* Container for certificate content */
        .certificate-container {
            width: 80%; /* You can adjust this width based on your image */
            height: 80%; /* Adjust based on image size */
            position: relative;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        /* Text inside the certificate */
        .name-overlay ,.date-overlay,.course-overlay{
            position: absolute;
            color: black;
            font-size: 36px; /* Adjust size based on your certificate layout */
            font-weight: bold;
            text-align: center;
            /* Optional: background to make text stand out */
       
            padding: 10px;
            border-radius: 10px;
            /* Adjust position depending on where you want to place the name inside the certificate */
            top: 40%; /* Adjust top position to suit your image */
            left: 50%;
            transform: translateX(-50%);
            margin-top: 100px;
    margin-left: -200px;

        }
        .date-overlay {
            bottom: 10%; /* Adjust as needed */
            left: 50%;
            transform: translateX(-50%);
            font-size: 20px; /* Smaller size for the date */
            margin-left: 180px;
    margin-top: 307px;
        }
        .course-overlay {
            top: 50%; /* Adjust based on your design */
            left: 50%;
            
            transform: translateX(-50%);
            font-size: 25px; /* Adjust the size for course */
            margin-left: 70px;
    margin-top: 155px;

        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
             <div class="name-overlay">
                <asp:Label ID="lblName" runat="server" ></asp:Label>
            </div>
              <div class="date-overlay">
                <asp:Label ID="lblDate" runat="server" ></asp:Label>
            </div>
               <div class="course-overlay">
                <asp:Label ID="lblCourse" runat="server" ></asp:Label>
            </div>
        </div>
    </form>
</body>
</html>
