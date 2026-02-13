<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.io.File" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.List" %>
<%!
    private String escapeJsonValue(String value) {
        if (value == null) {
            return "";
        }
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < value.length(); i++) {
            char ch = value.charAt(i);
            switch (ch) {
                case '\\':
                    sb.append("\\\\");
                    break;
                case '"':
                    sb.append("\\\"");
                    break;
                case '\'':
                    sb.append("\\'");
                    break;
                case '\r':
                    sb.append("\\r");
                    break;
                case '\n':
                    sb.append("\\n");
                    break;
                case '\t':
                    sb.append("\\t");
                    break;
                default:
                    if (ch < 32) {
                        sb.append(String.format("\\u%04x", (int) ch));
                    } else {
                        sb.append(ch);
                    }
            }
        }
        return sb.toString();
    }
%>
<!DOCTYPE html>
<html lang="en" dir="ltr">
<head>
    <meta charset="UTF-8" />
    <title>Balmer Admin Dashboard</title>
    <!-- Local icon font styles -->
    <link rel="stylesheet" href="css/all.min.css" />
    <link rel="stylesheet" href="css/boxicons.min.css" />
    <link rel="stylesheet" href="css/icons.css" />
    <link rel="stylesheet" href="css/landingpage.css" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
</head>
<body>

        <div class="home-content">
            <div class="sidebar">
                <ul class="nav-links">
                    <li>
                        <a href="#" class="active">
                            <i class="bx bx-home"></i>
                            <span class="links_name">Home</span>
                        </a>
                    </li>
                    <li>
                        <a href="javascript:void(0);" class="reports-link">
                            <i class="bx bx-file"></i>
                            <span class="links_name">Reports</span>
                        </a>
                    </li>
                    <li>
                        <a href="javascript:void(0);" class="search-link">
                            <i class="bx bx-search-alt"></i>
                            <span class="links_name">Search</span>
                        </a>
                    </li>
                    <li>
                        <a href="javascript:void(0);" class="pending-link">
                            <i class="bx bx-send"></i>
                            <span class="links_name">Pending Items</span>
                        </a>
                    </li>

                </ul>
                <div>
                </div>
            </div>
            <section class="content-section">
                <div class="sales-boxes">
                    <div class="top-sales box">
                        <div class="welcome-details">
                            <img src="balmer-admin/balmer-admin/images/profile.jpg" alt="" />
                            <div>
                                <span class="admin_name">Welcome</span>
                                <h1 class="admin_name" id="adminFullName">Aron Chavez</h1>
                                <span class="admin_name" id="adminDesignation"></span>
                            </div>
                        </div>
                        <div class="user-sales">
                            <div class="title">User Manuals</div>
                            <button type="button" class="manual-nav manual-prev" aria-label="Previous manuals">
                                <i class="bx bx-chevron-left"></i>
                            </button>
                            <button type="button" class="manual-nav manual-next" aria-label="Next manuals">
                                <i class="bx bx-chevron-right"></i>
                            </button>
                            <ul class="top-sales-details">
                                <%
                                    String manualsPath = application.getRealPath("/manuals");
                                    File manualsFolder = new File(manualsPath);
                                    File[] manualFiles = manualsFolder.exists() ? manualsFolder.listFiles() : null;

                                    List<String> manualNames = new ArrayList<>();
                                    List<String> manualTitles = new ArrayList<>();
                                    if (manualFiles != null) {
                                        for (File manual : manualFiles) {
                                            if (manual.isFile()) {
                                                String manualName = manual.getName();
                                                if (manualName.toLowerCase().endsWith(".pdf")) {
                                                    manualNames.add(manualName);
                                                    manualTitles.add(manualName.substring(0, manualName.length() - 4));
                                                }
                                            }
                                        }
                                    }

                                    int displayedManuals = 0;
                                    for (int manualIndex = 0; manualIndex < manualNames.size() && displayedManuals < 4; manualIndex++) {
                                        String manualName = manualNames.get(manualIndex);
                                        String manualTitle = manualTitles.get(manualIndex);
                                %>
                                <li>
                                    <a href="manuals/<%= manualName %>" target="_blank">
                                        <span class="product"><%= manualTitle %></span>
                                    </a>
                                    <span class="label">preview</span>
                                </li>
                                <%
                                        displayedManuals++;
                                    }
                                    if (displayedManuals == 0) {
                                %>
                                <li>
                                    <span class="product">No manuals available</span>
                                    <span class="label">preview</span>
                                </li>
                                <%
                                    }

                                    StringBuilder manualDataBuilder = new StringBuilder();
                                    manualDataBuilder.append("[");
                                    for (int manualIndex = 0; manualIndex < manualNames.size(); manualIndex++) {
                                        if (manualIndex > 0) {
                                            manualDataBuilder.append(",");
                                        }
                                        manualDataBuilder.append("{\"name\":\"")
                                            .append(escapeJsonValue(manualNames.get(manualIndex)))
                                            .append("\",\"title\":\"")
                                            .append(escapeJsonValue(manualTitles.get(manualIndex)))
                                            .append("\"}");
                                    }
                                    manualDataBuilder.append("]");
                                    String manualsJson = manualDataBuilder.toString();
                                %>
                            </ul>
                            <script>
                                window.manualEntries = <%= manualsJson %>;
                            </script>
                        </div>
                    </div>
                    <div class="recent-sales box">
                        <div class="title">Photo Gallery</div>
                        <div class="sales-details" style="padding: 0;">
                            <div class="slider-container">
                                <% 
                                    String path = application.getRealPath("/photoslider");
                                    File folder = new File(path);
                                    File[] listOfFiles = folder.listFiles();
                                    List<String> images = new ArrayList<>();
                                    if (listOfFiles != null) {
                                        for (File file : listOfFiles) {
                                            if (file.isFile()) {
                                                String fileName = file.getName();
                                                if (fileName.toLowerCase().endsWith(".jpg") || 
                                                    fileName.toLowerCase().endsWith(".jpeg") || 
                                                    fileName.toLowerCase().endsWith(".png") || 
                                                    fileName.toLowerCase().endsWith(".avif")) {
                                                    images.add(fileName);
                                                }
                                            }
                                        }
                                    }
                                    for (int i = 0; i < images.size(); i++) {
                                        String activeClass = (i == 0) ? "active" : "";
                                %>
                                        <img src="photoslider/<%= images.get(i) %>" class="slider-image <%= activeClass %>" alt="Slider image <%= i + 1 %>">
                                <%
                                    }
                                %>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="overview-boxes">
                    <div class="box" id="module-eoffice">
                        <i class="fas fa-building cart"></i>
                        <div class="">
                            <div class="">E-Notes</div>
                        </div>
                    </div>
                    <div class="box" id="module-legal-case">
                        <i class="fas fa-gavel cart"></i>
                        <div class="">
                            <div class="">Legal Case Management</div>
                        </div>
                    </div>
                    <div class="box" id="module-rti">
                        <i class="fas fa-info-circle cart"></i>
                        <div class="">
                            <div class="">RTI Management</div>
                        </div>
                    </div>
                    <div class="box" id="module-ministry-query">
                        <i class="fas fa-university cart"></i>
                        <div class="">
                            <div class="">Ministry Query Management</div>
                        </div>
                    </div>
                    <div class="box" id="module-grievance">
                        <i class="fas fa-comments cart"></i>
                        <div class="">
                            <div class="">Grievance Redressal</div>
                        </div>
                    </div>
                    <div class="box" id="module-posh">
                        <i class="fas fa-female cart"></i>
                        <div class="">
                            <div class="">POSH</div>
                        </div>
                    </div>
                    <div class="box" id="module-training">
                        <i class="fas fa-graduation-cap cart"></i>
                        <div class="">
                            <div class="">Training</div>
                        </div>
                    </div>
                    <div class="box" id="module-vendor-onboarding">
                        <i class="fas fa-file-alt cart"></i>
                        <div class="">
                            <div class="">Vendor/Distributor Onboarding</div>
                        </div>
                    </div>
                    <div class="box" id="module-procurement">
                        <i class="fas fa-boxes cart"></i>
                        <div class="">
                            <div class="">Procurement Management</div>
                        </div>
                    </div>
                    <div class="box" id="module-document">
                        <i class="bx bx-folder cart"></i>
                        <div class="">
                            <div class="">Document Management</div>
                        </div>
                    </div>
                </div>
            </section>
        </div>
    </section>
    <div id="manualViewer" class="manual-modal" aria-hidden="true">
        <div class="manual-modal__backdrop"></div>
        <div class="manual-modal__content" role="dialog" aria-modal="true">
            <button type="button" class="manual-modal__close" aria-label="Close manual">
                <i class="bx bx-x"></i>
            </button>
            <iframe id="manualViewerFrame" class="manual-modal__frame" title="Manual viewer"></iframe>
        </div>
    </div>
    <script>
        let sidebar = document.querySelector(".sidebar");
        let sidebarBtn = document.querySelector(".sidebarBtn");
        sidebarBtn.onclick = function () {
            sidebar.classList.toggle("active");
            if (sidebar.classList.contains("active")) {
                sidebarBtn.classList.replace("bx-menu", "bx-menu-alt-right");
            } else sidebarBtn.classList.replace("bx-menu-alt-right", "bx-menu");
        };
    </script>

    <script>
        (function setupUserManualPagination() {
            var manuals = window.manualEntries || [];
            var listEl = document.querySelector('.top-sales-details');
            var prevBtn = document.querySelector('.manual-nav.manual-prev');
            var nextBtn = document.querySelector('.manual-nav.manual-next');
            var modal = document.getElementById('manualViewer');
            var modalFrame = document.getElementById('manualViewerFrame');
            var modalClose = modal ? modal.querySelector('.manual-modal__close') : null;
            var modalBackdrop = modal ? modal.querySelector('.manual-modal__backdrop') : null;
            var pageSize = 4;
            var currentPage = 0;

            if (!listEl) {
                return;
            }

            function encodeManualPath(manualName) {
                return String(manualName || '')
                    .split('/')
                    .map(function(segment) {
                        return encodeURIComponent(segment);
                    })
                    .join('/');
            }

            function openManual(manualName) {
                if (!manualName) {
                    return;
                }
                var manualUrl = 'manuals/' + encodeManualPath(manualName);
                if (!modal || !modalFrame) {
                    window.open(manualUrl, '_blank');
                    return;
                }
                modalFrame.src = manualUrl;
                modal.classList.add('active');
                modal.setAttribute('aria-hidden', 'false');
            }

            function closeManual() {
                if (!modal) {
                    return;
                }
                modal.classList.remove('active');
                modal.setAttribute('aria-hidden', 'true');
                if (modalFrame) {
                    modalFrame.src = '';
                }
            }

            function renderPage() {
                var hasManuals = Array.isArray(manuals) && manuals.length > 0;
                listEl.innerHTML = '';

                if (!hasManuals) {
                    var emptyItem = document.createElement('li');
                    var noManualsSpan = document.createElement('span');
                    noManualsSpan.className = 'product';
                    noManualsSpan.textContent = 'No manuals available';
                    emptyItem.appendChild(noManualsSpan);

                    var labelSpan = document.createElement('span');
                    labelSpan.className = 'label';
                    labelSpan.textContent = 'preview';
                    emptyItem.appendChild(labelSpan);

                    listEl.appendChild(emptyItem);
                    updateNav();
                    return;
                }

                var start = currentPage * pageSize;
                if (start >= manuals.length) {
                    currentPage = Math.max(Math.ceil(manuals.length / pageSize) - 1, 0);
                    start = currentPage * pageSize;
                }
                var end = Math.min(start + pageSize, manuals.length);

                for (var i = start; i < end; i++) {
                    var manual = manuals[i];
                    var listItem = document.createElement('li');

                    var link = document.createElement('a');
                    link.href = 'manuals/' + encodeManualPath(manual.name);
                    link.target = '_blank';

                    var productSpan = document.createElement('span');
                    productSpan.className = 'product';
                    productSpan.textContent = manual.title;
                    link.appendChild(productSpan);

                    listItem.appendChild(link);

                    var label = document.createElement('span');
                    label.className = 'label';
                    label.textContent = 'preview';
                    label.dataset.manualName = manual.name;
                    listItem.appendChild(label);

                    listEl.appendChild(listItem);
                }

                updateNav();
            }

            function updateNav() {
                var hasManuals = Array.isArray(manuals) && manuals.length > 0;
                if (prevBtn) {
                    prevBtn.style.visibility = hasManuals && currentPage > 0 ? 'visible' : 'hidden';
                }
                if (nextBtn) {
                    var hasNext = hasManuals && (currentPage + 1) * pageSize < manuals.length;
                    nextBtn.style.visibility = hasNext ? 'visible' : 'hidden';
                }
            }

            if (prevBtn) {
                prevBtn.addEventListener('click', function() {
                    if (currentPage > 0) {
                        currentPage -= 1;
                        renderPage();
                    }
                });
            }

            if (nextBtn) {
                nextBtn.addEventListener('click', function() {
                    if ((currentPage + 1) * pageSize < manuals.length) {
                        currentPage += 1;
                        renderPage();
                    }
                });
            }

            listEl.addEventListener('click', function(event) {
                var target = event.target;
                if (target.classList.contains('label') && target.dataset && target.dataset.manualName) {
                    event.preventDefault();
                    openManual(target.dataset.manualName);
                }
            });

            if (modalClose) {
                modalClose.addEventListener('click', closeManual);
            }

            if (modalBackdrop) {
                modalBackdrop.addEventListener('click', closeManual);
            }

            document.addEventListener('keydown', function(event) {
                if (event.key === 'Escape' && modal && modal.classList.contains('active')) {
                    closeManual();
                }
            });

            renderPage();
        })();
    </script>

    <script>
        (function registerModuleTileClicks() {
            function handleReportsLinkClick() {
                try {
                    const label = Array.from(window.parent.document.querySelectorAll('label'))
                        .find(function(el) { return el.textContent && el.textContent.trim() === 'BL11-Reports'; });
                    if (label && label.parentElement) {
                        var parent = label.parentElement;
                        if (typeof parent.scrollIntoView === 'function') {
                            parent.scrollIntoView({ block: 'center', behavior: 'instant' });
                        }
                        if (typeof parent.click === 'function') {
                            parent.click();
                        }
                    }
                } catch (e) {
                    // Ignore errors locating or activating the reports view
                }
            }

            function handleEofficeTileClick() {
                try {
                    const label = Array.from(window.parent.document.querySelectorAll('label'))
                        .find(function(el) { return el.textContent && el.textContent.trim() === 'BL02-Eoffice'; });
                    if (label && label.parentElement) {
                        var parent = label.parentElement;
                        if (typeof parent.scrollIntoView === 'function') {
                            parent.scrollIntoView({ block: 'center', behavior: 'instant' });
                        }
                        if (typeof parent.click === 'function') {
                            parent.click();
                        }
                    }
                } catch (e) {
                    // Ignore errors locating or scrolling/clicking the label
                }
            }

            function handleLegalCaseTileClick() {
                try {
                    const label = Array.from(window.parent.document.querySelectorAll('label'))
                        .find(function(el) { return el.textContent && el.textContent.trim() === 'BL03-Legal Case'; });
                    if (label && label.parentElement) {
                        var parent = label.parentElement;
                        if (typeof parent.scrollIntoView === 'function') {
                            parent.scrollIntoView({ block: 'center', behavior: 'instant' });
                        }
                        if (typeof parent.click === 'function') {
                            parent.click();
                        }
                    }
                } catch (e) {
                    // Ignore errors locating or scrolling/clicking the label
                }
            }

            function handleRtiTileClick() {
                try {
                    const label = Array.from(window.parent.document.querySelectorAll('label'))
                        .find(function(el) { return el.textContent && el.textContent.trim() === 'BL04-RTI Management'; });
                    if (label && label.parentElement) {
                        var parent = label.parentElement;
                        if (typeof parent.scrollIntoView === 'function') {
                            parent.scrollIntoView({ block: 'center', behavior: 'instant' });
                        }
                        if (typeof parent.click === 'function') {
                            parent.click();
                        }
                    }
                } catch (e) {
                    // Ignore errors locating or scrolling/clicking the label
                }
                
            }

            function handleMinistryQueryTileClick() {
                 try {
                    const label = Array.from(window.parent.document.querySelectorAll('label'))
                        .find(function(el) { return el.textContent && el.textContent.trim() === 'BL05-MinistryQuery'; });
                    if (label && label.parentElement) {
                        var parent = label.parentElement;
                        if (typeof parent.scrollIntoView === 'function') {
                            parent.scrollIntoView({ block: 'center', behavior: 'instant' });
                        }
                        if (typeof parent.click === 'function') {
                            parent.click();
                        }
                    }
                } catch (e) {
                    // Ignore errors locating or scrolling/clicking the label
                }
            }

            function handleGrievanceTileClick() {
                try {
                    const label = Array.from(window.parent.document.querySelectorAll('label'))
                        .find(function(el) { return el.textContent && el.textContent.trim() === 'BL06-Grievance'; });
                    if (label && label.parentElement) {
                        var parent = label.parentElement;
                        if (typeof parent.scrollIntoView === 'function') {
                            parent.scrollIntoView({ block: 'center', behavior: 'instant' });
                        }
                        if (typeof parent.click === 'function') {
                            parent.click();
                        }
                    }
                } catch (e) {
                    // Ignore errors locating or scrolling/clicking the label
                }
            }

            function handlePoshTileClick() {
                try {
                    const label = Array.from(window.parent.document.querySelectorAll('label'))
                        .find(function(el) { return el.textContent && el.textContent.trim() === 'BL07-POSH'; });
                    if (label && label.parentElement) {
                        var parent = label.parentElement;
                        if (typeof parent.scrollIntoView === 'function') {
                            parent.scrollIntoView({ block: 'center', behavior: 'instant' });
                        }
                        if (typeof parent.click === 'function') {
                            parent.click();
                        }
                    }
                } catch (e) {
                    // Ignore errors locating or scrolling/clicking the label
                }
            }

            function handleTrainingTileClick() {
                try {
                    const label = Array.from(window.parent.document.querySelectorAll('label'))
                        .find(function(el) { return el.textContent && el.textContent.trim() === 'BL08-Training'; });
                    if (label && label.parentElement) {
                        var parent = label.parentElement;
                        if (typeof parent.scrollIntoView === 'function') {
                            parent.scrollIntoView({ block: 'center', behavior: 'instant' });
                        }
                        if (typeof parent.click === 'function') {
                            parent.click();
                        }
                    }
                } catch (e) {
                    // Ignore errors locating or scrolling/clicking the label
                }
            }

            function handleVendorOnboardingTileClick() {
                try {
                    const label = Array.from(window.parent.document.querySelectorAll('label'))
                        .find(function(el) { return el.textContent && el.textContent.trim() === 'BL09-Vendor Onboarding'; });
                    if (label && label.parentElement) {
                        var parent = label.parentElement;
                        if (typeof parent.scrollIntoView === 'function') {
                            parent.scrollIntoView({ block: 'center', behavior: 'instant' });
                        }
                        if (typeof parent.click === 'function') {
                            parent.click();
                        }
                    }
                } catch (e) {
                    // Ignore errors locating or scrolling/clicking the label
                }
            }

            function handleProcurementTileClick() {
                try {
                    const label = Array.from(window.parent.document.querySelectorAll('label'))
                        .find(function(el) { return el.textContent && el.textContent.trim() === 'BL10-Procurement'; });
                    if (label && label.parentElement) {
                        var parent = label.parentElement;
                        if (typeof parent.scrollIntoView === 'function') {
                            parent.scrollIntoView({ block: 'center', behavior: 'instant' });
                        }
                        if (typeof parent.click === 'function') {
                            parent.click();
                        }
                    }
                } catch (e) {
                    // Ignore errors locating or scrolling/clicking the label
                }
            }

            function handleDocumentTileClick() {
				var userDBId = window.parent.sessionId;
				var cabinetName = window.parent.cabinetName;
				var serverHostname = window.location.hostname;
				var serverPort = window.location.port;
				var protocol = window.location.protocol;
				
				/* Started ------------------------------- */
				const dataToSend = {
									 "NGOExecuteAPIBDO": {
										 "inputData": {
											 "NGOManageToken_Input": {
												 "Option": "NGOManageToken",
												 "CabinetName": cabinetName,
												 "TokenValue": userDBId,
												 "ActionFlag": "G"
												}
											 }
										}
									};
				const jsonBody = JSON.stringify(dataToSend);
				//console.log(jsonBody);
				const url = protocol+"//"+serverHostname+":"+serverPort+"/OmniDocsRestWS/rest/services/executeAPIJSON"; // Replace with your actual URL
				//console.log(url);

				fetch(url, {
					method: 'POST',
					headers: {
						'Content-Type': 'application/json'
					},
					body: jsonBody
				})
				.then(response => {
					console.log("response");
					// Check if the request was successful (status code 2xx)
					if (!response.ok) {
						throw new Error(`HTTP error! status: ${response.status}`);
					}
					// Parse the response as JSON
					return response.json();
				})
				.then(data => {
					console.log("data");
					// Process the parsed JSON data from the server
					//console.log('Success:', data);
					
					// Parse JSON string into an object
					const data_out = data;
					// Access nested properties
					const response = data_out.NGOExecuteAPIResponseBDO;
					const output = response.outputData.NGOManageToken_Output;
					// Example: Extract values
					const TokenValue = output.TokenValue;
					//console.log(TokenValue);
					
					//var folderViewUrl = protocol+"//"+serverHostname+":"+serverPort+"/omnidocs/WebApiRequestRedirection?Application=FolderView&cabinetName="+cabinetName+"&sessionIndexSet=false&Userdbid="+TokenValue+"&FolderIndex=0&enableDCInfo=true&S=S";
					var folderViewUrl = protocol+"//"+serverHostname+":"+serverPort+"/omnidocs/WebApiRequestRedirection?Application=FolderView&cabinetName="+cabinetName+"&sessionIndexSet=false&Userdbid="+TokenValue+"&FolderName=Balmer Lawrie&enableDCInfo=true&S=S";
					//console.log(folderViewUrl);
					window.open( folderViewUrl, "_blank");
				})
				.catch(error => {
					// Handle any errors that occurred during the fetch operation
					console.log("error");
					console.error('Error:', error);
				});
				
				/* End ----------------------------------- */
				
            }

            var reportsLink = document.querySelector('.reports-link');
            if (reportsLink) {
                reportsLink.addEventListener('click', function(event) {
                    if (event && typeof event.preventDefault === 'function') {
                        event.preventDefault();
                    }
                    handleReportsLinkClick();
                });
            }

            var searchLink = document.querySelector('.search-link');
            if (searchLink) {
                searchLink.addEventListener('click', handleSearchAndPendingLinkClick);
            }

            var pendingLink = document.querySelector('.pending-link');
            if (pendingLink) {
                pendingLink.addEventListener('click', handleSearchAndPendingLinkClick);
            }

            function handleSearchAndPendingLinkClick(event) {
                if (event && typeof event.preventDefault === 'function') {
                    event.preventDefault();
                }
                try {
                    const label = Array.from(window.parent.document.querySelectorAll('label'))
                        .find(function(el) { return el.textContent && el.textContent.trim() === 'BL12-searchandpending'; });
                    if (label && label.parentElement) {
                        var parent = label.parentElement;
                        if (typeof parent.scrollIntoView === 'function') {
                            parent.scrollIntoView({ block: 'center', behavior: 'instant' });
                        }
                        if (typeof parent.click === 'function') {
                            parent.click();
                        }
                    }
                } catch (e) {
                    // Ignore errors locating or activating the search/pending view
                }
            }

            var tileEoffice = document.getElementById('module-eoffice');
            if (tileEoffice) {
                tileEoffice.addEventListener('click', handleEofficeTileClick);
            }

            var tileLegalCase = document.getElementById('module-legal-case');
            if (tileLegalCase) {
                tileLegalCase.addEventListener('click', handleLegalCaseTileClick);
            }

            var tileRti = document.getElementById('module-rti');
            if (tileRti) {
                tileRti.addEventListener('click', handleRtiTileClick);
            }

            var tileMinistryQuery = document.getElementById('module-ministry-query');
            if (tileMinistryQuery) {
                tileMinistryQuery.addEventListener('click', handleMinistryQueryTileClick);
            }

            var tileGrievance = document.getElementById('module-grievance');
            if (tileGrievance) {
                tileGrievance.addEventListener('click', handleGrievanceTileClick);
            }

            var tilePosh = document.getElementById('module-posh');
            if (tilePosh) {
                tilePosh.addEventListener('click', handlePoshTileClick);
            }

            var tileTraining = document.getElementById('module-training');
            if (tileTraining) {
                tileTraining.addEventListener('click', handleTrainingTileClick);
            }

            var tileVendorOnboarding = document.getElementById('module-vendor-onboarding');
            if (tileVendorOnboarding) {
                tileVendorOnboarding.addEventListener('click', handleVendorOnboardingTileClick);
            }

            var tileProcurement = document.getElementById('module-procurement');
            if (tileProcurement) {
                tileProcurement.addEventListener('click', handleProcurementTileClick);
            }

            var tileDocument = document.getElementById('module-document');
            if (tileDocument) {
                tileDocument.addEventListener('click', handleDocumentTileClick);
            }
        })();
    </script>

    <script>
        // Image slider functionality
        function startImageSlider() {
            const images = document.querySelectorAll('.slider-image');
            let currentIndex = 0;

            setInterval(() => {
                images[currentIndex].classList.remove('active');
                currentIndex = (currentIndex + 1) % images.length;
                images[currentIndex].classList.add('active');
            }, 3000);
        }

        // Start the slider when the page loads
        window.addEventListener('load', startImageSlider);
    </script>
    <script>
        (function updateAdminDetails() {
            var nameEl = document.getElementById('adminFullName');
            var designationEl = document.getElementById('adminDesignation');
            if (!nameEl) {
                return;
            }

            function applyName(personalName, familyName) {
                var first = personalName ? String(personalName).trim() : '';
                var last = familyName ? String(familyName).trim() : '';
                var fullName = (first + ' ' + last).trim();
                if (fullName) {
                    nameEl.textContent = fullName;
                    return true;
                }
                return false;
            }

            function applyParentName() {
                try {
                    var parentWindow = window.parent || window;
                    if (!parentWindow) {
                        return false;
                    }
                    return applyName(parentWindow.personalName, parentWindow.familyName);
                } catch (e) {
                    // Ignore inaccessible parent windows
                    return false;
                }
            }

            applyParentName();

            function getParentUserName() {
                try {
                    var parentWindow = window.parent || window;
                    if (parentWindow && parentWindow.userName) {
                        var value = String(parentWindow.userName).trim();
                        return value ? value : null;
                    }
                } catch (e) {
                    // Ignore inaccessible parent windows
                }
                return null;
            }

            function requestDesignation(userName) {
                var url = 'getDesignation.jsp?userName=' + encodeURIComponent(userName);
                fetch(url, {
                    method: 'GET',
                    credentials: 'same-origin',
                    headers: {
                        'Accept': 'application/json'
                    }
                }).then(function(response) {
                    if (!response.ok) {
                        throw new Error('Network response was not ok');
                    }
                    return response.json();
                }).then(function(data) {
                    if (!data || data.success !== true) {
                        console.warn('Designation lookup failed for user:', userName, data);
                        return;
                    }

                    if (data.connection === true) {
                        console.log('Designation JDBC connection established for user:', userName);
                    } else {
                        console.warn('Designation JDBC connection not confirmed for user:', userName);
                    }

                    if (designationEl) {
                        if (data.designation && String(data.designation).trim()) {
                            designationEl.textContent = String(data.designation).trim();
                        } else if (!designationEl.textContent.trim()) {
                            designationEl.textContent = 'Administrator';
                        }
                    }
                }).catch(function() {
                    // Leave existing text in case of failures
                });
            }

            var attempts = 0;
            (function init() {
                var userName = getParentUserName();
                if (!userName) {
                    attempts += 1;
                    applyParentName();
                    if (attempts > 20) {
                        return;
                    }
                    setTimeout(init, 300);
                    return;
                }
                applyParentName();
                requestDesignation(userName);
            })();
        })();
    </script>
