package com.feedback.config;

import java.io.File;
import java.io.FileInputStream;
import java.io.InputStream;
import java.util.Properties;
import java.util.logging.Logger;

public class ConfigLoader {
    private static final Logger LOGGER = Logger.getLogger(ConfigLoader.class.getName());
    private static final Properties properties = new Properties();
    private static ConfigLoader instance;

    private ConfigLoader() {
        loadProperties();
    }

    public static synchronized ConfigLoader getInstance() {
        if (instance == null) {
            instance = new ConfigLoader();
        }
        return instance;
    }

    private void loadProperties() {
        try (InputStream input = getClass().getClassLoader().getResourceAsStream("config.properties")) {
            if (input == null) {
                // Try with different paths if the first attempt fails
                File configFile = new File(System.getProperty("jboss.server.config.dir"), "config.properties");
                if (configFile.exists()) {
                    try (FileInputStream fileInput = new FileInputStream(configFile)) {
                        properties.load(fileInput);
                        LOGGER.info("Configuration loaded successfully from " + configFile.getAbsolutePath());
                        return;
                    }
                }
                LOGGER.severe("Unable to find config.properties in classpath or config directory");
                return;
            }
            properties.load(input);
            LOGGER.info("Configuration loaded successfully from classpath");
        } catch (Exception e) {
            LOGGER.severe("Error loading configuration: " + e.getMessage());
            e.printStackTrace();
        }
    }

    public String getProperty(String key) {
        return properties.getProperty(key);
    }

    public String getProperty(String key, String defaultValue) {
        return properties.getProperty(key, defaultValue);
    }

    public String buildApiUrl() {
        String baseUrl = getProperty("api.base.url");
        String engineName = getProperty("api.engine.name");
        String userName = getProperty("api.username");
        String userExist = getProperty("api.user.exist");
        
        return String.format("%s?engineName=%s&userName=%s&UserExist=%s",
            baseUrl, engineName, userName, userExist);
    }
}
