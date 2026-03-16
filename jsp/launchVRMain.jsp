<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<meta http-equiv="X-UA-Compatible" content="IE=EDGE" >
<%
   response.setHeader("Cache-Control","no-cache");  //HTTP 1.1
   response.setHeader("Pragma","no-cache");  //HTTP 1.0
   response.setHeader("Expires","0");     //Prevents cache at proxy
%>
<title>VRMain Launcher</title>

<script type="text/javascript">
var ieEdgeFlag="Y";
if(document.documentMode<=8)
	ieEdgeFlag = "N"
else
	ieEdgeFlag = "Y";
//CoA - vRepair Integration - Start

var isChrome = /chrome/i.test(navigator.userAgent); // returns true when it is Chrome else false
var widthpx = "";
var heightpx = "";
if(isChrome){
	widthpx = "1060";
	heightpx = "815";
}else{
	widthpx = "1034";
	heightpx = "750";
}

 var windowProp = "width=" + widthpx +  ",height=" + heightpx +  ",resizable=yes,scrollbars=yes,status=yes,toolbar=no,menubar=no,location=no";
	
   //newWindow = window.open("<%=request.getContextPath()%>/jsp/common/launchMainPage.jsp","_blank","resizable=yes,scrollbars=yes,status=yes,toolbar=no,menubar=no,location=no,width=1030,height=750");
   newWindow = window.open("<%=request.getContextPath()%>/jsp/common/launchMainPage.jsp","_blank",windowProp);
   newWindow.moveTo(0,0);
   window.opener = top;
   window.open('','_self');
   window.close(); 
</script>


</head>
<body>

</body>
</html>

