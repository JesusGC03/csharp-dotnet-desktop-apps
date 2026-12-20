<%@ Page Title="Borrar foto" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="borrar.aspx.cs" Inherits="Sitio_Web.borrar" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="jumbotron">
        <h2><%: Title %> - Álbum de fotos.</h2>
        <p>Haga click en el elemento de la lista que desee borrar. Después haga click en "Borrar".</p>
    </div>

    <p>Seleccione la imagen a borrar:</p>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
        ConnectionString="<%$ ConnectionStrings:fotosConnectionString %>"
        SelectCommand="SELECT [nombre], [foto] FROM [album]">
    </asp:SqlDataSource>

    <table>
        <tr>
            <td>
                <asp:ListBox ID="ls_Nombres" runat="server" DataSourceID="SqlDataSource1"
                    DataTextField="nombre" DataValueField="foto" Rows="6" Width="220px"
                    AutoPostBack="True" OnSelectedIndexChanged="ls_Nombres_SelectedIndexChanged">
                </asp:ListBox>
            </td>
            <td style="padding-left: 20px; vertical-align: top;">
                <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate>
                        <asp:Image ID="img_Foto" runat="server" Width="200px" Visible="false" />
                    </ContentTemplate>
                    <Triggers>
                        <asp:AsyncPostBackTrigger ControlID="ls_Nombres" EventName="SelectedIndexChanged" />
                    </Triggers>
                </asp:UpdatePanel>
            </td>
        </tr>
    </table>
    <p>
        <asp:Button ID="bt_Borrar" runat="server" Text="Borrar" OnClick="bt_Borrar_Click" />
    </p>
</asp:Content>