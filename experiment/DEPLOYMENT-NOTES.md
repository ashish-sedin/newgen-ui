# Binary Viewer Deployment Notes

This project already contains the fully configured API and viewer UI. To make it easier to deploy without touching the existing source files, follow these steps when you promote the generated WAR to your JBoss EAP 7.4 environment.

---

## 1. Build the WAR

From the project root run:

```bat
build.bat
```

The command produces `target\binary-viewer-1.0.0-SNAPSHOT.war` and leaves the original source tree untouched.

---

## 2. Deploy to JBoss EAP 7.4

1. Copy the WAR into `standalone/deployments/` on the server.
2. Wait for the `Deployed "binary-viewer-1.0.0-SNAPSHOT.war"` message in `server.log`.
3. No additional configuration files are required; the WAR is self-contained.

---

## 3. URLs to Use

| Purpose | URL (relative to server root) |
| --- | --- |
| Viewer UI | `/binary-viewer-1.0.0-SNAPSHOT/index.jsp` |
| REST convert endpoint (POST) | `/binary-viewer-1.0.0-SNAPSHOT/api/convert` |
| REST viewer render endpoint (POST, returns PDF stream) | `/binary-viewer-1.0.0-SNAPSHOT/api/viewer/render` |

For the workflow screen shown in the reference image, set **URL to Open** to:

```
binary-viewer-1.0.0-SNAPSHOT/index.jsp
```

This opens the modal viewer page that can display Base64 payloads for PDF, DOCX, XLSX, PPTX, and common image formats.

---

## 4. Sample Payload Shape

### `/api/convert`

```json
{
  "payload": "<base64-encoded source>",
  "sourceMediaType": "application/vnd.openxmlformats-officedocument.wordprocessingml.document"
}
```

### `/api/viewer/render`

Same request body, but the response is an inline PDF stream suitable for embedding in iframes.

---

No existing files were changed to produce this document. Use it as a quick reference when deploying or wiring the application into your modal workflow.
