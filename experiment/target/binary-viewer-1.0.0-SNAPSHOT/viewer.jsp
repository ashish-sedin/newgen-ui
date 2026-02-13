<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%!
    private String escapeHtml(String value) {
        if (value == null) {
            return "";
        }
        return value.replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;");
    }

    private String escapeForJs(String value) {
        if (value == null) {
            return null;
        }
        return value.replace("\\", "\\\\")
                .replace("'", "\\'")
                .replace("\r", "\\r")
                .replace("\n", "\\n");
    }
%>
<%
    String payload = request.getParameter("payload");
    String mediaType = request.getParameter("mediaType");

    if (payload == null || payload.isEmpty()) {
        out.println("<div style='font-family:Arial,sans-serif; padding:1rem;'>");
        out.println("<p style='color:#c00;margin:0 0 0.5rem;'>Missing required query parameter "
                + "<code>payload</code>.</p>");
        out.println("<p style='margin:0 0 0.5rem;'>Parameters received from the caller:</p>");
        out.println("<ul style='padding-left:1.2rem;margin:0;'>");
        java.util.Map<String, String[]> params = request.getParameterMap();
        if (params.isEmpty()) {
            out.println("<li><em>None</em></li>");
        } else {
            for (java.util.Map.Entry<String, String[]> entry : params.entrySet()) {
                String key = escapeHtml(entry.getKey());
                String[] values = entry.getValue();
                String valueText = (values == null || values.length == 0)
                        ? ""
                        : escapeHtml(String.join(", ", values));
                out.println("<li><strong>" + key + "</strong> = <code>" + valueText + "</code></li>");
            }
        }
        out.println("</ul>");
        out.println("<p style='margin-top:0.5rem;'>Ensure the payload is supplied as a Base64 string "
                + "via <code>?payload=...</code> (and optionally <code>&amp;mediaType=...</code>).</p>");
        out.println("</div>");
        return;
    }

    String payloadForJs = escapeForJs(payload);
    String mediaTypeForJs = escapeForJs(mediaType);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Document Preview</title>
    <style>
        body { margin: 0; font-family: Arial, sans-serif; display: flex; flex-direction: column; height: 100vh; }
        .status { padding: 0.5rem 1rem; color: #c00; }
        iframe { flex: 1 1 auto; width: 100%; border: none; }
    </style>
</head>
<body>
<div id="status" class="status"></div>
<iframe id="viewer" title="Preview"></iframe>

<script>
    const status = document.getElementById('status');
    const viewer = document.getElementById('viewer');

    (async () => {
        try {
            const response = await fetch('<%= request.getContextPath() %>/api/viewer/render', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({
                    payload: '<%= payloadForJs %>',
                    sourceMediaType: <%= mediaTypeForJs == null ? "null" : "'" + mediaTypeForJs + "'" %>
                })
            });

            if (!response.ok) {
                const text = await response.text();
                let message = text || 'Failed to render payload';
                try {
                    const parsed = JSON.parse(text);
                    if (parsed && parsed.message) {
                        message = parsed.message;
                    }
                } catch (_) {
                    // ignore JSON parse errors, fall back to raw text
                }
                status.textContent = message;
                return;
            }

            const blob = await response.blob();
            const url = URL.createObjectURL(blob);
            viewer.src = url;
            status.textContent = '';
        } catch (err) {
            status.textContent = err.message || 'Unexpected error';
        }
    })();
</script>
</body>
</html>
