<%@page import="com.verizon.vrepairone.admin.global.cache.ApplicationCacheData"%>
<%@page import="com.verizon.vrepairone.admin.global.cache.VRNameValuePair"%>
<%@page import="com.verizon.vrepairone.admin.global.AppVersionReader"%>
<%@page import="com.verizon.vrepairone.admin.user.SessionCache"%>
<%@page import="com.verizon.vrepairone.admin.user.SessionCacheConstants"%>
<%@page import="com.verizon.vrepairone.admin.user.UserInfo"%>
<%@page import="java.util.Enumeration"%>
<%@page import="java.util.Hashtable"%>
<%@page import="com.verizon.vrepairone.admin.global.ApplicationConstants"%>
<%
	response.setHeader("Cache-Control", "no-cache"); //HTTP 1.1
	response.setHeader("Pragma", "no-cache"); //HTTP 1.0
	response.setHeader("Expires", "0"); //Prevents cache at proxy
%>
<%
	AppVersionReader propFileApp = AppVersionReader.getInstance();
	String appVersion = propFileApp.getProperty("app.version");
	SessionCache sessCache = SessionCache.getSessionCache(request);
	UserInfo userInfo = null;
	Boolean dateHourFromat = false;
	if (sessCache == null)
	{
		// Handle error here.\
		System.out.println("Session object is null!!");
	}
	else
	{
		userInfo = (UserInfo) sessCache.getFromSessionCache(SessionCacheConstants.LOGGEDIN_USERCONTEXT);
		if (userInfo == null)
		{
			// Handle error here.
			System.out.println("User Info object is null!!");
		}
		else
		{
			String userPermissions = userInfo.getScreenPermissions().toString();
		}
	}
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="X-UA-Compatible" content="IE=EDGE" >
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">

<title>vRepair One Administration</title>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/jquery/jquery-3.6.0.min.js"></script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/jquery/jquery-migrate-3.4.1.min.js"></script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/jquery/jquery-ui-1.13.2.min.js"></script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/jquery/jquery.bgiframe_2.1.1.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/jquery/jquery.jstree.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/Grid/GridE.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/jquery/grid.locale_en.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/jquery/jquery.jqGrid.min.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/jquery/plugins/menu/jquery.ui.menu.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/jquery/plugins/layout/jquery.layout_latest.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/jquery/plugins/hotkeys/jquery.hotkeys.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/jquery/plugins/tabext/ui.tabs.extensions.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/jquery/plugins/epiclock/jquery.epiclock.min.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/jquery/plugins/blockUI/jquery.blockUI.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/jquery/plugins/mask/ui.mask.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/jquery/plugins/formvalidation/jquery.validate.min.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/jquery/plugins/forms/jquery.form.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/jquery/plugins/loadSelectValues.jquery.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/jquery/jquery_ui_timepicker_addon.js"> </script>


<link type="text/css" href="<%=request.getContextPath()%>/css/vrepair/ICSuite_2_0_18.css" rel="stylesheet" />
<script type="text/javascript" src="<%=request.getContextPath()%>/js/vrepair/datetimepicker_css.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/vrepair/ICSuite_2_0_18.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/vrepair/ICSuite_2_0_18_predefined_masks.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/vrepair/ICSuite_2_0_18_custom_settings.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/vrepair/icdatetimemask_ICS_settings.js"> </script>

<script type="text/javascript" src="<%=request.getContextPath()%>/js/vrepair/date.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/vrepair/vr.global.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/vrepair/vr.ajax.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/vrepair/vr.nestedmenu.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/vrepair/vr.tabwrapper.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/vrepair/vr.timerutils.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/vrepair/vr.validationutils.js"> </script>

<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/useradmin.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/workSortingCodes.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/workSortingCodesCenterAdmin.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/defaultGuiOptions.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/broadcastMessage.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/mailGroupAdmin.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/customizeWorklist.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/alternateCenter.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/codeAdmin.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/CenterRoutingValidation.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/lineMessages.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/centerTemplate.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/codeAdminHelper.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/defineWSC.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/userCenterAdmin.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/PrioritizationAdmin.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/pgaUserFAAAdmin.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/lFANotificationCandidacyJs.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/reportPriority.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/nationalGroupAdminJs.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/nationalGroupAdminGroupJs.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/nationalGroupAdminExclusionsJs.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/fttpGroupAdminExclusions.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/fttpGroupAdminRules.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/fttpGroupAdmin.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/centerProfileAdmin.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/activityLogFilter.js"> </script>

