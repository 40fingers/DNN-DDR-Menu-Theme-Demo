<%@ Control Language="vb" CodeBehind="~/admin/Skins/skin.vb" AutoEventWireup="false"
    Explicit="True" Inherits="DotNetNuke.UI.Skins.Skin" %>


<!-- #include file="Base/Header.ascx" -->

	<!-- 40FINGERS DNN Demo Skin 
		Created by Timo Breumelhof, www.40fingers.net
		Everything that's used for this Demo is below this line.-->
		
	<!-- START -->
		<div class="clear-after">
			<div class="c24-12 c-pad-h-20">
				<h2>Direct Children of current Page<br>only 04 & 05</h2>
				<dnn:MENU MenuStyle="Menus/01.00-DDR-Token-UL" runat="server" NodeSelector="0,0,0" IncludeNodes="03,04,05"></dnn:MENU>
			</div>
			<div class="c24-12 c-pad-h-20">
				<h2>Full Menu</h2>
				<dnn:MENU MenuStyle="Menus/01.00-DDR-Token-UL" runat="server"></dnn:MENU>
			</div>
		</div>
		
<!-- END -->
		
<!-- #include file="Base/Footer.ascx" -->
