package com.tourist.util;

import jakarta.mail.*;
import jakarta.mail.internet.*;
import jakarta.activation.*;
import java.io.File;
import java.util.Properties;

public class EmailUtil {

    public static void sendEmailWithAttachment(String toEmail, String subject, String body, String filePath) throws Exception {
        // ✅ Sender email (must enable App Password in Gmail)
        final String fromEmail = "shalani1202feb@gmail.com";
        final String password = "vpxfqjxopohwssdr"; // ✅ Gmail App Password

        // ✅ SMTP settings
        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");

        // ✅ Authentication
        Session session = Session.getInstance(props, new Authenticator() {
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(fromEmail, password);
            }
        });

        // ✅ Build email message
        Message message = new MimeMessage(session);
        message.setFrom(new InternetAddress(fromEmail));
        message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmail));
        message.setSubject(subject);

        // Email text
        MimeBodyPart messageBodyPart = new MimeBodyPart();
        messageBodyPart.setText(body);

        // Attachment
        Multipart multipart = new MimeMultipart();
        multipart.addBodyPart(messageBodyPart);

        File file = new File(filePath);
        if (file.exists()) {
            MimeBodyPart attachmentPart = new MimeBodyPart();
            attachmentPart.attachFile(file);
            multipart.addBodyPart(attachmentPart);
            System.out.println("📂 File attached: " + file.getAbsolutePath());
        } else {
            System.out.println("⚠️ PDF file not found at: " + file.getAbsolutePath());
        }

        // Set content
        message.setContent(multipart);

        // ✅ Send email
        Transport.send(message);

        System.out.println("✅ Email sent successfully with PDF receipt to: " + toEmail);
    }
}