<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/escalationAdmin.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/escalationCenter.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/escalationCenterRouting.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/escalationOwner.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/escalationDefault.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/GroupCenterRouting.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/DefinePermissionGroup.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/workList.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/centerOptions.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/centerTestingOptions.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/centerAdminMainPanel.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/permGroupAdminMainPanel.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/faaAdminMain.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/faaAdmin.js"> </script>
<!--<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/createFaaAdmin.js"> </script>-->
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/faaWCAdmin.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/screeningRuleValidation.js"></script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/screeningRuleSetAdmin.js"></script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/screeningRuleAdmin.js"></script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/scrubberCandidacyAdmin.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/screeningRulePanel.js"></script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/notificationAdmin.js"></script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/notificationRuleList.js"></script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/notificationTemplate.js"></script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/notificationTimer.js"></script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/notificationRules.js"></script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/ZoneAdmin.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/responsibleOrganisation.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/userAdminMainPanel.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/WSCRoutingAdmin.js"></script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/WSCRoutingValidation.js"></script>

<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/emailTemplate.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/emailTemplateList.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/emailTemplateDetails.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/FlashTemplate.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/FlashTemplateCreate.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/FlashTemplateList.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/MastarsTemplate.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/MastarsTemplateCreate.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/MastarsTemplateList.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/flashDirector.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/AutoDialerCandidacyAdmin.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/scriptsAdminList.js"></script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/scriptsAdminDetails.js"></script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/scriptAdminFunction3.js"></script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/scriptAdminFunction4.js"></script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/scriptsAdminDetailsCreate.js"></script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/commitmentArrivalMain.js"></script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/commitmentGroupTroubles.js"></script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/wcGroupAdmin.js"></script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/groupTroubleExclusion.js"></script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/OASISAutoCreateCandidacy.js"></script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/createMailGroup.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/copyDialog.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/HandoffLyr1Template.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/HandoffLyr1TemplateCreate.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/HandoffLyr1TemplateList.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/groupReportDefaults.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/groupReportDefaultsTemplateList.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/groupReportDefaultsTemplateCreate.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/groupReportSchedule.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/groupReportScheduleList.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/groupReportScheduleCreate.js"> </script>


<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/oasisAutoDelayCandidacy1.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/Notification2List.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/Notification2Create.js"> </script>

<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/newsAdmin.js"> </script>

<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/tier2Client.js"> </script>

<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/userAdminHierarchy.js"> </script>

<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/wscAdmin.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/wscRuleSetAdmin.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/wscRuleAdmin.js"> </script>

<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/ticketDistributionProfileAdmin.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/ticketDistributionUserMappingAdmin.js"> </script>


<link type="text/css" href="<%=request.getContextPath()%>/js/Grid/Borders/Grid.css" rel="stylesheet" />
<link type="text/css" href="<%=request.getContextPath()%>/css/jquery/jquery-ui-1.13.2.min.css" rel="stylesheet" />
<link type="text/css" href="<%=request.getContextPath()%>/css/jquery/ui.menu.css" rel="stylesheet" />
<link type="text/css" href="<%=request.getContextPath()%>/css/jquery/ui.jqgrid.css" rel="stylesheet" />
<link type="text/css" href="<%=request.getContextPath()%>/css/jquery-ui-timepicker-addon.min.css" rel="stylesheet" />
<link type="text/css" href="<%=request.getContextPath()%>/css/flexbox/jquery.flexbox.css"  rel="stylesheet"/>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/flexbox/jquery.flexbox.js"></script>


<link type="text/css" href="<%=request.getContextPath()%>/css/vrepair/vrepair.common.css" rel="stylesheet" />

