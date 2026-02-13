package com.example.viewer.service.converters;

import com.example.viewer.service.ToPdfConverter;
import org.apache.pdfbox.pdmodel.PDDocument;
import org.apache.pdfbox.pdmodel.PDPage;
import org.apache.pdfbox.pdmodel.PDPageContentStream;
import org.apache.pdfbox.pdmodel.common.PDRectangle;
import org.apache.pdfbox.pdmodel.font.PDType1Font;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.Set;

public class PlainTextToPdfConverter implements ToPdfConverter {

    private static final Set<String> TYPES = Set.of(
            "text/plain",
            "text/csv",
            "text/tab-separated-values",
            "application/x-tika-text"
    );

    private static final float MARGIN = 36f;
    private static final float FONT_SIZE = 12f;
    private static final float LEADING = 16f;

    @Override
    public Set<String> supportedSourceMediaTypes() {
        return TYPES;
    }

    @Override
    public byte[] convertToPdf(byte[] data) throws IOException {
        String text = new String(data, StandardCharsets.UTF_8);
        String[] lines = text.replace("\r\n", "\n").replace('\r', '\n').split("\n");

        try (PDDocument document = new PDDocument();
             ByteArrayOutputStream output = new ByteArrayOutputStream()) {

            PDPage page = new PDPage(PDRectangle.LETTER);
            document.addPage(page);

            PDPageContentStream content = new PDPageContentStream(document, page);
            content.setFont(PDType1Font.HELVETICA, FONT_SIZE);
            content.setLeading(LEADING);
            content.beginText();
            content.newLineAtOffset(MARGIN, page.getMediaBox().getHeight() - MARGIN);

            float currentY = page.getMediaBox().getHeight() - MARGIN;
            for (String line : lines) {
                line = sanitize(line);
                if (currentY - LEADING < MARGIN) {
                    content.endText();
                    content.close();

                    page = new PDPage(PDRectangle.LETTER);
                    document.addPage(page);
                    content = new PDPageContentStream(document, page);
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

            content.endText();
            content.close();

            document.save(output);
            return output.toByteArray();
        }
    }

    private String sanitize(String line) {
        if (line == null) {
            return "";
        }
        StringBuilder builder = new StringBuilder(line.length());
        for (int i = 0; i < line.length(); i++) {
            char c = line.charAt(i);
            if (c == '\t') {
                builder.append("    ");
                continue;
            }
            if (c < 32 || c > 126) {
                builder.append('?');
            } else {
                builder.append(c);
            }
        }
        return builder.toString();
    }
}
