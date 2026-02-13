## Binary Viewer

This project exposes REST endpoints and a simple JSP-based UI for converting Base64-encoded documents to PDF so they can be viewed inline. It targets JBoss EAP 7.4 running on JDK 11.

### Build Requirements

- Windows environment with PowerShell (included on modern Windows).
- JDK 11 installed at `C:\Program Files\Java\jdk-11` (the included `build.bat` assumes this path).
- Internet access so Maven can be downloaded automatically on first run.

### Building the WAR

1. Open a `cmd.exe` window.
2. Navigate to this project directory.
3. Run:

   ```bat
   build.bat
   ```

   The script will:

   - Validate `JAVA_HOME` at `C:\Program Files\Java\jdk-11`.
   - Download Apache Maven 3.9.6 into `tools\` if it is not already present.
   - Execute `mvn clean package`.

4. After a successful build, the deployable artifact is located at `target\binary-viewer.war`.

### Deployment Notes

- Deploy the generated WAR to your JBoss EAP 7.4 instance.
- Ensure the application server runs with `-Djava.awt.headless=true` so the PPTX/XLSX rendering routines operate reliably.
- REST endpoints:
  - `POST /api/convert` – Accepts a JSON payload with Base64 data, converts supported formats (PDF, DOCX, PPTX, XLSX, common images) to PDF, and returns the converted content in Base64.
  - `POST /api/viewer/render` – Accepts the same payload and streams the rendered PDF directly.
- The JSP viewer is available at `/index.jsp`. Paste Base64 data and optional media type to preview the converted document.