<script type="text/javascript">
	// Compatibility shim for older plugins - restore $.browser
	if (!jQuery.browser) {
		jQuery.browser = {};
		jQuery.browser.mozilla = /mozilla/.test(navigator.userAgent.toLowerCase()) && !/webkit/.test(navigator.userAgent.toLowerCase());
		jQuery.browser.webkit = /webkit/.test(navigator.userAgent.toLowerCase());
		jQuery.browser.opera = /opera/.test(navigator.userAgent.toLowerCase());
		jQuery.browser.msie = /msie/.test(navigator.userAgent.toLowerCase()) || /trident/.test(navigator.userAgent.toLowerCase());
		jQuery.browser.version = navigator.userAgent.match(/(?:rv|it|ra|ie)[\/: ]([\d.]+)/) ? RegExp.$1 : '0';
	}
	(function($) {
		if (!$.jgrid) {
			console.log("Creating $.jgrid");
			$.jgrid = {};
		}
		if (!$.jgrid.formatter) {
			console.log("Creating $.jgrid.formatter");
			$.jgrid.formatter = {};
		}
		
		// Integer formatter
		if (!$.jgrid.formatter.integer) {
			console.log("Creating $.jgrid.formatter.integer");
			$.jgrid.formatter.integer = {
				thousandsSeparator: ",",
				defaultValue: "0"
			};
		}
		
		// Number formatter
		if (!$.jgrid.formatter.number) {
			console.log("Creating $.jgrid.formatter.number");
			$.jgrid.formatter.number = {
				decimalSeparator: ".",
				thousandsSeparator: ",",
				decimalPlaces: 2,
				defaultValue: "0.00"
			};
		}
		
		// Currency formatter
		if (!$.jgrid.formatter.currency) {
			console.log("Creating $.jgrid.formatter.currency");
			$.jgrid.formatter.currency = {
				decimalSeparator: ".",
				thousandsSeparator: ",",
				decimalPlaces: 2,
				prefix: "",
				suffix: "",
				defaultValue: "0.00"
			};
		}
		
		if (!$.jgrid.formatter.date) {
			console.log("Creating $.jgrid.formatter.date");
			$.jgrid.formatter.date = {
				dayNames: ["Sun","Mon","Tue","Wed","Thr","Fri","Sat","Sunday","Monday","Tuesday","Wednesday","Thursday","Friday","Saturday"],
				monthNames: ["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec","January","February","March","April","May","June","July","August","September","October","November","December"],
				AmPm: ["am","pm","AM","PM"],
				S: function(b) {
					return b < 11 || b > 13 ? ["st","nd","rd","th"][Math.min((b - 1) % 10, 3)] : "th";
				},
				srcformat: "Y-m-d",
				newformat: "d/m/Y",
				masks: {
					ISO8601Long: "Y-m-d H:i:s",
					ISO8601Short: "Y-m-d",
					ShortDate: "n/j/Y",
					LongDate: "l, F d, Y",
					FullDateTime: "l, F d, Y g:i:s A",
					MonthDay: "F d",
					ShortTime: "g:i A",
					LongTime: "g:i:s A",
					SortableDateTime: "Y-m-d\\TH:i:s",
					UniversalSortableDateTime: "Y-m-d H:i:sO",
					YearMonth: "F, Y"
				},
				reformatAfterEdit: false
			};
		}
		
		console.log("Inline jqGrid formatters initialized successfully");
		console.log("$.jgrid.formatter.integer:", $.jgrid.formatter.integer);
	})(jQuery);
	
</script>
<%-- <script type="text/javascript" src="<%=request.getContextPath()%>/js/jquery/csFeedback.js"></script> --%>

<style type="text/css">
.ui-menu .ui-icon,.ui-menu .ui-hotkey-text {
	float: right;
}


.ui-menu {
	width: 185px;
	position: absolute;
}

.ui-layout-pane-north,ui-layout-pane-south {
	overflow: hidden;
}

.ui-layout-pane-center {
	overflow: auto;
}
.vr_tab{
	overflow: hidden;
}
</style>


<script type="text/javascript">

