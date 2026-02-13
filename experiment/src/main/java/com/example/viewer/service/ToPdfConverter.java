package com.example.viewer.service;

import java.io.IOException;
import java.util.Set;

public interface ToPdfConverter {

    Set<String> supportedSourceMediaTypes();

    byte[] convertToPdf(byte[] data) throws IOException;
}
