<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.net.*" %>
<%@ page import="java.io.*" %>
<%@ page import="javax.xml.parsers.*" %>
<%@ page import="org.w3c.dom.*" %>
<%@ page import="java.util.logging.Logger" %>
<%@ page import="com.feedback.config.ConfigLoader" %>
<%!
                    if (dir.exists() && dir.isDirectory()) {
                        jbossLogDir = path;
                        System.out.println("Found valid JBoss log directory: " + jbossLogDir);
                        break;
                    }
                }
            }
            
            if (jbossLogDir == null) {
                throw new Exception("Could not find a valid JBoss log directory");
            }
            
            // Set up feedback logs directory with absolute path
            File logsDir = new File(jbossLogDir, LOG_FOLDER).getAbsoluteFile();
            System.out.println("\nLog Directory Setup:");
            System.out.println("Full path: " + logsDir.getAbsolutePath());
            System.out.println("Parent exists: " + logsDir.getParentFile().exists());
            System.out.println("Parent writable: " + logsDir.getParentFile().canWrite());
            System.out.println("Attempting to create directory structure...");
            
            // Create directory with full permissions
            if (!logsDir.exists()) {
                boolean created = logsDir.mkdirs(); // Use mkdirs() to create parent directories if needed
                System.out.println("Directory created: " + created);
                if (created) {
                    logsDir.setWritable(true, false);
                    logsDir.setReadable(true, false);
                    logsDir.setExecutable(true, false);
                    System.out.println("Permissions set on directory");
                } else {
                    System.out.println("Failed to create directory. Checking if parent is writable...");
                    File parent = logsDir.getParentFile();
                    System.out.println("Parent path: " + parent.getAbsolutePath());
                    System.out.println("Parent exists: " + parent.exists());
                    System.out.println("Parent writable: " + parent.canWrite());
                }
            }
            
            // Create a simple log file
            File logFile = new File(logsDir, "feedback.log");
            System.out.println("\nLog File Setup:");
            System.out.println("Log file path: " + logFile.getAbsolutePath());
            
            // Create the file if it doesn't exist
            if (!logFile.exists()) {
                logFile.createNewFile();
                logFile.setWritable(true, false);
                System.out.println("Log file created and made writable");
            }
            
            // Set up file handler
            FileHandler fileHandler = new FileHandler(logFile.getAbsolutePath(), true);
            
            // Create formatter for better visibility
            SimpleFormatter formatter = new SimpleFormatter() {
                private static final String format = "[%1$tF %1$tT] [%2$-7s] %3$s %n";
                @Override
                public synchronized String format(LogRecord lr) {
                    return String.format(format,
                        new Date(lr.getMillis()),
                        lr.getLevel().getLocalizedName(),
                        lr.getMessage()
                    );
                }
            };
            
            fileHandler.setFormatter(formatter);
            fileHandler.setLevel(Level.ALL);
            
            // Configure logger
            tempLogger.setLevel(Level.ALL);
            tempLogger.addHandler(fileHandler);
            
            // Also log to server.log
            tempLogger.setUseParentHandlers(true);
            
            System.out.println("Logger setup complete");
            System.out.println("============ Logging Setup End ============");
            
            tempLogger.info("Log file initialized in: " + logsDir.getAbsolutePath());
            return tempLogger;
        } catch (Exception setupError) {
            System.out.println("============ Logging Setup Error ============");
            System.out.println("Error setting up logger: " + setupError.getMessage());
            setupError.printStackTrace(System.out);
            
            // Print diagnostic information
            File currentDir = new File(".");
            System.out.println("\nDiagnostic Information:");
            System.out.println("Current directory: " + currentDir.getAbsolutePath());
            System.out.println("Current directory writable: " + currentDir.canWrite());
            System.out.println("Java temp dir: " + System.getProperty("java.io.tmpdir"));
            System.out.println("OS Name: " + System.getProperty("os.name"));
            System.out.println("User Name: " + System.getProperty("user.name"));
            System.out.println("==========================================");
            
            // Create a basic logger that writes to server.log
            tempLogger.setLevel(Level.ALL);
            tempLogger.setUseParentHandlers(true);
            return tempLogger;
        }
    }
    
    // Constants
    private static final int CONNECT_TIMEOUT = 10000; // 10 seconds
    private static final int READ_TIMEOUT = 10000;    // 10 seconds
    private static final ConfigLoader configLoader = ConfigLoader.getInstance();
    
    // Helper method to extract session ID from XML
    private String extractSessionId(String xmlResponse) throws Exception {
        if (xmlResponse == null || xmlResponse.trim().isEmpty()) {
            LOGGER.severe("Empty XML response received");
            throw new Exception("Empty XML response");
        }

        LOGGER.info("Received XML Response: " + xmlResponse);

        try {
            DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
            factory.setFeature(javax.xml.XMLConstants.FEATURE_SECURE_PROCESSING, true);
            DocumentBuilder builder = factory.newDocumentBuilder();
            Document document = builder.parse(new ByteArrayInputStream(xmlResponse.getBytes("UTF-8")));

            // Check for error code first
            NodeList mainCodeNodes = document.getElementsByTagName("MainCode");
            if (mainCodeNodes.getLength() > 0) {
                String mainCode = mainCodeNodes.item(0).getTextContent();
                if (!"0".equals(mainCode)) {
                    throw new Exception("API returned error code: " + mainCode);
                }
            }

            // Extract session ID
            NodeList sessionNodes = document.getElementsByTagName("SessionId");
            if (sessionNodes.getLength() > 0) {
                return sessionNodes.item(0).getTextContent();
            }
            throw new Exception("SessionId not found in response");
        } catch (Exception e) {
            LOGGER.severe("Error parsing XML: " + e.getMessage());
            throw e;
        }
    }