<script>
(function() {
    function applyParentZoom() {
        try {
            if (!window.parent || window.parent === window) {
                return;
            }
            var parentDoc = window.parent.document;
            if (!parentDoc || !parentDoc.body) {
                return;
            }
            parentDoc.body.style.zoom = "80%";
            
            function dispatchResize() {
                try {
                    var evt = new Event('resize');
                    window.dispatchEvent(evt);
                } catch (err) {
                    var legacyEvent = document.createEvent('Event');
                    legacyEvent.initEvent('resize', true, true);
                    window.dispatchEvent(legacyEvent);
                }
            }
            dispatchResize();
            setTimeout(dispatchResize, 200);
        } catch (e) {
            // Ignore cases where we cannot reach the parent document
        }
    }

    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', applyParentZoom);
    } else {
        applyParentZoom();
    }

    window.addEventListener('load', applyParentZoom);
})();
</script>
<script type="text/javascript">
(function() {
    function hideIframeTitleBar() {
        try {
            var parentDoc = window.parent && window.parent.document;
            if (!parentDoc) {
                return;
            }
            if (parentDoc.getElementById('hide-iframe-title-bar')) {
                return;
            }
            var style = parentDoc.createElement('style');
            style.id = 'hide-iframe-title-bar';
            style.textContent =
                'table[id*="bluepanel"] > tbody > tr:first-child { display: none !important; }' +
                'td.imgColumn, td.headerColumn, td.menuButtonColumn { display: none !important; }' +
                '#leftImageDiv { display: none !important; }' +
                '.lBlueBg { display: none !important; }' +
                'table[id*="bluepanel"] { border-collapse: collapse !important; border-spacing: 0 !important; margin: 0 !important; padding: 0 !important; }' +
                'table[id*="bluepanel"] tbody { margin: 0 !important; padding: 0 !important; }' +
                'table[id*="bluepanel"] tr { margin: 0 !important; padding: 0 !important; line-height: 0 !important; }' +
                'table[id*="bluepanel"] td { margin: 0 !important; padding: 0 !important; }' +
                // Make iframe fill available space
                'iframe[src*="landingpagebl"] { width: 100% !important; height: 100% !important; min-height: 500px !important; }' +
                // Make parent td fill space
                'td:has(> iframe[src*="landingpagebl"]) { height: 100% !important; padding: 0 !important; }';
            parentDoc.head.appendChild(style);
        } catch (e) {
            console.error('Cannot hide title bar:', e);
        }
    }

    var trackedIframe = null;
    var lastAppliedHeight = 0;
    var heightUpdateScheduled = false;
    var paddingApplied = false;

    function findParentIframe() {
        if (trackedIframe && trackedIframe.contentWindow === window) {
            return trackedIframe;
        }
        try {
            var parentDoc = window.parent && window.parent.document;
            if (!parentDoc) {
                return null;
            }
            var iframes = parentDoc.querySelectorAll('iframe');
            for (var i = 0; i < iframes.length; i++) {
                try {
                    if (iframes[i].contentWindow === window) {
                        trackedIframe = iframes[i];
                        return trackedIframe;
                    }
                } catch (e) {
                    // Ignore inaccessible iframes
                }
            }
        } catch (e) {
            // Ignore lookup failures
        }
        trackedIframe = null;
        return null;
    }

    function applyIframeHeight() {
        heightUpdateScheduled = false;
        try {
            var body = document.body;
            var html = document.documentElement;

            var contentHeight = Math.max(
                body.scrollHeight,
                body.offsetHeight,
                html.clientHeight,
                html.scrollHeight,
                html.offsetHeight
            );

            if (!paddingApplied) {
                contentHeight += 50; // Apply padding once
            }

            var iframe = findParentIframe();
            if (!iframe) {
                return;
            }

            contentHeight = Math.ceil(contentHeight);
            if (Math.abs(contentHeight - lastAppliedHeight) < 2) {
                return;
            }

            lastAppliedHeight = contentHeight;
            iframe.style.height = contentHeight + 'px';
            iframe.style.minHeight = contentHeight + 'px';
            iframe.style.overflow = 'auto';
            paddingApplied = true;
        } catch (e) {
            console.error('Cannot adjust iframe height:', e);
        }
    }

    function adjustIframeHeight(forceImmediate) {
        if (forceImmediate === true) {
            applyIframeHeight();
            return;
        }

        if (heightUpdateScheduled) {
            return;
        }

        heightUpdateScheduled = true;
        setTimeout(applyIframeHeight, 50);
    }
    
    function init() {
        hideIframeTitleBar();
        adjustIframeHeight(true);
    }
    
    // Initial load
    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', init);
    } else {
        init();
    }
    
    // Adjust after delays to catch dynamic content
    setTimeout(init, 100);
    setTimeout(adjustIframeHeight, 500);
    setTimeout(adjustIframeHeight, 1000);
    
    // Adjust on window resize and content changes
    window.addEventListener('resize', adjustIframeHeight);
    window.addEventListener('load', adjustIframeHeight);
    
    // Watch for content changes
    if (window.MutationObserver) {
        var observer = new MutationObserver(function() {
            adjustIframeHeight();
        });
        observer.observe(document.body, {
            childList: true,
            subtree: true
        });
    }
})();
</script>
</body>
</html>
