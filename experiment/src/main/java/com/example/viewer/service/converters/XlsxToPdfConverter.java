package com.example.viewer.service.converters;

import com.example.viewer.service.ToPdfConverter;
import org.apache.pdfbox.pdmodel.PDDocument;
import org.apache.pdfbox.pdmodel.PDPage;
import org.apache.pdfbox.pdmodel.PDPageContentStream;
import org.apache.pdfbox.pdmodel.common.PDRectangle;
import org.apache.pdfbox.pdmodel.font.PDFont;
import org.apache.pdfbox.pdmodel.font.PDType1Font;
import org.apache.poi.ss.usermodel.Cell;
import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.usermodel.DataFormatter;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.util.Iterator;
import java.util.Set;
import java.util.stream.Collectors;
import java.util.stream.StreamSupport;

public class XlsxToPdfConverter implements ToPdfConverter {

    private static final Set<String> TYPES = Set.of(
            "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet",
            "application/vnd.ms-excel",
            "application/vnd.ms-excel.sheet.macroenabled.12",
            "application/x-tika-ooxml",
            "application/x-tika-ooxml-protected"
    );

    private static final float MARGIN = 36f;
    private static final float LEADING = 14f;
    private static final float FONT_SIZE = 10f;
    private final DataFormatter formatter = new DataFormatter();

    @Override
    public Set<String> supportedSourceMediaTypes() {
        return TYPES;
    }

    @Override
    public byte[] convertToPdf(byte[] data) throws IOException {
        try (XSSFWorkbook workbook = new XSSFWorkbook(new ByteArrayInputStream(data));
             PDDocument pdf = new PDDocument();
             ByteArrayOutputStream output = new ByteArrayOutputStream()) {

            PDFont font = PDType1Font.HELVETICA;

            for (int i = 0; i < workbook.getNumberOfSheets(); i++) {
                Sheet sheet = workbook.getSheetAt(i);
                writeSheet(sheet, pdf, font);
            }

            pdf.save(output);
            return output.toByteArray();
        } catch (Exception e) {
            throw new IOException("Failed to render spreadsheet: " + e.getMessage(), e);
        }
    }

    private void writeSheet(Sheet sheet, PDDocument pdf, PDFont font) throws IOException {
        PDPage page = createPage(pdf);
        PDPageContentStream content = startTextContent(pdf, page, font);
        float currentY = page.getMediaBox().getHeight() - MARGIN;

        currentY = writeLine(content, currentY, sanitize("Sheet: " + sheet.getSheetName()));

        Iterator<Row> rowIterator = sheet.iterator();
        while (rowIterator.hasNext()) {
            Row row = rowIterator.next();
            String line = sanitize(formatRow(row));
            if (line.isEmpty()) {
                line = " ";
            }

            if (willOverflow(currentY)) {
                content.endText();
                content.close();

                page = createPage(pdf);
                content = startTextContent(pdf, page, font);
                currentY = page.getMediaBox().getHeight() - MARGIN;
            }

            currentY = writeLine(content, currentY, line);
        }

        content.endText();
        content.close();
    }

    private PDPage createPage(PDDocument pdf) {
        PDPage page = new PDPage(PDRectangle.LETTER);
        pdf.addPage(page);
        return page;
    }

    private PDPageContentStream startTextContent(PDDocument pdf, PDPage page, PDFont font) throws IOException {
        PDPageContentStream content = new PDPageContentStream(pdf, page);
        content.setFont(font, FONT_SIZE);
        content.setLeading(LEADING);
        content.beginText();
        content.newLineAtOffset(MARGIN, page.getMediaBox().getHeight() - MARGIN);
        return content;
    }

    private float writeLine(PDPageContentStream content, float currentY, String text) throws IOException {
        content.showText(text);
        content.newLine();
        return currentY - LEADING;
    }

    private boolean willOverflow(float currentY) {
        return currentY - LEADING < MARGIN;
    }

    private String formatRow(Row row) {
        return StreamSupport.stream(row.spliterator(), false)
                .map(this::cellToString)
                .collect(Collectors.joining(" | "));
    }

    private String sanitize(String text) {
        StringBuilder builder = new StringBuilder(text.length());
        for (int i = 0; i < text.length(); i++) {
            char c = text.charAt(i);
            if (c == '\r' || c == '\n') {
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

    private String cellToString(Cell cell) {
        switch (cell.getCellType()) {
            case STRING:
                return formatter.formatCellValue(cell);
            case NUMERIC:
                return formatter.formatCellValue(cell);
            case BOOLEAN:
                return Boolean.toString(cell.getBooleanCellValue());
            case FORMULA:
                return formatter.formatCellValue(cell);
            case BLANK:
                return "";
            default:
                return "";
        }
    }
}