$(document).ready(function () {

	appContext = "<%=request.getContextPath()%>";
	appVersion = "<%=appVersion%>";
	
	webserverHostName = "<%=ApplicationCacheData.getWebServerHostName()%>";

	weblogicInstance =  "<%=ApplicationCacheData.getWeblogicInstance()%>";
	/* Create layouts  - check out http://layout.jquery-dev.net */
	mylayout = $('body').layout({
		defaults: {
			resizerClass:         "vr-layout-resizer",
			togglerClass:         "vr-layout-toggler",
			togglerLength_open:		30,
			togglerLength_closed:	30,			
			spacing_closed:        4,
			spacing_open:        4,
			initClosed:            false,
			fxName:					"slide",
			fxSpeed_open:			750,
			fxSpeed_close:			1500,
			showOverflowOnHover: 	false,
			fxSettings_open:		{easing: "easInQuint"},
			fxSettings_close:		{easing: "easoutQuint"}
		},
		north: {
			slidable:				false,
			resizable:				false,			
			minSize:				65,
			maxSize:				65,
			fxName:                "none",
			spacing_closed:        4,
			togglerLength_closed:  "100%",
			togglerTip_open:		"Click to close menu/toolbar",
			togglerTip_closed:		"Click to open menu/toolbar"			
		},
		center: {
			showOverflowOnHover: 	false
		},
		south: {
			slidable:				false,
			resizable:				false,			
			minSize:				22,
			maxSize:				22,
			fxName:                "none",
			spacing_closed:        4,
			togglerLength_closed:  "100%",
			slideTrigger_open:		"mouseover",
			togglerTip_open:		"Click to close the status bar",
			togglerTip_closed:		"Click to open the status bar"			

		}
	});


	initializeTabs("#top_level_tab_container", {tabsClosable:true});

	//Set the user information to be used globally, including permissions
	var name = "<%=userInfo.getUserName()%>";
	var uid = "<%=userInfo.getUserID()%>";
	var ctrN = "<%=userInfo.getUserCenterName()%>";
	var grp = "<%=userInfo.getUserPermissionGroup()%>";
	var ctrT = "<%=userInfo.getUserCenterType()%>";
	var ctrID = "<%=userInfo.getUserCenterID()%>";
	var userIP = "<%= userInfo.getHostName().toString() %>";
	var perm = <%=userInfo.getScreenPermissions().toString()%>;
	var permDSAE = <%=userInfo.getscreenPermissionsForAeCore().toString()%>;
	var guiOpts = <%=userInfo.getGuiOptions().toString() %>;
	
	var userCenterAdminDetails = <%=userInfo.getUserCenterAdminDetails().toString() %>;
	var screenAccessLevel = <%=userInfo.getScreenAccessLevelGlobalParam().toString() %>;
	var centerIdForCodeTable = <%=userInfo.getCenterIdGlobalParam().toString() %>;
	
	var userGrp = "<%=userInfo.getUserGroup()%>";
	
	setUserInfo(name,uid,ctrN, grp, ctrT, ctrID, userIP, perm, guiOpts, userGrp,permDSAE, userCenterAdminDetails, screenAccessLevel, centerIdForCodeTable);

	setWindowTitleMain();
	//var is24HrFormat = "<%=dateHourFromat%>  ";  // Set this from default GUI options

	setClock('#vr_curr_date_time_val', is24HrFormat);

	initSessionTimeoutTimer(sessionTimeoutMins, alertBeforeSessionTimeoutMins);
	
	jQuery.epiclock(EC_RUN, 500);

	$.jstree._themes = "<%=request.getContextPath()%>/css/jquery/jstree_themes/";

	$(".ui-layout-north").mouseenter(function (e){
		if (!$(e.target).closest('.vr-toolbar-menu').length) {
			$(".vr-toolbar-menu ul").hide();
		}
	});

	//ClickStream Integration - VEMI
	var fName = "<%=userInfo.getUserFirstName()%>";
	var lName = "<%=userInfo.getUserLastName()%>";
	var isChrome = /chrome/i.test(navigator.userAgent); // returns true when it is Chrome else false
	
	$(".menuicon").each(function() {
		var $mymenuicon = $(this);
		var $myul = $mymenuicon.next("ul");

		$myul.find("li a[command]").each(function(){
			var cmd = getMenuCommandDetails($(this).attr("command"));
			if(cmd.commandCode == null)
			{
				$(this).addClass("ui-state-disabled");
			}
			else
			{
				permDetails = getPermissionDetails(cmd.permissionKey);
				(permDetails.allowed == true)?$(this).removeClass("ui-state-disabled"):$(this).addClass("ui-state-disabled");
				$(this).data("COMMAND_DETAILS", cmd);
			}
		});
		// Now create the menu
		$myul.nestedmenu({
			select: function(event, ui) {
				if(ui == null || ui.item == null)
				{
					return;
				}
				$(this).hide();

				if(ui.item.children("a").hasClass("ui-state-disabled") || ui.item.hasClass("ui-state-disabled"))
					return;

				var cmdDetails = ui.item.children("a").data("COMMAND_DETAILS");

				if(!cmdDetails)
				{
					return;
				}
				else
				{
					if(cmdDetails.isURL)
					{
						var reloadIfExists = (cmdDetails.tabGroupId != null);
						addTab("#top_level_tab_container" , cmdDetails.tabTitle, cmdDetails.url, {reloadIfExists:reloadIfExists,uniqueTabGroupKey: cmdDetails.tabGroupId });
					}
					else
					{
						// TODO - need to see how to execute the javascript calls.
						if(window[cmdDetails.url])
						{
							window[cmdDetails.url](event, ui, cmdDetails);
						}
						else
						{
							VRModalAlert('Invalid Function name set');
						}
					}
				}
			}
		})
		.hide();

		$mymenuicon.mouseover(function() {
			// Hide all my menus first
			$(".vr-toolbar-menu ul").hide();
			
			var $nestedmenu = $(this).next("ul");
			$nestedmenu.show().css({left:0, top:0}).position({
				my: "center top",
				at: "right bottom",
				of: this
			});
			mylayout.allowOverflow($nestedmenu);
		});
		
		// Keep menu visible while hovering over it
		$myul.mouseenter(function() {
			$(this).show();
		});
		
		// Hide menu when mouse leaves
		$myul.mouseleave(function() {
			$(this).hide();
		});		
	});
	
	$('li a.vr_links').click( function() {
		var link = $(this).attr('href');
		if(link != null)
		{
			window.open(link);
		}
	});

	// Handle logout command
	$('#logout').click( function(){
		/*
		 * make the request to logoutAction to check if there are any assigned TRs
		 * If exists - show dialog and handle logout
		 */
		handleLogout();
	});

	$('#vr_mailbox').click(function(){
		// TODO - handle the mailbox/alert functionality like the notification icon in the .NET
		
		notImplemented();
	});
	$('#printThis').click( function(){
		
		handlePrint();
	});
	
	$('#copyID').click( function()
	{
		if(tabTitleName != "")
		{
			copydlg.init(userInfo,tabTitleName);
		}
	});
	

	setAppStatusMessage('Initialized application successfully');
});

