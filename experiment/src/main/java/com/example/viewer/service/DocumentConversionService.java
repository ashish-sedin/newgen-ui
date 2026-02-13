package com.example.viewer.service;

import com.example.viewer.service.converters.DocxToPdfConverter;
import com.example.viewer.service.converters.ImageToPdfConverter;
import com.example.viewer.service.converters.PdfPassthroughConverter;
import com.example.viewer.service.converters.PptxToPdfConverter;
import com.example.viewer.service.converters.PlainTextToPdfConverter;
import com.example.viewer.service.converters.XlsxToPdfConverter;
import com.example.viewer.service.converters.MsDocToPdfConverter;
import org.apache.tika.Tika;

import javax.annotation.PostConstruct;
import javax.enterprise.context.ApplicationScoped;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;
import java.util.Objects;

@ApplicationScoped
public class DocumentConversionService {

    private final Tika tika = new Tika();
    private final Map<String, ToPdfConverter> converters = new HashMap<>();

    @PostConstruct
    void init() {
        try {
            register(new PdfPassthroughConverter());
            register(new ImageToPdfConverter());
            register(new DocxToPdfConverter());
            register(new PptxToPdfConverter());
            register(new XlsxToPdfConverter());
            register(new PlainTextToPdfConverter());
            register(new MsDocToPdfConverter());
        } catch (Exception e) {
            throw new IllegalStateException("Failed to initialize converters: " + e.getMessage(), e);
        }
    }

    private void register(ToPdfConverter converter) {
        for (String type : converter.supportedSourceMediaTypes()) {
            if (type == null || type.isBlank()) {
                continue;
            }
            String normalized = normalize(type);
            if (normalized == null) {
                continue;
            }
            converters.put(normalized, converter);
            String canonical = canonicalize(stripParameters(normalized));
            if (canonical != null) {
                converters.putIfAbsent(canonical, converter);
            }
        }
    }

    public ConversionResult convertToPdf(byte[] data, String declaredMediaType) throws IOException {
        Objects.requireNonNull(data, "data");
        ensureInitialized();

        String declaredType = declaredMediaType;
        String detectedType = tika.detect(data);

        String normalizedDeclared = normalize(declaredType);
        String normalizedDetected = normalize(detectedType);
        String declaredKey = canonicalize(stripParameters(normalizedDeclared));
        String detectedKey = canonicalize(stripParameters(normalizedDetected));

        String reportedMediaType = detectedType != null && !detectedType.isBlank()
                ? detectedType
                : (declaredType != null ? declaredType : "unknown");

        java.util.LinkedHashSet<ToPdfConverter> attempts = new java.util.LinkedHashSet<>();

        addIfNotNull(attempts, converters.get(declaredKey));
        addIfNotNull(attempts, converters.get(detectedKey));
        addIfNotNull(attempts, resolveConverter(declaredKey));
        addIfNotNull(attempts, resolveConverter(detectedKey));

        if (detectedKey != null && detectedKey.startsWith("image/")) {
            addIfNotNull(attempts, findByPrefix("image/"));
        }
        if (detectedKey != null && (detectedKey.startsWith("text/") || "application/x-tika-text".equals(detectedKey))) {
            addIfNotNull(attempts, findByPrefix("text/"));
        }

        addIfNotNull(attempts, converters.get("application/vnd.openxmlformats-officedocument.wordprocessingml.document"));
        addIfNotNull(attempts, converters.get("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"));
        addIfNotNull(attempts, converters.get("application/vnd.openxmlformats-officedocument.presentationml.presentation"));
        addIfNotNull(attempts, converters.get("application/msword"));
        addIfNotNull(attempts, converters.get("text/plain"));

        for (ToPdfConverter value : converters.values()) {
            addIfNotNull(attempts, value);
        }

        IOException lastException = null;
        for (ToPdfConverter attempt : attempts) {
            if (attempt == null) {
                continue;
            }
            try {
                byte[] pdf = attempt.convertToPdf(data);
                if (pdf != null) {
                    return new ConversionResult(pdf, reportedMediaType, "application/pdf");
                }
            } catch (UnsupportedOperationException ignored) {
                // try next converter
            } catch (IOException ex) {
                lastException = ex;
            }
        }

        if (lastException != null) {
            throw lastException;
        }

        throw new UnsupportedFormatException("Unsupported content type: " + reportedMediaType);
    }

    public static class ConversionResult {
        private final byte[] pdfData;
        private final String detectedMediaType;
        private final String targetMediaType;

        public ConversionResult(byte[] pdfData, String detectedMediaType, String targetMediaType) {
            this.pdfData = pdfData;
            this.detectedMediaType = detectedMediaType;
            this.targetMediaType = targetMediaType;
        }

        public byte[] getPdfData() {
            return pdfData;
        }

        public String getDetectedMediaType() {
            return detectedMediaType;
        }

        public String getTargetMediaType() {
            return targetMediaType;
        }
    }

    private String normalize(String mediaType) {
        return mediaType == null ? null : mediaType.trim().toLowerCase();
    }

    private String stripParameters(String mediaType) {
        if (mediaType == null) {
            return null;
        }
        int semicolon = mediaType.indexOf(';');
        if (semicolon > -1) {
            return mediaType.substring(0, semicolon).trim();
        }
        return mediaType;
    }

    private String canonicalize(String mediaType) {
        if (mediaType == null) {
            return null;
        }
        if (mediaType.startsWith("application/x-tika-ooxml")) {
            return "application/x-tika-ooxml";
        }
        if (mediaType.startsWith("application/x-tika-msoffice")) {
            return "application/x-tika-msoffice";
        }
        if ("image/x-png".equals(mediaType) || "image/png".equals(mediaType)) {
            return "image/png";
        }
        if ("image/pjpeg".equals(mediaType) || "image/jpg".equals(mediaType)) {
            return "image/jpeg";
        }
        if ("image/x-ms-bmp".equals(mediaType) || "image/x-bmp".equals(mediaType)) {
            return "image/bmp";
        }
        if ("application/x-tika-text".equals(mediaType)) {
            return "text/plain";
        }
        return mediaType;
    }

    private ToPdfConverter resolveConverter(String lookupKey) {
        ToPdfConverter converter = converters.get(lookupKey);
        if (converter != null) {
            return converter;
        }
        if (lookupKey == null) {
            return null;
        }
        if (lookupKey.startsWith("image/")) {
            return findByPrefix("image/");
        }
        if (lookupKey.startsWith("text/") || "application/x-tika-text".equals(lookupKey)) {
            return findByPrefix("text/");
        }
        if ("application/x-tika-ooxml".equals(lookupKey)) {
            return null; // handled by fallback
        }
        if ("application/x-tika-msoffice".equals(lookupKey)) {
            return null; // handled by fallback
        }
        return converter;
    }

    private void addIfNotNull(java.util.Set<ToPdfConverter> attempts, ToPdfConverter converter) {
        if (converter != null) {
            attempts.add(converter);
        }
    }

    private ToPdfConverter findByPrefix(String prefix) {
        if (prefix == null) {
            return null;
        }
        for (Map.Entry<String, ToPdfConverter> entry : converters.entrySet()) {
            if (entry.getKey().startsWith(prefix)) {
                return entry.getValue();
            }
        }
        return null;
    }

    private void ensureInitialized() {
        if (converters.isEmpty()) {
            init();
        }
    }
}
