<%@page import="com.verizon.vrepairone.admin.global.AdminValidator"%>
<%@ page import="java.util.*"%>
<%@page import="com.verizon.vrepairone.admin.user.SessionCacheConstants"%>
<%
   response.setHeader("Cache-Control","no-cache");  //HTTP 1.1
   response.setHeader("Pragma","no-cache");  //HTTP 1.0
   response.setHeader("Expires","0");     //Prevents cache at proxy
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">

<html>
<head>
<meta charset="UTF-8" />

<title>.:: Welcome to vRepair ::.</title>

<script type="text/javascript" src="<%=request.getContextPath()%>/js/jquery/jquery-3.6.0.min.js"></script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/jquery/jquery-migrate-3.4.1.min.js"></script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/jquery/jquery-ui-1.13.2.min.js"></script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/jquery/plugins/formvalidation/jquery.validate.min.js"> </script>
<script type="text/javascript" src="<%=request.getContextPath()%>/js/jquery/plugins/blockUI/jquery.blockUI.js"> </script>
<%-- <script type="text/javascript" src="<%=request.getContextPath()%>/js/jquery/plugins/mask/ui.mask.js"> </script> --%>

<script type="text/javascript" src="<%=request.getContextPath()%>/js/vrepair/vr.global.js"> </script>

<link type="text/css" href="<%=request.getContextPath()%>/css/jquery/jquery-ui-1.13.2.min.css" rel="stylesheet" />
<link type="text/css" href="<%=request.getContextPath()%>/css/vrepair/vrepair.common.css" rel="stylesheet" />
<script type="text/javascript">
if (!jQuery.browser) {
    jQuery.browser = {};
    jQuery.browser.mozilla = /mozilla/.test(navigator.userAgent.toLowerCase()) && !/webkit/.test(navigator.userAgent.toLowerCase());
    jQuery.browser.webkit = /webkit/.test(navigator.userAgent.toLowerCase());
    jQuery.browser.opera = /opera/.test(navigator.userAgent.toLowerCase());
    jQuery.browser.msie = /msie/.test(navigator.userAgent.toLowerCase()) || /trident/.test(navigator.userAgent.toLowerCase());
    jQuery.browser.version = navigator.userAgent.match(/(?:rv|it|ra|ie)[\/: ]([\d.]+)/) ? RegExp.$1 : '0';
}
</script>
<script type="text/javascript">

$(function(){

	appContext = "<%=request.getContextPath()%>";
	
	/* Handle Login button */
	$('#loginButton').button({
		icons: {primary: 'ui-icon-check'},
		text:true
	}).click(function(){
		// Handle here the validation and once validated, post it
		jQuery.validator.messages.required = "";

		/*var errors = 0;
		var $validator = $('#Login').validate({
			invalidHandler: function (e, validator){
				errors = validator.numberOfInvalids();
				if(errors)
				{
					// Show error message
					var message = 'Please enter all the mandatory fields - Missing fields are highlighted!';
					$("div.error span.error").html(message);
					$("div.error").show();
					return false;
				}
				else {
					$("div.error").hide();
				}
					
			},
			onkeyup: false
		});*/

		//if($("#Login").valid())
		//{
			//manually doing validation
			if($('#UserId').val()==""){
				new VRModalAlert("Please enter user.", {title:'Alert Message', okAndCancel:true, messageType:'error'});
				return false;
			}
			if($('#Password').val()==""){
				new VRModalAlert("Please enter password.", {title:'Alert Message', okAndCancel:true, messageType:'error'});
				return false;
			}
			// Submit the page
			$("div.error").hide();
			performLogin();
			return true;
		//}
	});

	/* Handle Clear button */
	
	$('#clearButton').button(
	{
		icons: {primary: 'ui-icon-close'},
		text: true
	}).click(function(){
		// Clear the form
		$('#UserId').removeClass("error").val("");
		$('#Password').removeClass("error").val("");
		$("div.error").hide();
		return true;
	});
	
	/* Forgot my password */
	$('#forgotPassword').click(function(){
		// Do something here
		//new VRModalAlert("Not Implemented");
	});

	/* Change my password */
	$('#changePassword').click(function(){
		// Do something here
		//new VRModalAlert("Not Implemented", {title:'Alert Message', okAndCancel:true, messageType:'error'});
	});	

	/* What is my password */
	$('#whatIsMyVZID').click(function(){
		// Do something here
	});	

	// Now check whether there is an loginFailure forward
	<%
		if(request.getParameter("errorString") != null)
		{
	%>
			var loginFailureMsg = "<%=AdminValidator.getValidData("ErrorString",  request.getParameter("errorString"), "ErrorString", 5000, false) %>";
			$("div.error span.error").html(loginFailureMsg);
			$("div.error").show();
	<%
			request.getSession(false).removeAttribute(SessionCacheConstants.LOGIN_ERROR);
		}
		else if(request.getSession(false).getAttribute(SessionCacheConstants.LOGIN_ERROR)!= null)
		{
	%>
			var loginFailureMsg = "<%=request.getSession(false).getAttribute(SessionCacheConstants.LOGIN_ERROR) %>";
			$("div.error span.error").html(loginFailureMsg);
			$("div.error").show();			
	<%
		}
	%>
});