function notImplemented()
{
	VRModalAlert('Not Implemented. Check back soon!');
};
function handlePrint()
{
	window.print();
};

function handleLogout(i_params)
{
	var params = "command=CHECK_ASSIGNED";
	
	if(i_params != null)
		params = i_params;
	
	makeServerRequest(false, appContext+logoutPage, params, { expectedDataType:"json", callback: function(isError, context, servResponse){
			if(isError || servResponse == null || servResponse == 'undefined')
			{
				VRModalAlert('Unexpected error occurred ');
			}
			else
			{
				// Now check what the response code is
				var myResponse = getJasonObj(servResponse);
								
				if(myResponse.responseCode != "SUCCESS")
				{
					VRModalAlert('Error occurred - ' + myResponse.successFailureMsg);
				}
				else if(myResponse.resultData == null)
				{
					VRModalAlert('Unknown error occurred during logout operation');
				}
				else
				{
					window.parent.closeWindow(); // changed it after adding iframe
					//window.close();
					/*if(myResponse.resultData.resultCode == "TRS_ASSIGNED")
					{
						showLogoutDropAlert();
					}
					else
					{
						// Take the user to login page. 
						//window.location = appContext+loginPage+'?errorString=Successfully%20logged%20out%20of%20the%20application';
						window.location
						return;
					}*/
				}
			}
		}
	});
}

function showLogoutDropAlert()
{
	$('#logout_drop_dialog').dialog({
		modal:true,
		title:'Logout confirmation',
		width:400,
		buttons:{
					"Drop All": function()
					{
						$(this).dialog('close');
						return handleLogout("command=DROP_AND_LOGOUT&dropFuncCode=DROP");
					},
					"Drop All Non-HLD":function()
					{
						$(this).dialog('close');
						return handleLogout("command=DROP_AND_LOGOUT&dropFuncCode=HDROP");
					},
					"Drop None":function()
					{
						$(this).dialog('close');
						return handleLogout("command=LOGOUT");
					}
		}
	});
}


function triggerGridChange(option){		
	var selectedVal = option.value;
	var id = jqId(option.id);
	//$(id+" option[selected='selected']").removeAttr('selected');
	//$(id+" option[value='"+ selectedVal +"']").attr('selected', 'selected');
	$(option).find("option[selected='selected']").removeAttr('selected');
	$(option).find("option[value='"+ selectedVal +"']").attr('selected', 'selected');
}

function jqId(id) {
    return "#" + id.replace(/ /g , '\\ ').replace(/\(/g , '\\(').replace(/\)/g , '\\)');
}

var dynamicGridWidth = 990;

