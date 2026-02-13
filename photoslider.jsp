<%@ page import="java.io.File" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Image Slider</title>
    <style>
        .slider-container {
            width: 450px;
            height: 225px;
            border: 1px solid #ccc;
            overflow: hidden;
            position: relative;
        }
        .slider-image {
            width: 100%;
            height: 100%;
            object-fit: cover;
            position: absolute;
            opacity: 0;
            transition: opacity 1s ease-in-out;
        }
        .slider-image.active {
            opacity: 1;
        }
    </style>
</head>
<body>

    <div class="slider-container">
        <% 
            String path = application.getRealPath("/photoslider");
            File folder = new File(path);
            File[] listOfFiles = folder.listFiles();
            List<String> images = new ArrayList<>();
            if (listOfFiles != null) {
                for (File file : listOfFiles) {
                    if (file.isFile()) {
                        images.add("photoslider/" + file.getName());
                    }
                }
            }

            for (int i = 0; i < images.size(); i++) {
                String image = images.get(i);
        %>
            <img class="slider-image <%= i == 0 ? "active" : "" %>" src="<%= image %>" alt="Slider Image">
        <% 
            }
        %>
    </div>

    <script>
        let images = document.querySelectorAll('.slider-image');
        let currentImage = 0;

        function changeImage() {
            if (images.length > 0) {
                images[currentImage].classList.remove('active');
                currentImage = (currentImage + 1) % images.length;
                images[currentImage].classList.add('active');
            }
        }

        setInterval(changeImage, 3000);
    </script>

</body>
</html>
