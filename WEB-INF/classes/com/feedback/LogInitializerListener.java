package com.feedback;

import javax.servlet.ServletContextListener;
import javax.servlet.ServletContextEvent;
import javax.servlet.annotation.WebListener;
import java.io.File;
import java.util.logging.*;

@WebListener
public class LogInitializerListener implements ServletContextListener {
    
    @Override
    public void contextInitialized(ServletContextEvent sce) {
        try {
            // Get JBoss server log directory
            String jbossHome = System.getProperty("jboss.server.log.dir");
            if (jbossHome == null) {
                jbossHome = System.getProperty("jboss.server.base.dir", ".") + File.separator + "log";
            }
            System.out.println("JBoss log directory: " + jbossHome);
            
            // Create logs directory with full path
            File logsDir = new File(jbossHome + File.separator + "testlogs for feedback");
            if (!logsDir.exists()) {
                boolean created = logsDir.mkdirs(); // Use mkdirs() instead of mkdir()
                if (created) {
                    System.out.println("Successfully created log directory: " + logsDir.getAbsolutePath());
                } else {
                    System.err.println("Failed to create log directory: " + logsDir.getAbsolutePath());
                    System.err.println("Directory writable: " + new File(jbossHome).canWrite());
                }
            } else {
                System.out.println("Log directory already exists at: " + logsDir.getAbsolutePath());
            }
            
            // Set system property for JSP pages to use
            System.setProperty("feedback.log.dir", logsDir.getAbsolutePath());
        } catch (Exception e) {
            System.err.println("Error creating log directory: " + e.getMessage());
            e.printStackTrace();
        }
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        // Cleanup if needed
    }
}