$(window).resize(function() { 
	
	dynamicGridWidth = $(window).width()- 28;
	$('#emailTemplateListTable').setGridWidth(dynamicGridWidth);
	$('#mastarsTemplateListTable').setGridWidth(dynamicGridWidth);
	$('#flashTemplateListTable').setGridWidth(dynamicGridWidth);
	$('#HandoffLyr1ListTable').setGridWidth(dynamicGridWidth);
	$('#groupReportDefaultsTemplateListTable').setGridWidth(dynamicGridWidth);
	$('#groupScheduledListTable').setGridWidth(dynamicGridWidth);
	$("#defaultGuiOptionsContainer #resultsTable").setGridWidth(dynamicGridWidth);
	$('#flashDirGridTable').setGridWidth(dynamicGridWidth);
	$('#resOrgTable').setGridWidth(dynamicGridWidth);
	$("#gridTableContainer #resultsTable").setGridWidth(dynamicGridWidth);
	//$("#WSCContainer #WorkSortingCode_Set_Grid").setGridWidth(dynamicGridWidthForScAdmin);
	//$('#scriptsListTable').setGridWidth(dynamicGridWidthForScAdmin);
	$("#rpaContainer #rpaTable").setGridWidth(dynamicGridWidth);
	//$("#oasisAutoDelayContainer #criteriaTableOADC").setGridWidth(dynamicGridWidthForOAsisDly);
	
}); 

</script>

</head>

