package com.example.viewer.web;

import com.example.viewer.api.ConversionResource;
import com.example.viewer.service.DocumentConversionService;
import com.example.viewer.service.DocumentConversionService.ConversionResult;
import com.example.viewer.service.UnsupportedFormatException;

import javax.inject.Inject;
import javax.json.Json;
import javax.json.JsonObject;
import javax.json.JsonObjectBuilder;
import javax.json.JsonReader;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.Base64;

public class ConversionServlet extends HttpServlet {

    @Inject
    private DocumentConversionService conversionService;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        JsonObject requestBody;
        try (JsonReader reader = Json.createReader(req.getInputStream())) {
            requestBody = reader.readObject();
        } catch (Exception ex) {
            writeError(resp, HttpServletResponse.SC_BAD_REQUEST, "Invalid JSON payload");
            return;
        }

        String payload = requestBody.getString("payload", null);
        String sourceMediaType = requestBody.getString("sourceMediaType", null);

        if (payload == null || payload.isEmpty()) {
            writeError(resp, HttpServletResponse.SC_BAD_REQUEST, "Missing payload");
            return;
        }

        byte[] decoded;
        try {
            decoded = Base64.getDecoder().decode(payload);
        } catch (IllegalArgumentException ex) {
            writeError(resp, HttpServletResponse.SC_BAD_REQUEST, "Payload is not valid base64 data");
            return;
        }

        try {
            ConversionResult result = conversionService.convertToPdf(decoded, sourceMediaType);
            JsonObjectBuilder builder = Json.createObjectBuilder()
                    .add("payload", Base64.getEncoder().encodeToString(result.getPdfData()))
                    .add("sourceMediaType", result.getDetectedMediaType())
                    .add("targetMediaType", result.getTargetMediaType());

            resp.setContentType("application/json");
            try (PrintWriter writer = resp.getWriter()) {
                writer.write(builder.build().toString());
            }
        } catch (UnsupportedFormatException ex) {
            writeError(resp, HttpServletResponse.SC_UNSUPPORTED_MEDIA_TYPE, ex.getMessage());
        } catch (Exception ex) {
            writeError(resp, HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Conversion failed: " + ex.getMessage());
        }
    }

    private void writeError(HttpServletResponse resp, int status, String message) throws IOException {
        resp.setStatus(status);
        resp.setContentType("application/json");
        JsonObject error = Json.createObjectBuilder()
                .add("message", message)
                .build();
        try (PrintWriter writer = resp.getWriter()) {
            writer.write(error.toString());
        }
    }
}
