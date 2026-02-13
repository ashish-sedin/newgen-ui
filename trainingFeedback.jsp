<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Training Feedback Form</title>
    <style>
        .container {
            width: 80%;
            margin: 20px auto;
            padding: 20px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }
        .loading {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            z-index: 1000;
        }
        .loading-content {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            background: white;
            padding: 20px;
            border-radius: 5px;
            text-align: center;
        }
        .spinner {
            border: 4px solid #f3f3f3;
            border-radius: 50%;
            border-top: 4px solid #3498db;
            width: 40px;
            height: 40px;
            margin: 10px auto;
            animation: spin 1s linear infinite;
        }
        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }
        .header {
            background-color: #0f4017;
            color: white;
            padding: 10px;
            margin: -20px -20px 20px -20px;
            border-radius: 5px 5px 0 0;
        }
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }
        input[type="text"] {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
            box-sizing: border-box;
        }
        .rating-group {
            margin: 20px 0;
        }
        .rating-row {
            display: flex;
            align-items: center;
            margin-bottom: 10px;
            padding: 10px;
            background-color: #f9f9f9;
        }
        .rating-label {
            flex: 1;
        }
        .radio-group {
            display: flex;
            gap: 15px;
        }
        .radio-label {
            display: flex;
            align-items: center;
            gap: 5px;
        }
        .legend {
            margin: 20px 0;
            padding: 10px;
            background-color: #f5f5f5;
            border-left: 4px solid #0f4017;
        }
        .legend p {
            margin: 5px 0;
        }
        .submit-btn {
            background-color: #0f4017;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
        }
        .submit-btn:hover {
            background-color: #0f4017;
        }
        .section-header {
            background-color: #f0f0f0;
            padding: 10px;
            margin: 20px 0 10px 0;
            border-left: 4px solid #0f4017;
        }
    </style>
    <script>
        function showLoading() {
            document.getElementById('loading').style.display = 'block';
            return true;
        }
    </script>
