package com.example.viewer.service.converters;

import com.example.viewer.service.ToPdfConverter;
import org.apache.pdfbox.pdmodel.PDDocument;
import org.apache.pdfbox.pdmodel.PDPage;
import org.apache.pdfbox.pdmodel.common.PDRectangle;
import org.apache.pdfbox.pdmodel.graphics.image.LosslessFactory;
import org.apache.pdfbox.pdmodel.graphics.image.PDImageXObject;

import javax.imageio.ImageIO;
import java.awt.image.BufferedImage;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;

public class ImageToPdfConverter implements ToPdfConverter {

    private static final Set<String> TYPES = new HashSet<>(Arrays.asList(
            "image/png",
            "image/jpeg",
            "image/jpg",
            "image/gif",
            "image/bmp",
            "image/tiff"
    ));

    @Override
    public Set<String> supportedSourceMediaTypes() {
        return TYPES;
    }

    @Override
    public byte[] convertToPdf(byte[] data) throws IOException {
        BufferedImage image = ImageIO.read(new ByteArrayInputStream(data));
        if (image == null) {
            throw new IOException("Unable to read image data");
        }

        try (PDDocument document = new PDDocument()) {
            PDRectangle rectangle = new PDRectangle(image.getWidth(), image.getHeight());
            PDPage page = new PDPage(rectangle);
            document.addPage(page);

            PDImageXObject imageObject = LosslessFactory.createFromImage(document, image);
            try (var contentStream = new org.apache.pdfbox.pdmodel.PDPageContentStream(document, page)) {
                contentStream.drawImage(imageObject, 0, 0, rectangle.getWidth(), rectangle.getHeight());
            }

            ByteArrayOutputStream output = new ByteArrayOutputStream();
            document.save(output);
            return output.toByteArray();
        }
    }
}