<body class="vrloginbody vrmain">
<!--  Top Toolbar Menu div -->
<div class="ui-layout-north ui-widget ui-widget-content vr-layout-north"><!--  Start of Tool bar content -->
<div style="float: left; width: 1020">
<table width=1000 class="vr-toolbar" >
	<tr>
		<td>
		<table style="position: relative; left: 80px; align:center; width:725px; height:50px" >
			
			
			<tr class="vr-toolbar-menu">
				<td width=45><a id="TRMMenu" class="menuicon"> <img align="top" src="<%=request.getContextPath()%>/images/trm_menu.gif"></img> <br />
				Admin</a>
				<ul style="list-style:none!important;">
					<li><a href="#" command="PERM_GRP_ADMIN"> Permission Group Admin </a></li>
					<li><a href="#" command="USER_ADMIN"> User Admin </a></li>
					<li><a href="#" command="CTR_ADMIN"> Center Admin </a></li>
					<li><a href="#" command="CODE_ADMIN"> Code Admin </a></li>
					<li><a href="#" command="CTR_RTR_ADMIN"> Center Routing Admin </a></li>
					<li><a href="#" command="CTR_RTR_VAL"> Center Routing Validation </a></li>
					<li><a href="#" command="DEF_GUI_OPT"> Default GUI Options </a></li>
					<li><a href="#" command="BROAD_MSG"> Broadcast Message </a></li>
					<li><a href="#" command="LINE_MSG"> Line Messages </a></li>
					<li><a href="#" command="MAIL_GRP_ADMIN"> Mail Group Admin </a></li>
					<li><a href="#" command="CUST_WORKLIST"> Customize Worklist </a></li>
					<li><a href="#" command="EMAIL_TEMPLATE"> Email Template</a></li>
					<li><a href="#" command="FLASH_TEMPLATE">Flash Template</a></li>
					<li><a href="#" command="MASTARS_TEMPLATE">MASTARS Template</a></li>
					<li><a href="#" command="ACT_LOG_FILTER">Activity Log Filter</a></li>
					<li><a href="#" command="HANDOFF_LAYER1_TEMPLATE">Handoff Layer 1 Template</a></li>
					<li><a href="#" command="GROUP_REPORT_DEFAULTS">Group Report Defaults</a></li>
					<li><a href="#" command="NEWS_ADMIN">News Admin</a></li>
					<li><a href="#" command="TIER2_CLIENT">Tier 2 Client</a></li>
				</ul>
				</td>
				<td width=55><a id="GTRMMenu" class="menuicon"> <img align="top" src="<%=request.getContextPath()%>/images/gtrm_menu.gif"></img> <br />
				Screening/WSC </a>
				<ul style="list-style:none!important;">
					<li><a href="#" command="PRT_ADMIN"> Prioritization Admin </a></li>
					<li><a href="#" command="SCRIPT_ADMIN"> Scripts Admin </a></li>
					<li><a href="#" command="SCR_RULES_ADMIN"> Screening Rules Administration </a></li>
					<li><a href="#" command="SCR_RULES_VAL"> Screening Rules Validation </a></li>
					<li><a href="#" command="WSC_RULES_ADMIN"> WSC Routing Admin </a></li>
					<li><a href="#" command="WSC_RTNG_ADMIN"> WSC Routing Validation </a></li>
					<li><a href="#" command="SCRBR_CAND_ADMIN"> Scrubber Candidacy Admin </a></li>
					<li><a href="#" command="ZONE_ADMIN"> Zone Admin </a></li>
					<li><a href="#" command="AUTO_DIALER_ADMIN"> Auto Dialer Candidacy Admin </a></li>
					<li><a href="#" command="LFA_NOTIF_CAND">LFA Notification Candidacy </a></li>
					<li><a href="#" command="RESP_ORGAN"> Responsible Organization </a></li>
					<li><a href="#" command="NOTIF_ADMIN"> Notification Administration </a></li>
					<li><a href="#" command="REPORT_PRI_ADMIN"> Report Priority Admin </a></li>
					<li><a href="#" command="OASIS_CANDIDACY"> OASIS Auto Create Candidacy </a></li>
					<li><a href="#" command="FLAS_DIRE"> Flash Director </a></li>
					<li><a href="#" command="OASIS_AUTO_DELAY_CANDIDACY">OASIS Auto Delay Candidacy</a></li>
					<li><a href="#" command="NOTIFICATION_NEW">Notification 2.0</a></li>	
					<li><a href="#" command="GROUP_SCHEDULE_CREATE">Group Scheduled Create</a></li>
					<li><a href="#" command="WSC_ADMIN">WSC 2.0 Admin</a></li>
					<li><a href="#" command="TD_PROFILE_ADMIN">Ticket Distribution Profile Admin</a></li>
					<li><a href="#" command="TD_USER_MAPPING_ADMIN">Ticket Distribution Profile User Mapping Admin</a></li>
				</ul>
				</td>
				<td nowrap="nowrap" width=140><a id="WorklistMenu" class="menuicon"> <img align="top" src="<%=request.getContextPath()%>/images/wrklist_menu.gif"></img> <br/>
				Commitments/Group Admin </a>
				<ul style="list-style:none!important;">
					<li><a href="#" command="COMMITT_ARRIVALS_ADMIN"> Commitment & Arrivals</a></li>
					<li><a href="#" command="FAA_ADMIN_MAIN"> FAA Admin </a></li>
					<li><a href="#" command="FTTP_GRP_ADMIN"> FTTP Group Admin </a></li>
					<li><a href="#" command="NAT_GRP_ADMIN"> National Group Admin </a></li>
					<li><a href="#" command="GRP_CENTER_ROUTING"> Group Center Routing</a></li>
				</ul>
				</td>
			
			<!--	<td nowrap="nowrap" width=110><a id="FlashMenu" class="menuicon"> <img align="top" src="<%=request.getContextPath()%>/images/gtrm_menu.gif"></img> <br />
				OASIS Flash Admin </a>				
				<ul style="list-style:none!important;">-->
					<!--<li><a href="#" command="FLAS_SEVER"> Flash Severity </a></li> -->
					<!--<li><a href="#" command="FLAS_ORG"> Flash Organization </a></li>-->
					<!--<li><a href="#" command="FLAS_EQUIP"> Flash Equipment </a></li>-->
					<!--<li><a href="#" command="FLAS_NET"> Flash Network </a></li>-->
					<!--<li><a href="#" command="FLAS_DIRE"> Flash Director </a></li>-->
					<!--<li><a href="#" command="FLAS_IMPACT"> Flash Impact </a></li>-->
					 <!--<li><a href="#" command="FLAS_SUB_NET"> Flash Sub Network </a></li>-->
					 <!--<li><a href="#" command="FLAS_CRITE"> Flash Criteria </a></li>-->
					 <!--<li><a href="#" command="FLAS_CRITE_MAPP"> Flash Criteria Mapping </a></li>-->
					 <!--<li><a href="#" command="FLAS_SUB_NET_MAPP"> Flash Sub Network Mapping </a></li>-->
					
				<!--</ul>
				</td>-->
				<td nowrap="nowrap" width=110><a id="EscalationMenu" class="menuicon"> <img align="top" src="<%=request.getContextPath()%>/images/gtrm_menu.gif"></img> <br />
				Escalation Admin </a>				
				<ul style="list-style:none!important;">
					<li><a href="#" command="ESCALATION_CENTER"> Escalation Center  </a></li>
					<li><a href="#" command="ESCALATION_CENTERROUTING"> Escalation Center Routing  </a></li>
					<li><a href="#" command="ESCALATION_OWNER"> Escalation Owner  </a></li>
					<li><a href="#" command="ESCALATION_ADMIN"> Escalation Admin  </a></li>
				</ul>
				</td>
				
				<td width=40><a id="InvToolsMenu" class="menuicon"> <img align="top" src="<%=request.getContextPath()%>/images/inv_menu.gif"></img> <br />
				Tools </a>
				<ul style="list-style:none!important;">
					<li><a href="#" align="left" id="copyID"> Copy </a></li>
				</ul>
				</td>
				
				<td nowrap="nowrap" width=75><a id="ToolsMenu" class="menuicon"> <img align="top" src="<%=request.getContextPath()%>/images/tools_menu.gif"></img> <br />
				Tools &amp; Links </a>
				<ul style="list-style:none!important;">
					<li><a href="#">Application Links </a>
					<ul style="list-style:none!important;">
						<%
						Iterable<VRNameValuePair> links = ApplicationCacheData.getApplicationCacheForSelectOptions(ApplicationConstants.WEBLINKS, null, null,"URLVALUE", "URLDESC" );
						if(links != null)
						{
							for(VRNameValuePair nv : links)
							{
							%>
								<li><a class='vr_links' href="<%=nv.getName() %>"> <%=nv.getValue() %> </a></li>
							
							<%
							}
						}
						%>
					</ul>
					</li>
					<li><a href="#" align="left" id="printThis"> Print... </a></li>
					<li><a href="#" align="left"> Help... </a></li>
				</ul>
				</td>

			</tr>
		</table>
		</td>
		<td style="position:absolute; right:5px; width:200px;" >
		<table class="userinfo" style="overflow:hidden; position:relative; left:5px; align: left;  height:50px" cellspacing=0 cellpadding=0>
			<tr>
				<td colspan=2><a id="logout" style="color: red;" href=#>logout</a></td>
			</tr>
			<tr>
				<td>USER ID :&nbsp;</td>
				<td ><span style="overflow: hidden;"><i><%=userInfo.getUserID() %></i> </span></td>
			</tr>
			<tr>
				<td>USER NAME :&nbsp;</td>
				<td><span style="overflow: hidden;"><i><%=userInfo.getUserName() %> </i> </span></td>
			</tr>
			<tr>
				<td>CENTER:&nbsp;</td>
				<td ><span style="overflow: hidden;"><i><%=userInfo.getUserCenterType()+"/"+userInfo.getUserCenterName() %></i></span></td>
			</tr>
			<tr>
				<td>PERM:&nbsp;</td>
				<td ><span style="overflow: hidden;"><i><%=userInfo.getUserGroup() %></i></span></td>
			</tr>
			
		</table>
		</td>
	</tr>

