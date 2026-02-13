package com.example.viewer.service.converters;

import com.example.viewer.service.ToPdfConverter;
import org.apache.pdfbox.pdmodel.PDDocument;
import org.apache.pdfbox.pdmodel.PDPage;
import org.apache.pdfbox.pdmodel.common.PDRectangle;
import org.apache.pdfbox.pdmodel.graphics.image.LosslessFactory;
import org.apache.pdfbox.pdmodel.graphics.image.PDImageXObject;
import org.apache.poi.xslf.usermodel.XMLSlideShow;
import org.apache.poi.xslf.usermodel.XSLFSlide;

import java.awt.*;
import java.awt.image.BufferedImage;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.util.Collections;
import java.util.Set;

public class PptxToPdfConverter implements ToPdfConverter {

    private static final Set<String> TYPES = Collections.singleton(
            "application/vnd.openxmlformats-officedocument.presentationml.presentation"
    );

    @Override
    public Set<String> supportedSourceMediaTypes() {
        return TYPES;
    }

    @Override
    public byte[] convertToPdf(byte[] data) throws IOException {
        try (XMLSlideShow slideShow = new XMLSlideShow(new ByteArrayInputStream(data));
             PDDocument pdf = new PDDocument();
             ByteArrayOutputStream output = new ByteArrayOutputStream()) {

            Dimension dimension = slideShow.getPageSize();
            for (XSLFSlide slide : slideShow.getSlides()) {
                BufferedImage image = new BufferedImage(
                        dimension.width,
                        dimension.height,
                        BufferedImage.TYPE_INT_ARGB
                );

                Graphics2D graphics = image.createGraphics();
                graphics.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);
                graphics.setPaint(Color.WHITE);
                graphics.fill(new Rectangle(0, 0, dimension.width, dimension.height));
                slide.draw(graphics);
                graphics.dispose();

                PDRectangle pageSize = new PDRectangle(dimension.width, dimension.height);
                PDPage page = new PDPage(pageSize);
                pdf.addPage(page);

                PDImageXObject imageObject = LosslessFactory.createFromImage(pdf, image);
                try (var content = new org.apache.pdfbox.pdmodel.PDPageContentStream(pdf, page)) {
                    content.drawImage(imageObject, 0, 0, pageSize.getWidth(), pageSize.getHeight());
                }
            }

            pdf.save(output);
            return output.toByteArray();
        }
    }
}
