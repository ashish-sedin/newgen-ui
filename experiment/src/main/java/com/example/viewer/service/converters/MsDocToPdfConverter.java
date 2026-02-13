package com.example.viewer.service.converters;

import com.example.viewer.service.ToPdfConverter;
import org.apache.pdfbox.pdmodel.PDDocument;
import org.apache.pdfbox.pdmodel.PDPage;
import org.apache.pdfbox.pdmodel.PDPageContentStream;
import org.apache.pdfbox.pdmodel.common.PDRectangle;
import org.apache.pdfbox.pdmodel.font.PDType1Font;
import org.apache.poi.hwpf.HWPFDocument;
import org.apache.poi.hwpf.extractor.WordExtractor;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.Collections;
import java.util.Set;

public class MsDocToPdfConverter implements ToPdfConverter {

    private static final Set<String> TYPES = Collections.singleton("application/msword");
    private static final float MARGIN = 36f;
    private static final float FONT_SIZE = 12f;
    private static final float LEADING = 16f;

    @Override
    public Set<String> supportedSourceMediaTypes() {
        return TYPES;
    }

    @Override
    public byte[] convertToPdf(byte[] data) throws IOException {
        try (HWPFDocument document = new HWPFDocument(new ByteArrayInputStream(data))) {
            try (WordExtractor extractor = new WordExtractor(document)) {
                String[] paragraphs = extractor.getParagraphText();
                return renderPlainText(paragraphs);
            }
        } catch (Exception ex) {
            throw new IOException("Failed to convert DOC: " + ex.getMessage(), ex);
        }
    }

    private byte[] renderPlainText(String[] paragraphs) throws IOException {
        if (paragraphs == null) {
            paragraphs = new String[]{""};
        }

        try (PDDocument pdf = new PDDocument();
             ByteArrayOutputStream output = new ByteArrayOutputStream()) {

            PDPage page = new PDPage(PDRectangle.LETTER);
            pdf.addPage(page);

            PDPageContentStream content = new PDPageContentStream(pdf, page);
            content.setFont(PDType1Font.HELVETICA, FONT_SIZE);
            content.setLeading(LEADING);
            content.beginText();
            content.newLineAtOffset(MARGIN, page.getMediaBox().getHeight() - MARGIN);

            float currentY = page.getMediaBox().getHeight() - MARGIN;
            for (String paragraph : paragraphs) {
                if (paragraph == null) {
                    paragraph = "";
                }
                paragraph = sanitize(paragraph);
                String[] lines = paragraph.replace("\r\n", "\n").replace('\r', '\n').split("\n");
                for (String line : lines) {
                    line = sanitize(line);
                    if (currentY - LEADING < MARGIN) {
                        content.endText();
                        content.close();

                        page = new PDPage(PDRectangle.LETTER);
                        pdf.addPage(page);
                        content = new PDPageContentStream(pdf, page);
                        content.setFont(PDType1Font.HELVETICA, FONT_SIZE);
                        content.setLeading(LEADING);
                        content.beginText();
                        content.newLineAtOffset(MARGIN, page.getMediaBox().getHeight() - MARGIN);
                        currentY = page.getMediaBox().getHeight() - MARGIN;
                    }
                    content.showText(line);
                    content.newLine();
                    currentY -= LEADING;
                }
            }

            content.endText();
            content.close();

            pdf.save(output);
            return output.toByteArray();
        }
    }

    private String sanitize(String line) {
        if (line == null) {
            return "";
        }
        // Convert using UTF-8 to replace unsupported characters with '?'
        byte[] bytes = line.getBytes(StandardCharsets.UTF_8);
        StringBuilder builder = new StringBuilder(bytes.length);
        for (byte b : bytes) {
            int c = b & 0xFF;
            if (c == '\t') {
                builder.append("    ");
                continue;
            }
            if (c < 32 || c > 126) {
                builder.append('?');
            } else {
                builder.append((char) c);
            }
        }
        return builder.toString();
    }
}
