package com.example.viewer.api;

import com.example.viewer.service.DocumentConversionService;
import com.example.viewer.service.DocumentConversionService.ConversionResult;
import com.example.viewer.service.UnsupportedFormatException;

import javax.inject.Inject;
import javax.ws.rs.Consumes;
import javax.ws.rs.POST;
import javax.ws.rs.Path;
import javax.ws.rs.Produces;
import javax.ws.rs.core.MediaType;
import javax.ws.rs.core.Response;
import java.util.Base64;

@Path("/convert")
@Consumes(MediaType.APPLICATION_JSON)
@Produces(MediaType.APPLICATION_JSON)
public class ConversionResource {

    @Inject
    private DocumentConversionService conversionService;

    @POST
    public Response convert(ConversionRequest request) {
        if (request == null || request.getPayload() == null || request.getPayload().isEmpty()) {
            return Response.status(Response.Status.BAD_REQUEST)
                    .type(MediaType.APPLICATION_JSON)
                    .entity(new ErrorResponse("Missing payload"))
                    .build();
        }

        try {
            byte[] input = Base64.getDecoder().decode(request.getPayload());
            ConversionResult result = conversionService.convertToPdf(input, request.getSourceMediaType());
            String encoded = Base64.getEncoder().encodeToString(result.getPdfData());
            ConversionResponse response = new ConversionResponse(
                    encoded,
                    result.getDetectedMediaType(),
                    result.getTargetMediaType()
            );
            return Response.ok(response).build();
        } catch (IllegalArgumentException e) {
            return Response.status(Response.Status.BAD_REQUEST)
                    .type(MediaType.APPLICATION_JSON)
                    .entity(new ErrorResponse("Payload is not valid base64 data"))
                    .build();
        } catch (UnsupportedFormatException e) {
            return Response.status(Response.Status.UNSUPPORTED_MEDIA_TYPE)
                    .type(MediaType.APPLICATION_JSON)
                    .entity(new ErrorResponse(e.getMessage()))
                    .build();
        } catch (Exception e) {
            return Response.serverError()
                    .type(MediaType.APPLICATION_JSON)
                    .entity(new ErrorResponse("Conversion failed: " + e.getMessage()))
                    .build();
        }
    }

    public static class ConversionRequest {
        private String payload;
        private String sourceMediaType;

        public String getPayload() {
            return payload;
        }

        public void setPayload(String payload) {
            this.payload = payload;
        }

        public String getSourceMediaType() {
            return sourceMediaType;
        }

        public void setSourceMediaType(String sourceMediaType) {
            this.sourceMediaType = sourceMediaType;
        }
    }

    public static class ConversionResponse {
        private String payload;
        private String sourceMediaType;
        private String targetMediaType;

        public ConversionResponse() {
        }

        public ConversionResponse(String payload, String sourceMediaType, String targetMediaType) {
            this.payload = payload;
            this.sourceMediaType = sourceMediaType;
            this.targetMediaType = targetMediaType;
        }

        public String getPayload() {
            return payload;
        }

        public void setPayload(String payload) {
            this.payload = payload;
        }

        public String getSourceMediaType() {
            return sourceMediaType;
        }

        public void setSourceMediaType(String sourceMediaType) {
            this.sourceMediaType = sourceMediaType;
        }

        public String getTargetMediaType() {
            return targetMediaType;
        }

        public void setTargetMediaType(String targetMediaType) {
            this.targetMediaType = targetMediaType;
        }
    }

    public static class ErrorResponse {
        private String message;

        public ErrorResponse() {
        }

        public ErrorResponse(String message) {
            this.message = message;
        }

        public String getMessage() {
            return message;
        }

        public void setMessage(String message) {
            this.message = message;
        }
    }
}