var serverRequestTimeout = 180;
function makeServerRequest(asyncFlag, postURL, postParams, i_options)
{

	var options = {
		context: document.body,
		callback:null,
		callbackparams: null,
		expectedDataType: null
	};
	options = $.extend(options, i_options);
	var ajaxOptionParams = postParams;
	if(options.expectedDataType != null)
	{
		if(postParams != null && postParams != 'undefined')
		{
			if(typeof postParams === 'string')
			{
				ajaxOptionParams = ajaxOptionParams + '&' + '__expectedDataType__='+options.expectedDataType;
			}
			else
			{
				ajaxOptionParams = $.extend(ajaxOptionParams, {"__expectedDataType__":options.expectedDataType});
			}
		}
	}
	var ajaxOptions = 
	{
		async: asyncFlag,
		cache: false,
		data: ajaxOptionParams,
		global:false,
		success: function (data, textStatus, XMLHttpRequest) {
			if(options.callback != null)
			{
				options.callback.call(this, false, options.context, data, options.callbackparams)
			}	
		},
		error: function(XMLHttpRequest, textStatus, errorThrown){
			if(options.callback != null)
			{
				var statusMsg = 'Unexpected error occurred!';
				if(textStatus != null && textStatus !='undefined')
					statusMsg = textStatus;
				
				options.callback.call(this, true, options.context, statusMsg, options.callbackparams)
			}
			
		},
		timeout:(serverRequestTimeout*1000),
		context:options.context,
		type:"POST",
		url:postURL
	};
	jQuery.ajax(ajaxOptions);
}

function performLogin()
{
	startSpinner('Please wait......');
	//document.Login.action="<%=request.getContextPath()%>/spring/LoginController";
	//document.Login.submit();
	
	var postParams = { "UserId":document.getElementById("UserId").value,"Password":document.getElementById("Password").value};
	var url = "<%=request.getContextPath()%>" + "/spring/LoginController";
	makeServerRequest(false, url, postParams, {callback: function(isError, context, servResponse)
			 {
				if(servResponse!=undefined && servResponse!=null ){
					stopSpinner();
					if(servResponse=="SUCCESS"){
						window.location.replace("<%=request.getContextPath()%>/jsp/common/launchVRMain.jsp");
		       	    	return false;
					}else{
					  //alert(servResponse);
						$("div.error span.error").html(servResponse);
						$("div.error").show();
					}
				}
			 }
		});	
}

</script>

</head>

<body class="vrloginbody ui-widget ui-widget-content">

<div class="demo">
<div id="Login">
<table width="1002" border="0" align="left" cellpadding="0" cellspacing="0">
	<tr>
		<td width="1000" valign="top">
		<table width="1000" border="0" cellspacing="0" cellpadding="0">
			<tr>
				<td width="1000" height="334"><img src="<%=request.getContextPath()%>/images/login_stock.jpg" width="1000" height="334" border="0" /></td>
			</tr>
		</table>
		</td>
	</tr>
	<tr>
		<td>
		<div align="center">
		<table align="center" border="0" cellpadding="1" cellspacing="0">
			<tr>
				<td height="25" align="right" valign="center"><img src="<%=request.getContextPath()%>/images/sso.jpg" width="39" height="40" /></td>
				<td height="25" align="left" valign="center">&nbsp; Please enter your VZID to login.</td>
			</tr>
			<tr>
				<td width="75" height="25" align="right" valign="top">user:</td>
				<td class="field" width="175" height="25" align="left" valign="top" class="login_fields_indent "><label> <input name="UserId"
					id="UserId" type="text" class="login_fields required" maxLength="8" size="10" /> </label></td>
			</tr>
			<tr>
				<td width="75" height="25" align="right" valign="top">password:</td>
				<td width="175" height="25" align="left" valign="top" class="login_fields_indent field"><input name="Password" id="Password" type="password"
					class="login_fields required" size="25" maxlength="15" /></td>
			</tr>
		</table>
		<button id="loginButton">Login</button>
		<button id="clearButton" type="button">Clear</button>
		<br />

		<div align="center" class="error" style="display: none; float: center; margin:4px 2px 2px 2px">
		<span class="errorblock" valign="center" style="padding:5px 2px 2px 0px">
			<img src="<%=request.getContextPath()%>/images/warning.gif" alt="Warning!" top="10px" style="align: " /> 
			<span class="error errormessage" style="float: center;"></span>
		</span>
		</div>

		<br />
		<div align="center"><a id="forgotPassword" href="#">Forgot Password?</a> | <a id="changePassword" href="#"> Change password?</a> | <a
			id="whatIsMyVZID" href="#">What is My VZID?</a></div>
		<br />
		<div align="center">
		<table>

			<tr style="padding-left: 50px">
				<td colspan="3" class="login_fields_indent">&copy;Copyright 2010 Verizon. All rights reserved. <br />
				<br />
				NOTICE: PROPRIETARY SYSTEM<br />
				This system is intended to be used solely by authorized users in the course<br />
				of legitimate corporate business. Users are monitored to the extent necessary <br />
				to properly administer the system, to identify unauthorized users or users<br />
				operating beyond their proper authority and to investigate improper access<br />
				or use. By accessing this system,you are consenting to this monitoring.<br />
				<br />
				</td>
			</tr>
		</table>
		</div>
		</div>
		</td>
	</tr>
</table>
</div>
</div>

</body>
</html>
