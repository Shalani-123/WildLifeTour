package com.tourist.util;

import jakarta.mail.*;
import jakarta.mail.internet.*;
import java.util.Properties;

public class OtpEmailUtil {

    private static final String FROM_EMAIL = "shalani1202feb@gmail.com";      // Replace with your Gmail
    private static final String APP_PASSWORD = "vpxfqjxopohwssdr"; // Replace with Gmail App Password

    public static void sendOtpEmail(String to, String otp) throws MessagingException {
        // SMTP configuration
        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.connectiontimeout", "10000");
        props.put("mail.smtp.timeout", "10000");
        props.put("mail.smtp.writetimeout", "10000");

        Session session = Session.getInstance(props, new Authenticator() {
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(FROM_EMAIL, APP_PASSWORD);
            }
        });

        // Compose message
        Message message = new MimeMessage(session);
        message.setFrom(new InternetAddress(FROM_EMAIL));
        message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(to));
        message.setSubject("Your OTP for Wildlife Tour Login");
        message.setText("Dear User,\n\nYour OTP for login is: " + otp +
                        "\n\nThis OTP is valid for 5 minutes.\n\nRegards,\nWildlife Tour Team");

        // Send email
        Transport.send(message);
        System.out.println("✅ OTP sent successfully to: " + to);
    }
}
