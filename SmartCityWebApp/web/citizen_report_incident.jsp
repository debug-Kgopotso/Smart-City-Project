<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Report Incident</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Arial, sans-serif; background: #f8f9fa; }
        .header {
            background: white;
            padding: 20px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 2px solid #e67e22;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }
        .header h1 { font-size: 24px; color: #2d2d2d; }
        .header h1 span { color: #e67e22; }
        .header a {
            color: #e67e22;
            text-decoration: none;
            padding: 8px 20px;
            border: 2px solid #e67e22;
            border-radius: 25px;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        .header a:hover { background: #e67e22; color: white; }
        .container { max-width: 700px; margin: 40px auto; padding: 0 20px; }
        .form-container {
            background: white;
            padding: 40px;
            border-radius: 15px;
            border: 1px solid #f0f0f0;
            box-shadow: 0 2px 15px rgba(0,0,0,0.06);
        }
        .form-container h2 { color: #2d2d2d; font-size: 24px; margin-bottom: 5px; }
        .form-container h2 span { color: #e67e22; }
        .form-container .sub { color: #7f8c8d; font-size: 14px; margin-bottom: 25px; }
        .form-group { margin-bottom: 18px; }
        .form-group label {
            display: block;
            font-weight: 600;
            margin-bottom: 6px;
            color: #2d2d2d;
            font-size: 13px;
        }
        .form-group input, .form-group select, .form-group textarea {
            width: 100%;
            padding: 11px 15px;
            border: 2px solid #ecf0f1;
            border-radius: 10px;
            font-size: 14px;
            transition: all 0.3s ease;
            background: #fafafa;
            font-family: inherit;
        }
        .form-group input:focus, .form-group select:focus, .form-group textarea:focus {
            outline: none;
            border-color: #e67e22;
            background: white;
            box-shadow: 0 0 0 3px rgba(230, 126, 34, 0.1);
        }
        .form-group textarea { resize: vertical; min-height: 100px; }
        .form-group .input-hint {
            font-size: 12px;
            color: #95a5a6;
            margin-top: 4px;
            display: block;
        }
        .location-section {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 18px;
            border: 1px solid #ecf0f1;
        }
        .location-section h3 {
            color: #2d2d2d;
            font-size: 14px;
            margin-bottom: 12px;
        }
        .location-section .btn-location {
            padding: 10px 20px;
            background: #3498db;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        .location-section .btn-location:hover {
            background: #2980b9;
            transform: translateY(-2px);
        }
        .location-section .btn-location:disabled {
            background: #bdc3c7;
            cursor: not-allowed;
            transform: none;
        }
        .location-info {
            margin-top: 10px;
            padding: 10px;
            background: white;
            border-radius: 8px;
            border: 1px solid #ecf0f1;
            font-size: 13px;
            color: #2d2d2d;
            display: none;
        }
        .location-info.show { display: block; }
        .location-info .coord { color: #e67e22; font-weight: 600; }
        .location-info .status-msg { color: #27ae60; font-weight: 600; }
        .image-preview {
            margin-top: 10px;
            display: none;
        }
        .image-preview.show { display: block; }
        .image-preview img {
            max-width: 200px;
            max-height: 200px;
            border-radius: 10px;
            border: 2px solid #ecf0f1;
            cursor: pointer;
        }
        .image-preview .remove-image {
            display: inline-block;
            margin-top: 5px;
            color: #e74c3c;
            cursor: pointer;
            font-size: 13px;
            font-weight: 600;
        }
        .image-preview .remove-image:hover { text-decoration: underline; }
        .btn-submit {
            width: 100%;
            padding: 14px;
            background: #e67e22;
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(230, 126, 34, 0.3);
        }
        .btn-submit:hover { background: #d35400; transform: translateY(-2px); }
        .form-row { display: grid; grid-template-columns: 1fr 1fr; gap: 15px; }
        .coord-display {
            font-family: monospace;
            background: #f8f9fa;
            padding: 4px 8px;
            border-radius: 4px;
        }
        @media (max-width: 500px) {
            .header { padding: 15px 20px; flex-direction: column; gap: 10px; }
            .form-container { padding: 25px; }
            .form-row { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>📝 <span>Report Incident</span></h1>
        <a href="citizen_dashboard.jsp">← Back to Dashboard</a>
    </div>
    
    <div class="container">
        <div class="form-container">
            <h2>Report New <span>Issue</span></h2>
            <p class="sub">Help us improve your city by reporting problems</p>
            
            <form action="incident/report" method="POST" enctype="multipart/form-data" id="reportForm">
                <div class="form-group">
                    <label for="title">Title *</label>
                    <input type="text" id="title" name="title" placeholder="Brief title of the issue" required>
                </div>
                
                <div class="form-group">
                    <label for="description">Description *</label>
                    <textarea id="description" name="description" placeholder="Detailed description of the issue" required></textarea>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="category">Category *</label>
                        <select id="category" name="category" required>
                            <option value="">Select Category</option>
                            <option value="water_leak">💧 Water Leak</option>
                            <option value="pothole">🕳️ Pothole</option>
                            <option value="electricity_outage">⚡ Electricity Outage</option>
                            <option value="illegal_dumping">🗑️ Illegal Dumping</option>
                            <option value="broken_traffic_light">🚦 Broken Traffic Light</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label for="priority">Priority</label>
                        <select id="priority" name="priority">
                            <option value="low">Low</option>
                            <option value="medium" selected>Medium</option>
                            <option value="high">High</option>
                            <option value="urgent">Urgent</option>
                        </select>
                    </div>
                </div>
                
                <!-- GPS Location Section -->
                <div class="location-section">
                    <h3>📍 Location Information</h3>
                    <button type="button" class="btn-location" id="getLocationBtn">📡 Get Current Location</button>
                    <div class="location-info" id="locationInfo">
                        <p>📍 <strong>Coordinates:</strong> <span class="coord" id="coordDisplay">-</span></p>
                        <p>🌐 <span class="coord">Latitude:</span> <span id="latitudeDisplay">-</span> | 
                           <span class="coord">Longitude:</span> <span id="longitudeDisplay">-</span></p>
                        <p style="font-size:12px; margin-top:5px;">✅ <span class="status-msg">Location captured successfully</span></p>
                        <p style="font-size:11px; color:#95a5a6; margin-top:3px;">📍 Click "View on Map" to see location</p>
                        <p style="margin-top:5px;">
                            <a href="#" id="mapLink" target="_blank" style="color:#3498db; text-decoration:none; font-weight:600;" onclick="openMap()">🗺️ View on Map</a>
                        </p>
                    </div>
                    
                    <!-- Hidden fields for form submission -->
                    <input type="hidden" id="latitude" name="latitude" value="">
                    <input type="hidden" id="longitude" name="longitude" value="">
                </div>
                
                <div class="form-group">
                    <label for="address">Address</label>
                    <input type="text" id="address" name="address" placeholder="Enter address manually">
                    <span class="input-hint" id="addressHint">📍 Location coordinates will be saved with your report</span>
                </div>
                
                <!-- Image Upload Section -->
                <div class="form-group">
                    <label for="image">📷 Upload Image</label>
                    <input type="file" id="image" name="image" accept="image/*" onchange="previewImage(event)">
                    <span class="input-hint">Supported formats: JPG, PNG, GIF (Max 10MB)</span>
                    
                    <div class="image-preview" id="imagePreview">
                        <img id="previewImg" src="#" alt="Image preview">
                        <br>
                        <span class="remove-image" onclick="removeImage()">✕ Remove Image</span>
                    </div>
                </div>
                
                <button type="submit" class="btn-submit">Submit Report</button>
            </form>
        </div>
    </div>
    
    <script>
        let currentLat = null;
        let currentLng = null;
        
        // GPS Location Feature
        document.getElementById('getLocationBtn').addEventListener('click', function() {
            const btn = this;
            const locationInfo = document.getElementById('locationInfo');
            
            if (!navigator.geolocation) {
                alert('Geolocation is not supported by your browser.');
                return;
            }
            
            btn.textContent = '⏳ Getting Location...';
            btn.disabled = true;
            
            navigator.geolocation.getCurrentPosition(
                function(position) {
                    const lat = position.coords.latitude;
                    const lng = position.coords.longitude;
                    
                    currentLat = lat;
                    currentLng = lng;
                    
                    // Set the hidden fields
                    document.getElementById('latitude').value = lat;
                    document.getElementById('longitude').value = lng;
                    document.getElementById('latitudeDisplay').textContent = lat.toFixed(6);
                    document.getElementById('longitudeDisplay').textContent = lng.toFixed(6);
                    document.getElementById('coordDisplay').textContent = lat.toFixed(6) + ', ' + lng.toFixed(6);
                    
                    // Set map link
                    document.getElementById('mapLink').href = 'https://www.google.com/maps?q=' + lat + ',' + lng;
                    
                    // Set address field with coordinates
                    const addressInput = document.getElementById('address');
                    if (!addressInput.value) {
                        addressInput.value = lat.toFixed(6) + ', ' + lng.toFixed(6);
                    }
                    
                    locationInfo.classList.add('show');
                    btn.textContent = '✅ Location Captured';
                    btn.disabled = false;
                    btn.style.background = '#27ae60';
                    
                    // Update hint
                    document.getElementById('addressHint').textContent = '📍 GPS coordinates captured and saved';
                    document.getElementById('addressHint').style.color = '#27ae60';
                },
                function(error) {
                    let message = 'Unable to get location. ';
                    switch(error.code) {
                        case error.PERMISSION_DENIED: message += 'Please allow location access.'; break;
                        case error.POSITION_UNAVAILABLE: message += 'Location information unavailable.'; break;
                        case error.TIMEOUT: message += 'Location request timed out.'; break;
                        default: message += 'An error occurred.';
                    }
                    alert(message);
                    btn.textContent = '📡 Get Current Location';
                    btn.disabled = false;
                },
                {
                    enableHighAccuracy: true,
                    timeout: 15000,
                    maximumAge: 0
                }
            );
        });
        
        // Open map function
        function openMap() {
            if (currentLat && currentLng) {
                window.open('https://www.google.com/maps?q=' + currentLat + ',' + currentLng, '_blank');
            }
            return false;
        }
        
        // Image Preview Feature
        function previewImage(event) {
            const preview = document.getElementById('imagePreview');
            const img = document.getElementById('previewImg');
            
            if (event.target.files && event.target.files[0]) {
                const reader = new FileReader();
                reader.onload = function(e) {
                    img.src = e.target.result;
                    preview.classList.add('show');
                };
                reader.readAsDataURL(event.target.files[0]);
            }
        }
        
        // Remove Image
        function removeImage() {
            document.getElementById('imagePreview').classList.remove('show');
            document.getElementById('image').value = '';
        }
        
        // Click on preview image to open file dialog
        document.getElementById('previewImg').addEventListener('click', function() {
            document.getElementById('image').click();
        });
        
        // Auto-fill hint when user enters address manually
        document.getElementById('address').addEventListener('input', function() {
            const hint = document.getElementById('addressHint');
            if (this.value && this.value.indexOf(',') === -1) {
                hint.textContent = '📝 Address manually entered';
                hint.style.color = '#3498db';
            }
        });
    </script>
</body>
</html>