</table>
</div>
</div>

<!-- Main tabs div -->
<div class="ui-layout-center ui-widget ui-widget-content">
<div id="top_level_tab_container" >
<ul>
	<!-- Here's where the tabs will be automatically added and removed -->
</ul>
</div>
</div>

<!-- Status Message div -->
<div class="ui-layout-south  vr-status-bar" id="vr_status_bar" style="font-weight: bold;">
<table width=1000 class="vr-status-bar" cellspacing=1 cellpadding=0>
	<tr>
		<td style="border-right: 2px solid #e3e3e3;" id="vr_status_message" width="55%"><span id="vr_status_mesg_val"
			class="vr-status-mesg"></span></td>
		<td style="border-right: 2px solid #e3e3e3;" id="vr_idle_time" width="11%"><b>&nbsp;Idle:&nbsp;</b><span
			id='vr_curr_idle_time'>32</span>&nbsp; mins<span style="display: block;" id='vr_session_timeout_tracker'></span></td>
		<td style="border-right: 2px solid #e3e3e3; align: center;" id="vr_curr_date_time" width="16%">&nbsp;&nbsp;<i
			id="vr_curr_date_time_val"></i></td>
		<td  width="4%">&nbsp;&nbsp;
			<img id="vr_mailbox" src="<%=request.getContextPath()%>/images/mailbox.gif">&nbsp;</img>
		</td>
		<td style="border-right: 2px solid #e3e3e3;" width="14%" >
			<span id="vr_mailbox_msg_count" style="float:left;">No new messages</span>
		</td>

	</tr>
</table>
</div>
<!-- END OF LAYOUTS THE CODE BELOW ARE ALL HIDDER -->

<!--  BEGIN code for drop dialog during login -->

<div id='logout_drop_dialog' style="display:none">
<p>You have trouble tickets assigned to you. Before logout what action would you like to take?</p>
</div>
<!--  END code for drop dialog during login -->

<div id="commandWrapperDiv" style="display:none">
<!-- Commands wrapper div -->
</div>
<div id="hiddendivGridValue"  name="hiddendivGridValue" style="display:none;"></div>
</body>
</html>