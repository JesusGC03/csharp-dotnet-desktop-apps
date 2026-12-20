<%@ Page Title="Mostrar" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Sitio_Web._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="jumbotron">
        <h2><%: Title %> - Álbum de fotos.</h2>
        <p>
            
        </p>
    </div>
    <div class="row">
        <div class="col-md-4">
        </div>
    </div>
    <asp:SqlDataSource runat="server" ConnectionString="<%$ ConnectionStrings:fotosConnectionString %>" ProviderName="<%$ ConnectionStrings:fotosConnectionString.ProviderName %>" SelectCommand="SELECT * FROM album ORDER BY autor" ID="ctl00" OnSelecting="ctl00_Selecting"></asp:SqlDataSource>
    <asp:DataList ID="DataList1" runat="server" DataSourceID="ctl00">
        <ItemTemplate>
            <asp:Image ID="Image1" runat="server" ImageUrl='<%# Eval("foto") %>' Width="200px" />
            <br />
            Nombre: <asp:Label ID="nombreLabel" runat="server" Text='<%# Eval("nombre") %>' />
            <br />
            Autor: <asp:Label ID="autorLabel" runat="server" Text='<%# Eval("autor") %>' />
            <br />
            Descripción: <asp:Label ID="descripcionLabel" runat="server" Text='<%# Eval("descripcion") %>' />
            <br /><br />
        </ItemTemplate>
    </asp:DataList>
</asp:Content>
