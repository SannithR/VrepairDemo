<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
	<head>
	<meta http-equiv="X-UA-Compatible" content="IE=EDGE" >
	</head>
	<body style="margin: 0px;">
		<iframe id="wfaMainFrame" name="wfaMainFrame" scrolling="no" style="border: 0px solid #aaa; height: 900px; width: 100%" frameborder="0" ></iframe>
	</body>
</html>
<script>
var src1 = "<%=request.getContextPath()%>/jsp/common/VRMain.jsp";
document.getElementById("wfaMainFrame").src  =src1;
function closeWindow(){
	window.close();
}
</script>