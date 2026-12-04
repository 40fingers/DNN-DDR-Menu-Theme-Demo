<%@ Control Language="vb" CodeBehind="~/admin/Skins/skin.vb" AutoEventWireup="false"
    Explicit="True" Inherits="DotNetNuke.UI.Skins.Skin" %>
<%@ Register TagPrefix="ddr" Namespace="DotNetNuke.Web.DDRMenu.TemplateEngine" Assembly="DotNetNuke.Web.DDRMenu" %>


<!-- #include file="Base/Header.ascx" -->

	<!-- 40FINGERS DNN Demo Skin
		Created by Timo Breumelhof, www.40fingers.net
		Everything that's used for this Demo is below this line.-->

	<!-- START -->
		<div class="clear-after">
			<div class="c24-12 c-pad-h-20">
				<h2>Default from menudef.xml<br>RootClass = menu-default</h2>
				<dnn:MENU MenuStyle="[SKIN]Menus/06.00-DDR-RAZOR-TemplateArguments" NodeSelector="*,0,0" runat="server"></dnn:MENU>

				<h2>TemplateArgument<br>RootClass = light-bg</h2>
				<dnn:MENU MenuStyle="[SKIN]Menus/06.00-DDR-RAZOR-TemplateArguments" NodeSelector="*,0,0" runat="server">
					<TemplateArguments>
						<ddr:TemplateArgument Name="RootClass" Value="light-bg" />
					</TemplateArguments>
				</dnn:MENU>

				<h2>TemplateArgument<br>RootClass = dark-bg</h2>
				<dnn:MENU MenuStyle="[SKIN]Menus/06.00-DDR-RAZOR-TemplateArguments" NodeSelector="*,0,0" runat="server">
					<TemplateArguments>
						<ddr:TemplateArgument Name="RootClass" Value="dark-bg" />
					</TemplateArguments>
				</dnn:MENU>

			</div>
			<div class="c24-12 c-pad-h-20">
				<h2>Full Menu</h2>
				<dnn:MENU MenuStyle="Menus/01.00-DDR-Token-UL" runat="server"></dnn:MENU>
			</div>
		</div>

<!-- END -->

<!-- #include file="Base/Footer.ascx" -->
