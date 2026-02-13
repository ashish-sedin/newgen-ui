<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Binary Viewer</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 1rem 2rem; }
        textarea { width: 100%; height: 200px; }
        iframe { width: 100%; height: 600px; border: 1px solid #999; margin-top: 1rem; }
        label { display: block; margin-top: 1rem; }
        button { margin-top: 1rem; padding: 0.5rem 1rem; }
        .status { margin-top: 1rem; color: #c00; }
    </style>
</head>
<body>
<h1>Binary Viewer</h1>
<p>Paste a Base64 payload and optionally specify the source media type to preview it as PDF.</p>
<form id="viewer-form">
    <label>
        Source media type (optional, for example <code>application/pdf</code> or <code>image/png</code>):
        <input type="text" id="mediaType" placeholder="application/pdf">
    </label>
    <label>
        Base64 payload:
        <textarea id="payload" required></textarea>
    </label>
    <button type="submit">Render</button>
</form>
<div class="status" id="status"></div>
<iframe id="viewer" title="Preview"></iframe>

<script>
    const form = document.getElementById('viewer-form');
    const status = document.getElementById('status');
    const viewer = document.getElementById('viewer');

    form.addEventListener('submit', async (event) => {
        event.preventDefault();
        status.textContent = 'Rendering...';

        const payload = document.getElementById('payload').value.trim();
        const mediaType = document.getElementById('mediaType').value.trim();

        if (!payload) {
            status.textContent = 'Payload is required';
            return;
        }

        try {
            const response = await fetch('<%= request.getContextPath() %>/api/viewer/render', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    payload,
                    sourceMediaType: mediaType || null
                })
            });

            if (!response.ok) {
                const bodyText = await response.text();
                let message = 'Failed to render payload';
                if (bodyText) {
                    try {
                        const parsed = JSON.parse(bodyText);
                        if (parsed && parsed.message) {
                            message = parsed.message;
                        } else {
                            message = bodyText;
                        }
                    } catch {
                        message = bodyText;
                    }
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
    });
</script>
</body>
</html>
