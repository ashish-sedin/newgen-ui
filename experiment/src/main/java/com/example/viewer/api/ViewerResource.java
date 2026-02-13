package com.example.viewer.api;

import com.example.viewer.service.DocumentConversionService;
import com.example.viewer.service.UnsupportedFormatException;

import javax.inject.Inject;
import javax.ws.rs.Consumes;
import javax.ws.rs.POST;
import javax.ws.rs.Path;
import javax.ws.rs.Produces;
import javax.ws.rs.core.MediaType;
import javax.ws.rs.core.Response;
import javax.ws.rs.core.StreamingOutput;
import java.io.OutputStream;
import java.util.Base64;

@Path("/viewer")
public class ViewerResource {

    @Inject
    private DocumentConversionService conversionService;

    @POST
    @Path("/render")
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces("application/pdf")
    public Response render(ViewerRequest request) {
        if (request == null || request.getPayload() == null || request.getPayload().isEmpty()) {
            return Response.status(Response.Status.BAD_REQUEST)
                    .type(MediaType.APPLICATION_JSON)
                    .entity(new ConversionResource.ErrorResponse("Missing payload"))
                    .build();
        }

        byte[] source;
        try {
            source = Base64.getDecoder().decode(request.getPayload());
        } catch (IllegalArgumentException e) {
            return Response.status(Response.Status.BAD_REQUEST)
                    .type(MediaType.APPLICATION_JSON)
                    .entity(new ConversionResource.ErrorResponse("Payload is not valid base64 data"))
                    .build();
        }

        try {
            var result = conversionService.convertToPdf(source, request.getSourceMediaType());
            StreamingOutput stream = output -> writePdf(output, result.getPdfData());
            return Response.ok(stream, "application/pdf")
                    .header("Content-Disposition", "inline; filename=\"preview.pdf\"")
                    .build();
        } catch (UnsupportedFormatException e) {
            return Response.status(Response.Status.UNSUPPORTED_MEDIA_TYPE)
                    .type(MediaType.APPLICATION_JSON)
                    .entity(new ConversionResource.ErrorResponse(e.getMessage()))
                    .build();
        } catch (Exception e) {
            return Response.serverError()
                    .type(MediaType.APPLICATION_JSON)
                    .entity(new ConversionResource.ErrorResponse("Rendering failed: " + e.getMessage()))
                    .build();
        }
    }

    private void writePdf(OutputStream outputStream, byte[] data) throws java.io.IOException {
        outputStream.write(data);
        outputStream.flush();
    }

    public static class ViewerRequest {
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
}