</head>
<body>
    <div id="loading" class="loading">
        <div class="loading-content">
            <div class="spinner"></div>
            <p>Processing your feedback...</p>
        </div>
    </div>

    <div class="container">
        <div class="header">
            <img src="images/logo.jpeg" alt="Company Logo" style="width: 260px; height: auto; float: left; margin-right: 10px;">
            <br>
            <h2>Training Feedback (L2)</h2>
        </div>
        
        <form id="feedbackForm" action="submitFeedback.jsp" method="POST" onsubmit="return showLoading();">
            <div class="form-group">
                <label for="trainingName">Training Name</label>
                <input type="text" id="trainingName" name="trainingName" required>
            </div>
            
            <div class="form-group">
                <label for="trainingDate">Training Date</label>
                <input type="date" id="trainingDate" name="trainingDate" required>
            </div>
            
            <div class="form-group">
                <label for="employeeCode">Participant Employee Code</label>
                <input type="text" id="employeeCode" name="employeeCode" required>
            </div>
            
            <div class="form-group">
                <label for="participantName">Name of the Participant</label>
                <input type="text" id="participantName" name="participantName" required>
            </div>

            <div class="legend">
                <p>1. Very Low = Don't know anything about this topic</p>
                <p>2. Low = Know very little about this topic</p>
                <p>3. Moderate = Know about this topic but there are more things to learn</p>
                <p>4. High = Have good knowledge but there are things to learn</p>
                <p>5. Very High = Know almost everything about this topic</p>
            </div>

            <div class="section-header">
                <h3>Before the Training Program</h3>
            </div>

            <div class="rating-group">
                <div class="rating-row">
                    <div class="rating-label">1. My awareness of the topics covered in the training program</div>
                    <div class="radio-group">
                        <label class="radio-label"><input type="radio" name="preAwareness" value="verylow">Very Low</label>
                        <label class="radio-label"><input type="radio" name="preAwareness" value="low">Low</label>
                        <label class="radio-label"><input type="radio" name="preAwareness" value="moderate">Moderate</label>
                        <label class="radio-label"><input type="radio" name="preAwareness" value="high">High</label>
                        <label class="radio-label"><input type="radio" name="preAwareness" value="veryhigh">Very High</label>
                    </div>
                </div>

                <div class="rating-row">
                    <div class="rating-label">2. My understanding of the key concepts covered in the training program</div>
                    <div class="radio-group">
                        <label class="radio-label"><input type="radio" name="preUnderstanding" value="verylow">Very Low</label>
                        <label class="radio-label"><input type="radio" name="preUnderstanding" value="low">Low</label>
                        <label class="radio-label"><input type="radio" name="preUnderstanding" value="moderate">Moderate</label>
                        <label class="radio-label"><input type="radio" name="preUnderstanding" value="high">High</label>
                        <label class="radio-label"><input type="radio" name="preUnderstanding" value="veryhigh">Very High</label>
                    </div>
                </div>

                <div class="rating-row">
                    <div class="rating-label">3. My confidence level in applying the knowledge on the job</div>
                    <div class="radio-group">
                        <label class="radio-label"><input type="radio" name="prepracticalability" value="verylow">Very Low</label>
                        <label class="radio-label"><input type="radio" name="prepracticalability" value="low">Low</label>
                        <label class="radio-label"><input type="radio" name="prepracticalability" value="moderate">Moderate</label>
                        <label class="radio-label"><input type="radio" name="prepracticalability" value="high">High</label>
                        <label class="radio-label"><input type="radio" name="prepracticalability" value="veryhigh">Very High</label>
                    </div>
                </div>
                <div class="rating-row">
                    <div class="rating-label">4. My ability to solve challenges faced in my work with respect to the areas covered in the training program</div>
                    <div class="radio-group">
                        <label class="radio-label"><input type="radio" name="preovercomming" value="verylow">Very Low</label>
                        <label class="radio-label"><input type="radio" name="preovercomming" value="low">Low</label>
                        <label class="radio-label"><input type="radio" name="preovercomming" value="moderate">Moderate</label>
                        <label class="radio-label"><input type="radio" name="preovercomming" value="high">High</label>
                        <label class="radio-label"><input type="radio" name="preovercomming" value="veryhigh">Very High</label>
                    </div>
                </div>
                <div class="rating-row">
                    <div class="rating-label">5. My ability to explain my peers the concepts covered in the training program</div>
                    <div class="radio-group">
                        <label class="radio-label"><input type="radio" name="prelearning" value="verylow">Very Low</label>
                        <label class="radio-label"><input type="radio" name="prelearning" value="low">Low</label>
                        <label class="radio-label"><input type="radio" name="prelearning" value="moderate">Moderate</label>
                        <label class="radio-label"><input type="radio" name="prelearning" value="high">High</label>
                        <label class="radio-label"><input type="radio" name="prelearning" value="veryhigh">Very High</label>
                    </div>
                </div>
            </div>

            <div class="section-header">
                <h3>After the Training Program</h3>
            </div>

            <div class="rating-group">
                <div class="rating-row">
                    <div class="rating-label">1. My awareness of the topics covered in the training program</div>
                    <div class="radio-group">
                        <label class="radio-label"><input type="radio" name="postAwareness" value="verylow">Very Low</label>
                        <label class="radio-label"><input type="radio" name="postAwareness" value="low">Low</label>
                        <label class="radio-label"><input type="radio" name="postAwareness" value="moderate">Moderate</label>
                        <label class="radio-label"><input type="radio" name="postAwareness" value="high">High</label>
                        <label class="radio-label"><input type="radio" name="postAwareness" value="veryhigh">Very High</label>
                    </div>
                </div>

                <div class="rating-row">
                    <div class="rating-label">2. My understanding of the key concepts covered in the training program</div>
                    <div class="radio-group">
                        <label class="radio-label"><input type="radio" name="postUnderstanding" value="verylow">Very Low</label>
                        <label class="radio-label"><input type="radio" name="postUnderstanding" value="low">Low</label>
                        <label class="radio-label"><input type="radio" name="postUnderstanding" value="moderate">Moderate</label>
                        <label class="radio-label"><input type="radio" name="postUnderstanding" value="high">High</label>
                        <label class="radio-label"><input type="radio" name="postUnderstanding" value="veryhigh">Very High</label>
                    </div>
                </div>

                <div class="rating-row">
                    <div class="rating-label">3. My confidence level in applying the knowledge on the job</div>
                    <div class="radio-group">
                        <label class="radio-label"><input type="radio" name="postpracticalability" value="verylow">Very Low</label>
                        <label class="radio-label"><input type="radio" name="postpracticalability" value="low">Low</label>
                        <label class="radio-label"><input type="radio" name="postpracticalability" value="moderate">Moderate</label>
                        <label class="radio-label"><input type="radio" name="postpracticalability" value="high">High</label>
                        <label class="radio-label"><input type="radio" name="postpracticalability" value="veryhigh">Very High</label>
                    </div>
                    
                </div>
                                <div class="rating-row">
                    <div class="rating-label">4. My ability to solve challenges faced in my work with respect to the areas covered in the training program</div>
                    <div class="radio-group">
                        <label class="radio-label"><input type="radio" name="postovercoming" value="verylow">Very Low</label>
                        <label class="radio-label"><input type="radio" name="postovercoming" value="low">Low</label>
                        <label class="radio-label"><input type="radio" name="postovercoming" value="moderate">Moderate</label>
                        <label class="radio-label"><input type="radio" name="postovercoming" value="high">High</label>
                        <label class="radio-label"><input type="radio" name="postovercoming" value="veryhigh">Very High</label>
                    </div>
                </div>
                <div class="rating-row">
                    <div class="rating-label">5. My ability to explain my peers the concepts covered in the training program</div>
                    <div class="radio-group">
                        <label class="radio-label"><input type="radio" name="postlearning" value="verylow">Very Low</label>
                        <label class="radio-label"><input type="radio" name="postlearning" value="low">Low</label>
                        <label class="radio-label"><input type="radio" name="postlearning" value="moderate">Moderate</label>
                        <label class="radio-label"><input type="radio" name="postlearning" value="high">High</label>
                        <label class="radio-label"><input type="radio" name="postlearning" value="veryhigh">Very High</label>
                    </div>
                </div>
            </div>

            <div style="text-align: center; margin-top: 20px;">
                <button type="submit" class="submit-btn">Submit Feedback</button>
            </div>
        </form>
    </div>
</body>
</html>
