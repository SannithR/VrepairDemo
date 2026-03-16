<!-- center routing admin container -->

	<div id="inputsCenterRoutingAdmin"> 
		<fieldset>
			<legend>
				<span style="font-weight:bold">Center Routing Search Criteria</span>
			</legend>
			<div style="padding-left:40px;padding-right:40px;">
				<table width="100%" cellspacing="0" cellpadding="0">
					<tr>
						<td width="45%" valign="middle">
							<table>
								<tr>
									<td><label class="vrlabel vr_required">Inst / Maint:</label></td>
									<td>
										<select id="crAdminworkType" name="crAdminworkType" class="required" style="width:250px;">
											<option value="" selected="selected"></option>
											<option value="I">INSTALLATION</option>
											<option value="M">MAINTENANCE</option>
										</select>
									</td>
								</tr>
								<tr>	
									<td><label class="vrlabel vr_required">Service Class:</label></td>
									<td>
										<select id="crAdminserviceClass" class="required" style="width:250px;">
										</select>
									</td>
								</tr>
							</table>
						</td>
						<td valign="middle" width="15%">
							<fieldset>
								<legend>
									<span style="font-weight:bold">Criteria Set Version</span>
								</legend>
								<input type="radio" id="testSetCra" checked="checked" name="crAdminCriteriaVersion" value="N" />
								<label for="testSetCra" class="vrlabel vr_required">Test Set</label>
								<br/>
								<input type="radio" id="systemSetCra" name="crAdminCriteriaVersion" value="Y" />
								<label for="systemSetCra" class="vrlabel vr_required">System Set</label>
							</fieldset>
						</td>
						<td align="center" valign="middle">

							<a id="searchButtonCRAdmin">Search</a>&nbsp;&nbsp;&nbsp;

							<a id="clearButtonCRAdmin">Cancel</a>

						</td>
					</tr>
				</table>
			</div>
		</fieldset>
	</div>
	
