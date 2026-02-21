package com.tourist.util;

import java.io.FileOutputStream;

import com.itextpdf.text.Document;
import com.itextpdf.text.Element;
import com.itextpdf.text.Font;
import com.itextpdf.text.FontFactory;
import com.itextpdf.text.Paragraph;
import com.itextpdf.text.Image;
import com.itextpdf.text.pdf.BarcodeQRCode;
import com.itextpdf.text.pdf.PdfWriter;

public class PaymentReceiptPDF {

    public static void generateReceipt(String filePath, String bookingId, String amount, String paymentMode) throws Exception {
        Document document = new Document();
        PdfWriter.getInstance(document, new FileOutputStream(filePath));
        document.open();

        // Title
        Font titleFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 20);
        Paragraph title = new Paragraph("Payment Receipt", titleFont);
        title.setAlignment(Element.ALIGN_CENTER); // iText 5 way
        title.setSpacingAfter(20);
        document.add(title);

        // Booking ID
        Paragraph booking = new Paragraph("Booking ID: " + bookingId);
        booking.setSpacingAfter(10);
        document.add(booking);

        // Amount
        Paragraph amt = new Paragraph("Amount Paid: ₹" + amount);
        amt.setSpacingAfter(10);
        document.add(amt);

        // Payment Mode
        Paragraph mode = new Paragraph("Payment Mode: " + paymentMode);
        mode.setSpacingAfter(20);
        document.add(mode);

        // QR Code
        BarcodeQRCode qrCode = new BarcodeQRCode("Booking ID: " + bookingId, 150, 150, null);
        Image qrImage = qrCode.getImage();
        qrImage.setAlignment(Element.ALIGN_CENTER); // iText 5 alignment
        document.add(qrImage);

        // Thank you note
        Paragraph thanks = new Paragraph("Thank you for booking with us!");
        thanks.setAlignment(Element.ALIGN_CENTER);
        thanks.setSpacingBefore(20);
        document.add(thanks);

        document.close();
    }
}
