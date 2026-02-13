package com.example.viewer.service.converters;

import com.example.viewer.service.ToPdfConverter;
import fr.opensagres.poi.xwpf.converter.pdf.PdfConverter;
import fr.opensagres.poi.xwpf.converter.pdf.PdfOptions;
import org.apache.poi.openxml4j.exceptions.OLE2NotOfficeXmlFileException;
import org.apache.poi.xwpf.usermodel.XWPFDocument;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.util.Set;

public class DocxToPdfConverter implements ToPdfConverter {

    private static final Set<String> TYPES = Set.of(
            "application/vnd.openxmlformats-officedocument.wordprocessingml.document",
            "application/x-tika-ooxml",
            "application/x-tika-ooxml-protected"
    );

    @Override
    public Set<String> supportedSourceMediaTypes() {
        return TYPES;
    }

    @Override
    public byte[] convertToPdf(byte[] data) throws IOException {
        try (XWPFDocument document = new XWPFDocument(new ByteArrayInputStream(data));
             ByteArrayOutputStream outputStream = new ByteArrayOutputStream()) {
            PdfConverter.getInstance().convert(document, outputStream, PdfOptions.create());
            return outputStream.toByteArray();
        } catch (OLE2NotOfficeXmlFileException ole) {
            throw new IOException("Input is not a DOCX file", ole);
        } catch (Exception ex) {
            throw new IOException("Failed to convert DOCX: " + ex.getMessage(), ex);
        }
    }
}
