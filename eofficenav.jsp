<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en" dir="ltr">
<head>
    <meta charset="UTF-8" />
    <title>E-Office Navigation</title>
    <link rel="stylesheet" href="css/all.min.css" />
    <link rel="stylesheet" href="css/boxicons.min.css" />
    <link rel="stylesheet" href="css/icons.css" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link rel="stylesheet" href="css/eofficenav.css" />
</head>
<body>
    <aside class="sidebar">
        <ul class="nav-links">
            <li>
                <a href="javascript:void(0);" class="home-link">
                    <i class="bx bx-home"></i>
                    <span class="links_name">Home</span>
                </a>
            </li>
            <!----
            <li>
                <a href="javascript:void(0);" class="inbox-link">
                    <i class="bx bx-envelope"></i>
                    <span class="links_name">Inbox</span>
                </a>
            </li>
        -->
            <li>
                <a href="javascript:void(0);" class="create-new-link">
                    <i class="bx bx-plus-circle"></i>
                    <span class="links_name">Create New</span>
                </a>
            </li>
            <li>
                <a href="javascript:void(0);" class="reports-link">
                    <i class="bx bx-file"></i>
                    <span class="links_name">Reports</span>
                </a>
            </li>
            <li>
                <a href="javascript:void(0);" class="modules-toggle">
                    <i class="bx bx-grid-alt"></i>
                    <span class="links_name">
                        Modules
                        <i class="bx bx-chevron-right chevron"></i>
                    </span>
                </a>
                <div class="submenu">
                    <a href="javascript:void(0);" class="module-link" data-view="BL02-Eoffice">
                        <i class="bx bx-building-house"></i>
                        <span class="links_name">E-Notes</span>
                    </a>
                    <a href="javascript:void(0);" class="module-link" data-view="BL03-Legal Case">
                        <i class="fas fa-gavel"></i>
                        <span class="links_name">Legal Case</span>
                    </a>
                    <a href="javascript:void(0);" class="module-link" data-view="BL04-RTI Management">
                        <i class="fas fa-info-circle"></i>
                        <span class="links_name">RTI</span>
                    </a>
                    <a href="javascript:void(0);" class="module-link" data-view="BL05-MinistryQuery">
                        <i class="fas fa-university"></i>
                        <span class="links_name">Ministry Query</span>
                    </a>
                    <a href="javascript:void(0);" class="module-link" data-view="BL06-Grievance">
                        <i class="fas fa-comments"></i>
                        <span class="links_name">Grievance</span>
                    </a>
                    <a href="javascript:void(0);" class="module-link" data-view="BL07-POSH">
                        <i class="fas fa-female"></i>
                        <span class="links_name">POSH</span>
                    </a>
                    <a href="javascript:void(0);" class="module-link" data-view="BL08-Training">
                        <i class="fas fa-graduation-cap"></i>
                        <span class="links_name">Training</span>
                    </a>
                    <a href="javascript:void(0);" class="module-link" data-view="BL10-Procurement">
                        <i class="fas fa-boxes"></i>
                        <span class="links_name">Procurement</span>
                    </a>
                    <a href="javascript:void(0);" class="module-link" data-view="BL09-Vendor Onboarding">
                        <i class="fas fa-file-alt"></i>
                        <span class="links_name">Vendor/Distributor</span>
                    </a>
                    <a href="document_management.jsp">
                        <i class="bx bx-folder"></i>
                        <span class="links_name">D.M.S</span>
                    </a>
                </div>
            </li>
        </ul>
    </aside>
    <main>
        <!-- Placeholder content area -->
    </main>
    <script>
        (function() {
            var toggleLink = document.querySelector('.modules-toggle');
            if (!toggleLink) {
                return;
            }
            toggleLink.addEventListener('click', function(event) {
                event.preventDefault();
                var parentItem = toggleLink.parentElement;
                if (parentItem) {
                    parentItem.classList.toggle('open');
                }
            });
        })();
    </script>
    <script>
        (function() {
            function activateView(labelText) {
                try {
                    var parentDoc = window.parent && window.parent.document;
                    if (!parentDoc) {
                        return;
                    }
                    var labels = Array.from(parentDoc.querySelectorAll('label'));
                    var targetLabel = labels.find(function(el) {
                        return el.textContent && el.textContent.trim() === labelText;
                    });
                    if (targetLabel && targetLabel.parentElement) {
                        var parent = targetLabel.parentElement;
                        if (typeof parent.scrollIntoView === 'function') {
                            parent.scrollIntoView({ block: 'center', behavior: 'instant' });
                        }
                        if (typeof parent.click === 'function') {
                            parent.click();
                        }
                    }
                } catch (e) {
                    // Ignore errors locating or interacting with the requested view
                }
            }

            var navLinks = document.querySelectorAll('.nav-links li a');
            var homeLink = document.querySelector('.nav-links li a.home-link');
            if (homeLink) {
                homeLink.addEventListener('click', function(event) {
                    activateView('BL01-Landingpage');
                    setActiveLink(navLinks, homeLink);
                    if (event && typeof event.preventDefault === 'function') {
                        event.preventDefault();
                    }
                });
            }

            var inboxLink = document.querySelector('.nav-links li a.inbox-link');
            if (inboxLink) {
                inboxLink.addEventListener('click', function(event) {
                    event.preventDefault();
                    setActiveLink(navLinks, inboxLink);
                    try {
                        var parentWindow = window.parent || null;
                        if (!parentWindow) {
                            return;
                        }
                        if (typeof parentWindow.loadWorklist === 'function') {
                            parentWindow.loadWorklist('0', 'My Queue', '', '', '', '', '20', '');
                            return;
                        }
                        if (parentWindow.iFrameWorkitemListRef &&
                            typeof parentWindow.iFrameWorkitemListRef.ReloadWorkitemList === 'function') {
                            parentWindow.iFrameWorkitemListRef.ReloadWorkitemList('0', 'My Queue', '', '', '', '', '20', '');
                        }
                    } catch (e) {
                        // Ignore errors while attempting to trigger the parent inbox load
                    }
                });
            }

            var createNewLink = document.querySelector('.nav-links li a.create-new-link');
            if (createNewLink) {
                createNewLink.addEventListener('click', function(event) {
                    event.preventDefault();
                    setActiveLink(navLinks, createNewLink);
                    try {
                        var parentWindow = window.parent || null;
                        if (!parentWindow) {
                            return;
                        }

                        var selectedView = parentWindow.selectedViewName;
                        if (!selectedView) {
                            return;
                        }
                        selectedView = String(selectedView).trim();

                          var worklistMap = {
                            'BL02-Eoffice': ['101', 'EOFFICE', 'I', 'N', '31', 'A', '20', ''],
                            'BL03-Legal Case': ['65', 'Legal Case Management', 'I', 'N', '31', 'A', '20', ''],
                            'BL04-RTI Management': ['122', 'RTIProcess_Start Event_1', 'I', 'N', '31', 'A', '20', ''],
                            'BL05-MinistryQuery': ['92', 'MinistryQuery_Initiator', 'I', 'N', '31', 'A', '20', ''],
                            'BL06-Grievance': ['25', 'Grievance Management', 'I', 'N', '31', 'A', '20', ''],
                            'BL07-POSH': ['102', 'Posh process_Initiator', 'I', 'N', '31', 'A', '20', ''],
                            'BL08-Training': ['89', 'ExternalTraining - Survey', 'I', 'N', '31', 'A', '20', ''],
                            'BL09-Vendor Onboarding': ['125', 'VendorOnboarding_Initiator', 'I', 'N', '31', 'A', '20', ''],
                            'BL10-Procurement': ['142', 'Procurement_Initiator', 'I', 'N', '31', 'A', '20', ''],
                        };
                        var params = worklistMap[selectedView];
                        if (!params) {
                            return;
                        }

                        if (typeof parentWindow.loadWorklist === 'function') {
                            parentWindow.loadWorklist.apply(parentWindow, params);
                            setTimeout(function () {
    try {
        var parentWin = window.parent || null;
        if (!parentWin) return;

        var parentDoc = parentWin.document;
        if (!parentDoc) return;

        var iframes = parentDoc.querySelectorAll("iframe");

        for (var i = 0; i < iframes.length; i++) {
            try {
                var win = iframes[i].contentWindow;
                if (!win) continue;

                if (typeof win.newWorkitemClickWrapper === "function") {
                    win.newWorkitemClickWrapper();
                    console.log("newWorkitemClickWrapper() called from other iframe");
                    break;
                }
            } catch (e) {
                // ignore cross-origin or inaccessible iframe
            }
        }
    } catch (e) {
        console.log("Error while calling newWorkitemClickWrapper in other iframe:", e);
    }
}, 1000);

                            return;
                        }

                        if (parentWindow.iFrameWorkitemListRef &&
                            typeof parentWindow.iFrameWorkitemListRef.ReloadWorkitemList === 'function') {
                            parentWindow.iFrameWorkitemListRef.ReloadWorkitemList.apply(
                                parentWindow.iFrameWorkitemListRef,
                                params
                            );
                        }
                    } catch (e) {
                        // Ignore errors while attempting to trigger the parent create-new action
                    }
                });
            }

            var reportsLink = document.querySelector('.nav-links li a.reports-link');
            if (reportsLink) {
                reportsLink.addEventListener('click', function(event) {
                    if (event && typeof event.preventDefault === 'function') {
                        event.preventDefault();
                    }
                    activateView('BL11-Reports');
                    setActiveLink(navLinks, reportsLink);
                });
            }

            var moduleLinks = document.querySelectorAll('.submenu a.module-link[data-view]');
            if (moduleLinks.length) {
                moduleLinks.forEach(function(link) {
                    link.addEventListener('click', function(event) {
                        if (event && typeof event.preventDefault === 'function') {
                            event.preventDefault();
                        }
                        var viewName = link.getAttribute('data-view');
                        if (viewName) {
                            activateView(viewName);
                        }
                        setActiveLink(navLinks, link);
                    });
                });
            }

            var inboxItem = inboxLink ? inboxLink.closest('li') : null;
            var createNewLink = document.querySelector('.nav-links li a.create-new-link');
            var createNewItem = createNewLink ? createNewLink.closest('li') : null;
            var reportsItem = reportsLink ? reportsLink.closest('li') : null;

            function setActiveLink(allLinks, activeLink) {
                allLinks.forEach(function(link) {
                    link.classList.remove('active');
                });
                if (activeLink) {
                    activeLink.classList.add('active');
                }
            }

            function setItemVisibility(item, shouldShow) {
                if (!item) {
                    return;
                }
                item.style.display = shouldShow ? '' : 'none';
            }

            var lastViewName = null;
            function applyViewVisibility() {
                var viewName = null;
                try {
                    var parentWindow = window.parent || null;
                    if (parentWindow && parentWindow.selectedViewName != null) {
                        viewName = String(parentWindow.selectedViewName).trim();
                    }
                } catch (e) {
                    // Ignore inability to read selected view
                }

                if (viewName === lastViewName) {
                    return;
                }
                lastViewName = viewName;

                var hideInbox = false;
                var hideCreate = false;
                var hideReports = false;

                if (viewName === 'BL12-searchandpending') {
                    hideCreate = true;
                } else if (viewName === 'BL11-Reports') {
                    hideInbox = true;
                    hideCreate = true;
                    hideReports = false;
                    if (reportsLink) {
                        setActiveLink(navLinks, reportsLink);
                    }
                }

                setItemVisibility(inboxItem, !hideInbox);
                setItemVisibility(createNewItem, !hideCreate);
                setItemVisibility(reportsItem, !hideReports);
            }

            applyViewVisibility();
            setInterval(applyViewVisibility, 500);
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
                        'iframe[src*="landingpagebl"], iframe[src*="eofficenav"] { width: 100% !important; height: 100% !important; min-height: 330px !important; }' +
                        'td:has(> iframe[src*="landingpagebl"]), td:has(> iframe[src*="eofficenav"]) { height: 100% !important; padding: 0 !important; }';
                    parentDoc.head.appendChild(style);
                } catch (e) {
                    console.error('Cannot hide title bar:', e);
                }
            }

            var trackedIframe = null;
            var lastAppliedHeight = 0;
            var heightUpdateScheduled = false;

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
                    ) + 50;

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

            if (document.readyState === 'loading') {
                document.addEventListener('DOMContentLoaded', init);
            } else {
                init();
            }

            setTimeout(init, 100);
            setTimeout(adjustIframeHeight, 500);
            setTimeout(adjustIframeHeight, 1000);

            window.addEventListener('resize', adjustIframeHeight);
            window.addEventListener('load', adjustIframeHeight);

            if (window.MutationObserver) {
                var observer = new MutationObserver(function() {
                    adjustIframeHeight();
                });
                observer.observe(document.body, {
                    childList: true,
                    subtree: true,
                    attributes: true
                });
            }
        })();
    </script>
</body>
</html>
