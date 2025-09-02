using System;
using System.Net;
using System.Net.Mail;

public partial class address : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserEmail"] == null)
        {
            Response.Redirect("Default.aspx");
        }
    }

    protected void btnLogout_Click(object sender, EventArgs e)
    {
        Session.Clear();
        Session.Abandon();
        Response.Redirect("Default.aspx");
    }

    protected void btnSendEmail_Click(object sender, EventArgs e)
    {
        // Sender Gmail (App password required)
        string fromEmail = "emailtostorehub@gmail.com";
        string appPassword = "vuwsfujiwtakmkfg"; // App password

        // Get values from form
        string fullName = txtFullName.Text.Trim();
        string addressLine = txtAddress.Text.Trim();
        string mobile = txtMobile.Text.Trim();
        string pincode = txtPincode.Text.Trim();
        string toEmail = txtEmail.Text.Trim();

        // Email subject
        string subject = "✨ Your StoreHub Order Awaits 🛒 !!";

        // HTML Email Template
        string emailTemplate = @"
<!DOCTYPE html>
<html lang='en'>
<head>
    <meta charset='UTF-8'>
    <title>StoreHub Email</title>
    <style>
        body {{
            font-family: Arial, sans-serif;
            background: #f9fafc;
            color: #333;
            margin: 0;
            padding: 0;
        }}
        .container {{
            width: 100%;
            max-width: 650px;
            margin: auto;
            background: #ffffff;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }}
        .header {{
            background: linear-gradient(90deg, #ff6a00, #ee0979);
            color: white;
            padding: 20px;
            text-align: center;
            font-size: 26px;
            font-weight: bold;
        }}
        .content {{
            padding: 25px;
            line-height: 1.6;
        }}
        .steps {{
            margin: 15px 0;
            padding: 0;
            list-style: none;
        }}
        .steps li {{
            margin: 10px 0;
            padding: 10px;
            background: #f3f4f6;
            border-radius: 8px;
            font-size: 16px;
        }}
        .offer {{
            background: #fef3c7;
            padding: 15px;
            border-left: 4px solid #f59e0b;
            margin: 20px 0;
            font-weight: bold;
            border-radius: 8px;
        }}
        .btn {{
            display: inline-block;
            background: #ff6a00;
            color: #fff !important;
            text-decoration: none;
            padding: 12px 22px;
            border-radius: 30px;
            font-weight: bold;
        }}
        .btn:hover {{
            background: #ee0979;
        }}
        .details {{
            margin-top: 20px;
            background: #f9fafb;
            padding: 15px;
            border-radius: 8px;
            font-size: 14px;
        }}
        .footer {{
            margin-top: 25px;
            padding: 15px;
            text-align: center;
            font-size: 12px;
            color: #6b7280;
        }}
    </style>
</head>
<body>
    <div class='container'>
        <div class='header'>✨ Welcome to StoreHub ✨</div>
        <div class='content'>
            <p>Dear <b>{0}</b>,</p>
            <p>Order your favorite products in just a few clicks:</p>
            <ul class='steps'>
                <li>1️⃣ Browse on <b>StoreHub.com</b></li>
                <li>2️⃣ Add items to your cart 🛒</li>
                <li>3️⃣ Checkout & enjoy fast delivery 🚚</li>
            </ul>

            <div class='offer'>
                🎁 Special Welcome Offer: Use code <b>WELCOME10</b> for 10% OFF your first order.
            </div>

            <p style='text-align:center;'>
                <a href='https://storehub.com' class='btn'>🛍️ Shop Now</a>
            </p>

            <div class='details'>
                <p><b>Here are your details:</b></p>
                <p>
                    Full Name: {0}<br>
                    Address: {1}<br>
                    Pincode: {2}<br>
                    Mobile: {3}<br>
                    Email: {4}
                </p>
            </div>

            <p>We appreciate your trust in us and look forward to serving you again.<br>
            Stay connected for exciting offers and updates!</p>
        </div>
        <div class='footer'>
            Best Regards,<br>
            <b>StoreHub Team</b><br>
            © 2025 StoreHub.com
        </div>
    </div>
</body>
</html>";

        try
        {
            // Validation
            if (string.IsNullOrWhiteSpace(fullName) ||
                string.IsNullOrWhiteSpace(addressLine) ||
                string.IsNullOrWhiteSpace(mobile) ||
                string.IsNullOrWhiteSpace(pincode) ||
                string.IsNullOrWhiteSpace(toEmail))
            {
                lblStatus.Text = "⚠ Please fill in all fields before placing the order.";
                lblStatus.ForeColor = System.Drawing.Color.Orange;
                return;
            }

            // Replace placeholders with actual values
            string body = string.Format(emailTemplate, fullName, addressLine, pincode, mobile, toEmail);

            // Send Email
            MailMessage message = new MailMessage();
            message.From = new MailAddress(fromEmail);
            message.To.Add(toEmail);
            message.Subject = subject;
            message.Body = body;
            message.IsBodyHtml = true; // ✅ important

            SmtpClient smtp = new SmtpClient("smtp.gmail.com", 587);
            smtp.Credentials = new NetworkCredential(fromEmail, appPassword);
            smtp.EnableSsl = true;
            smtp.Send(message);

            lblStatus.Text = "✅ Order placed! A confirmation email has been sent.";
            lblStatus.ForeColor = System.Drawing.Color.Green;

            // Redirect to success page
            Response.Redirect("success.aspx");
        }
        catch (Exception ex)
        {
            lblStatus.Text = "❌ Failed to send confirmation: " + ex.Message;
            lblStatus.ForeColor = System.Drawing.Color.Red;
        }
    }
}