%>
<%
    String sessionId = "";
    String errorMessage = null;
    HttpURLConnection conn = null;

    try {
        // Prepare to make POST request
        String apiUrl = configLoader.buildApiUrl();
        LOGGER.info("Initiating POST request to " + apiUrl);

        // Create URL object and open connection
        URL url = new URL(apiUrl);
        conn = (HttpURLConnection) url.openConnection();

        // Configure connection for POST request
        conn.setRequestMethod("POST");
        conn.setConnectTimeout(CONNECT_TIMEOUT);
        conn.setReadTimeout(READ_TIMEOUT);
        conn.setRequestProperty("User-Agent", configLoader.getProperty("api.header.user.agent"));
        conn.setRequestProperty("Accept", configLoader.getProperty("api.header.accept"));
        conn.setRequestProperty("Accept-Encoding", configLoader.getProperty("api.header.accept.encoding"));
        conn.setRequestProperty("Connection", configLoader.getProperty("api.header.connection"));
        conn.setRequestProperty("password", configLoader.getProperty("api.password"));
        conn.setDoInput(true);

        // No request body needed as parameters are in URL

        // Log request details
        LOGGER.info("\nAPI Request Details:\n" +
                   "----------------------------------------\n" +
                   "URL: " + apiUrl + "\n" +
                   "Method: POST\n" +
                   "Headers:\n" +
                   "User-Agent: " + conn.getRequestProperty("User-Agent") + "\n" +
                   "Accept: " + conn.getRequestProperty("Accept") + "\n" +
                   "Accept-Encoding: " + conn.getRequestProperty("Accept-Encoding") + "\n" +
                   "Connection: " + conn.getRequestProperty("Connection") + "\n" +
                   "Password: " + conn.getRequestProperty("password") + "\n" +
                   "----------------------------------------");
        
        // Check if response code is success
        int responseCode = conn.getResponseCode();
        if (responseCode != HttpURLConnection.HTTP_OK) {
            throw new Exception("API request failed with response code: " + responseCode);
        }
        
        // Read the response
        BufferedReader reader = new BufferedReader(new InputStreamReader(conn.getInputStream(), "UTF-8"));
        StringBuilder responseBuilder = new StringBuilder();
        String line;
        
        while ((line = reader.readLine()) != null) {
            responseBuilder.append(line);
        }
        reader.close();
        
        // Log full XML response
        String xmlResponse = responseBuilder.toString();
        LOGGER.info("\nAPI Response XML:\n" +
                   "----------------------------------------\n" +
                   xmlResponse + "\n" +
                   "----------------------------------------");
        
        // Extract session ID from response
        sessionId = extractSessionId(responseBuilder.toString());
        LOGGER.info("Successfully retrieved session ID: " + sessionId);
        
    } catch (SocketTimeoutException e) {
        errorMessage = "The server is taking too long to respond. Please try again later.";
        LOGGER.severe("Timeout error: " + e.getMessage());
    } catch (UnknownHostException e) {
        errorMessage = "Unable to connect to the server. Please check your network connection.";
        LOGGER.severe("Network error: " + e.getMessage());
    } catch (Exception e) {
        errorMessage = "An error occurred while processing your request: " + e.getMessage();
        LOGGER.severe("Error processing request: " + e.getMessage());
        
        // Try to get error stream if available
        try {
            if (conn != null && conn.getErrorStream() != null) {
                BufferedReader errorReader = new BufferedReader(new InputStreamReader(conn.getErrorStream()));
                StringBuilder errorResponse = new StringBuilder();
                String errorLine;
                
                while ((errorLine = errorReader.readLine()) != null) {
                    errorResponse.append(errorLine);
                }
                errorReader.close();
                
                LOGGER.severe("Server error response: " + errorResponse.toString());
                errorMessage += "\nServer response: " + errorResponse.toString();
                
                LOGGER.severe("\nError Response:\n" +
                          "----------------------------------------\n" +
                          errorResponse.toString() + "\n" +
                          "----------------------------------------");
            }
        } catch (IOException ex) {
            LOGGER.severe("Could not read error stream: " + ex.getMessage());
            System.out.println("Failed to read error stream: " + ex.getMessage());
        }
    }
    
    // Store results in request attributes
    request.setAttribute("sessionId", sessionId);
    request.setAttribute("errorMessage", errorMessage);
    
    // Store all form parameters
    java.util.Enumeration<String> params = request.getParameterNames();
    while(params.hasMoreElements()) {
        String paramName = params.nextElement();
        request.setAttribute(paramName, request.getParameter(paramName));
    }
    
    // Forward to the appropriate page
    String targetPage = "processFeedback.jsp";
    RequestDispatcher dispatcher = request.getRequestDispatcher(targetPage);
    dispatcher.forward(request, response);
%>
