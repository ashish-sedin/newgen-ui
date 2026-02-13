<%@ page import="java.sql.*, com.feedback.config.ConfigLoader" %>
<%!
  ConfigLoader appConfig = ConfigLoader.getInstance();
%>
<%
  String trainingName = request.getParameter("trainingName");
  String trainingDate = request.getParameter("trainingDate");
  String employeeCode = request.getParameter("employeeCode");
  String participantName = request.getParameter("participantName");
  String preAwareness = request.getParameter("preAwareness");
  String preUnderstanding = request.getParameter("preUnderstanding");
  String prepracticalability = request.getParameter("prepracticalability");
  String preovercomming = request.getParameter("preovercomming");
  String prelearning = request.getParameter("prelearning");
  String postAwareness = request.getParameter("postAwareness");
  String postUnderstanding = request.getParameter("postUnderstanding");
  String postpracticalability = request.getParameter("postpracticalability");
  String postovercoming = request.getParameter("postovercoming");
  String postlearning = request.getParameter("postlearning");

  // TODO: Add input validation and sanitization here

  String url = appConfig.getProperty("spring.datasource.url");
  String user = appConfig.getProperty("spring.datasource.username");
  String pass = appConfig.getProperty("spring.datasource.password");

  try {
    Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
    DriverManager.registerDriver(new com.microsoft.sqlserver.jdbc.SQLServerDriver());
    try (Connection con = DriverManager.getConnection(url, user, pass);
         PreparedStatement ps = con.prepareStatement(
             "insert into ng_FBFL2 (trainingname,trainingdate,empCode,nameofparticipant,before_awareness,before_knowledge,before_practicalability,before_overcomingbarriers,before_transferoflearning,after_awareness,after_knowledge,after_practicalability,after_overcomongbarriers,after_transferoflearning) values (?,?,?,?,?,?,?,?,?,?,?,?,?,?)")) {

      

      ps.setString(1, trainingName);
      ps.setString(2, trainingDate);
      ps.setString(3, employeeCode);
      ps.setString(4, participantName);
      ps.setString(5, preAwareness);
      ps.setString(6, preUnderstanding);
      ps.setString(7, prepracticalability);
      ps.setString(8, preovercomming);
      ps.setString(9, prelearning);
      ps.setString(10, postAwareness);
      ps.setString(11, postUnderstanding);
      ps.setString(12, postpracticalability);
      ps.setString(13, postovercoming);
      ps.setString(14, postlearning);

      int count = ps.executeUpdate();

      if (count > 0) {
%>
        <p>Thank you for your feedback!</p>
<%
      } else {
%>
        <p>Sorry, we could not submit your feedback. Please try again.</p>
<%
      }
    }
  } catch (Exception e) {
    // Log the exception
    e.printStackTrace(); // This will print the stack trace to System.err (server console)
    // For now, redirect to a generic error page
    response.sendRedirect("error.jsp");
  }
%>
