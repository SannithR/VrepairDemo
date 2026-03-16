<script type="text/javascript" src="<%=request.getContextPath()%>/js/screens/centerRoutingAdmin.js"></script>


<script type="text/javascript">
	$(document).ready(function() {
	
		// Center Routing Admin COPY
		$('#copy_CenterRoutingAdmin #copyCCRA').button({
			icons: {primary: 'ui-icon-copy'},
			text: true
			}).click(function(){
			CenterRoutingAdmin.copyDialog.dialog("open");
		}).width("70px");
		
		$('#copy_CenterRoutingAdmin #cancelCCRA').button({
			icons: {primary: 'ui-icon-cancel'},
			text: true}).click(function(){
				copydlg.cancelCenterRoutingAdminCopydlg();
		}).width("70px");	
		
		$("#copy_CenterRoutingAdmin #instmaintCCRA").change(function() {
			if ($(this).val() != "") 
			{
				$("#copy_CenterRoutingAdmin #serviceClassCCRA").attr("disabled",false);
				getSelectDDMValuesFromURL("/spring/CenterRoutingAdminController", "GET_SERVICE_CLASSES", "", $(this).val(), "VALUE", "DESCRIPTION", $("#copy_CenterRoutingAdmin #serviceClassCCRA"), true, "", "", 0);
				if ($("#copy_CenterRoutingAdmin #serviceClassCCRA").val() != "" )
				{
					$("#copy_CenterRoutingAdmin #copyCCRA").attr("disabled",false);
				}
				else
				{
					$("#copy_CenterRoutingAdmin #copyCCRA").attr("disabled",true);
				}
			}
			else
			{
				$("#copy_CenterRoutingAdmin #serviceClassCCRA").empty();
				$("#copy_CenterRoutingAdmin #serviceClassCCRA").attr("disabled",true);
				$("#copy_CenterRoutingAdmin #copyCCRA").attr("disabled",true);
			}
        });
        
		$("#copy_CenterRoutingAdmin #serviceClassCCRA").change(function()
		{
			if (($("#copy_CenterRoutingAdmin #instmaintCCRA").val() != "" ) && ($(this).val() != "")) 
			{
				$("#copy_CenterRoutingAdmin #copyCCRA").attr("disabled",false);
			}
			else
			{
				$("#copy_CenterRoutingAdmin #copyCCRA").attr("disabled",true);
			}
		});
		
		$("#copy_CenterRoutingAdmin").hide();	
		CenterRoutingAdmin.init();
	});
</script>

<!-- center routing admin container COPY-->
<div id ="copy_CenterRoutingAdmin">
	<fieldset>
	
		<legend>
			<span style="font-weight:bold">Center Routing Admin</span>
		</legend>
		
		<center>
				<table>
					<tr>
					</tr>
					<tr>
						<td align="left">
							<label class="vrlabel vr_required">Inst / Maint:</label>
						</td>
						<td align="left">					
							<select name="instmaintCCRA" id="instmaintCCRA" class="required" style= "width:170px">
								<option value="" selected="selected"></option>
								<option value="I">INSTALLATION</option>
								<option value="M">MAINTENANCE</option>
							</select>
						</td>
					</tr>
					<tr>
						<td align="left">
							<label class="vrlabel vr_required">Service Class:</label>
						</td>
						<td align="left">					
							<select name="serviceClassCCRA" id="serviceClassCCRA" class="required" style= "width:170px">
								<option value =''></option>
							</select>
						</td>
					</tr>
					<tr>
						<td>
						</td>
						<td>
							<input type="radio" id="testSetCCRA" checked="checked" name="radioCopyCRA" value="N" />
							<label for="testSetCCRA" class="">Test Set</label>
							
							<input type="radio" id="systemSetCCRA" name="radioCopyCRA" value="Y" />
							<label for="systemSetCCRA" class="">System Set</label>
						</td>
					</tr>
					<tr>
						<td>
						</td>
						<td>
							<a id="copyCCRA">Copy</a>
							<a id="cancelCCRA">Cancel</a>
						</td>
					</tr>		
				</table>
			</center>
	
	</fieldset>
</div>

<!-- center routing admin container SCREEN-->
<div id="craContainer">
	<div id="errorDialog" title="Error" class="ui-state-error" style="display:none">
		<p><span class="ui-icon ui-icon-alert" style="float:left; margin:0 7px 20px 0;"></span>
			<span id="errorDialogText"></span>
		</p>
	</div>
	
	<div id="saveOkDialog" title="Save center assignment set" style="display:none">
		<p><span class="ui-icon ui-icon-circle-check" style="float:left; margin:0 7px 20px 0;"></span>
		Center associations successfully saved.</p>
	</div>
	
	<div id="saveForTestDialog" title="Save center assignment set" class="ui-state-highlight" style="display:none">
		<p><span class="ui-icon ui-icon-alert" style="float:left; margin:0 7px 20px 0;"></span>
		This operation will overwrite test values and center associations for this center.<br/>
		Are you sure you want to do this?</p>
	</div>
	
	<div id="systemSubmitDialog" title="Save center assignment set" class="ui-state-highlight" style="display:none">
		<p><span class="ui-icon ui-icon-alert" style="float:left; margin:0 7px 20px 0;"></span>
		This operation will overwrite values and center associations for this center and become active in the system immediately.<br/>
		Are you sure you want to do this?</p>
	</div>
	<div id="centerRoutingDialog" title="vRepair - Center Routing Admin" class="ui-state-highlight" style="display:none">
		<p><span class="ui-icon ui-icon-alert" style="float:left; margin:0 7px 20px 0;"></span>
		No center routing criteria's found for this combination of functionality type and Service class code. Please contact your system administrator.</p>
	</div>
	
	<div id="CopyDlg" title="vRepair - Center Routing Admin" class="ui-state-highlight" style="display:none">
		<p><span class="ui-icon ui-icon-alert" style="float:left; margin:0 7px 20px 0;"></span>
		This operation will completely replace the target set. Are you sure you want to do this?</p>
	</div>
	
	<jsp:include page="/jsp/CenterRoutingMainPanel.jsp" />
	
			<fieldset>
			<legend>
				<span style="font-weight:bold">Criteria Set</span>
			</legend>
			
		<div id="Criteria_Set_Grid" style="width:100%;height:500px;">     <!-- TreeGrid main div tag with id -->
           <!--  <script> TreeGrid('<treegrid Sync="1" Data_Url="<%=request.getContextPath()%>/js/Grid/basicEx.xml" > </treegrid>',"Main"); </script>-->
        </div>
		
		
			<div id="resultsCRAdmin">  
			
			 <table width="100%" cellspacing="0" cellpadding="0">
				<tr>
				   
					<td valign="bottom" width="65%">
						<fieldset  style="width:97%;height:32px;">
						   &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
						   <a id="reorderButtonCRAdmin">Reorder</a>
						   &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<a id="deleteButtonCRAdmin">Delete</a>
						</fieldset>		
					</td>
					<td align="center" width="35%">
					 <fieldset>
					   <legend>
					   	<span style="font-weight:bold">Commit Changes</span>
					   </legend>
					
					    <table width="100%" cellspacing="0" cellpadding="0">
						   <tr>
							<td align="center">
							  <a id="saveForTestButtonCRAdmin">Save for Test</a>
							</td>
							<td align="left">
							<a id="systemSubmitButtonCRAdmin">System Submit</a>
						    </td>
					       </tr>
				        </table>
					 </fieldset>	
					</td>
				</tr>
			
			</table>
			</div>
			 
			</fieldset>	
			
	
	</div>
		
