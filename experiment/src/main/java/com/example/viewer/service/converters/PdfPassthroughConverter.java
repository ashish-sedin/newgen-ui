package com.example.viewer.service.converters;

import com.example.viewer.service.ToPdfConverter;

import java.io.IOException;
import java.util.Collections;
import java.util.Set;

public class PdfPassthroughConverter implements ToPdfConverter {

    private static final Set<String> TYPES = Collections.singleton("application/pdf");

    @Override
    public Set<String> supportedSourceMediaTypes() {
        return TYPES;
    }

    @Override
    public byte[] convertToPdf(byte[] data) throws IOException {
        return data;
    }
}
