<%@ Page Title="Añadir foto" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="añadir.aspx.cs" Inherits="Sitio_Web.añadir" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="jumbotron">
        <h2><%: Title %> - Álbum de fotos.</h2>
        <p>Haga click en "Examinar" para seleccionar una foto. Introduzca el nombre de la foto, el autor y la descripción de la misma. Finalmente haga click en "Añadir".</p>
    </div>

    <p>
        Seleccione una foto:<br />
        <asp:FileUpload ID="sa_SubirArchivo" runat="server" />
        <asp:Label ID="et_Archivo" runat="server" ForeColor="Red" Text=""></asp:Label>
    </p>
    <p>
        Nombre de la foto:<br />
        <asp:TextBox ID="ct_Nombre" runat="server" MaxLength="30"></asp:TextBox>
        <asp:Label ID="et_Nombre" runat="server" ForeColor="Red" Text=""></asp:Label>
    </p>
    <p>
        Autor:<br />
        <asp:TextBox ID="ct_Autor" runat="server" MaxLength="30"></asp:TextBox>
        <asp:Label ID="et_Autor" runat="server" ForeColor="Red" Text=""></asp:Label>
    </p>
    <p>
        Descripción:<br />
        <asp:TextBox ID="ct_Descripcion" runat="server" MaxLength="400" TextMode="MultiLine" Rows="4" Columns="40"></asp:TextBox>
    </p>
    <p>
        <asp:Button ID="bt_Añadir" runat="server" Text="Añadir" OnClick="bt_Añadir_Click" />
    </p>
</asp:Content>