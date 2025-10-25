<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="FormPersona.aspx.vb"
    Inherits="Persona.FormPersona" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <style>
        .btn-hover-move {
            transition: transform 0.5s ease, box-shadow 0.2s;
        }

            .btn-hover-move:hover {
                transform: translateY(-4px) scale(1.04);
                box-shadow: 0 6px 18px rgba(0,0,0,0.15);
            }
    </style>

    <asp:HiddenField ID="editando" runat="server"/> 

    <div class="container d-flex flex-column mb-3 gap-2">

        <%--Nombre--%>
        <asp:TextBox ID="txtNombre" CssClass="form-control" placeholder="Nombre" runat="server"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvNombre" runat="server" ValidationGroup="vgPersona"
            Display="Dynamic"
            CssClass="alert alert-warning"
            ErrorMessage="Se requiere el Nombre" ControlToValidate="txtNombre"></asp:RequiredFieldValidator>

        <%--Apellido--%>
        <asp:TextBox ID="txtApellido" CssClass="form-control" placeholder="Apellido" runat="server"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvApellido" runat="server" ValidationGroup="vgPersona"
            Display="Dynamic"
            CssClass="alert alert-warning"
            ErrorMessage="Se requiere el Apellido" ControlToValidate="txtApellido"></asp:RequiredFieldValidator>

        <%--Edad--%>
        <asp:TextBox ID="txtEdad" CssClass="form-control" placeholder="Edad" runat="server" TextMode="Number"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvEdad" runat="server" ValidationGroup="vgPersona"
            Display="Dynamic"   
            CssClass="alert alert-warning"
            ErrorMessage="Se requiere la edad" ControlToValidate="txtEdad"></asp:RequiredFieldValidator>        

        <asp:Button ID="btnGuardar" runat="server" CssClass="btn btn-primary btn-hover-move" Text="Guardar" OnClick="btn_guardar"/>

        <asp:Button ID="btnActualizar" runat="server" Visible="false" CssClass="btn btn-success btn-hover-move" Text="Actualizar" OnClick="btnActualizar_Click" />
        <asp:Button ID="btnCancelar" runat="server" Visible="false" CssClass="btn btn-danger btn-hover-move" Text="Cancelar" OnClick="btnCancelar_Click"/>
        <asp:Label ID="lblMensaje" runat="server" Text=""></asp:Label>



        <asp:ValidationSummary ID="vsPersona" ValidationGroup="vgPersona" runat="server" ShowSummary="true" 
            CssClass="alert alert-warning"
            HeaderText="Corrige los siguiente Errores:" DisplayMode="BulletList"/>
    </div>
    <asp:GridView ID="gvPersonas" CssClass="table table-striped table-hover table-success" runat="server" AutoGenerateColumns="False"
        DataSourceID="SqlDataSource1" DataKeyNames="ID" OnRowDeleting="gvPersonas_RowDeleting" 
        OnRowEditing="gvPersonas_RowEditing"
        OnRowCancelingEdit="gvPersonas_RowCancelingEdit"
        OnRowUpdating="gvPersonas_RowUpdating"
        OnSelectedIndexChanged="gvPersonas_SelectedIndexChanged">
        <Columns>
            <asp:CommandField ShowSelectButton="True" ControlStyle-CssClass="btn btn-success" />
            <asp:CommandField ShowEditButton="True" ControlStyle-CssClass="btn btn-primary"/>
            <asp:BoundField DataField="ID" HeaderText="ID" ReadOnly="True" SortExpression="ID" />
            <asp:BoundField DataField="Nombre" HeaderText="Nombre" SortExpression="Nombre" />
            <asp:BoundField DataField="Apellido" HeaderText="Apellido" SortExpression="Apellido" />
            <asp:BoundField DataField="Edad" HeaderText="Edad" SortExpression="Edad" />
            <asp:CommandField ShowDeleteButton="True" ControlStyle-CssClass="btn btn-danger" />
        </Columns>
    </asp:GridView>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
        ConnectionString="<%$ ConnectionStrings:II46ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:II46ConnectionString.ProviderName %>" 
        SelectCommand="SELECT * FROM [Persona]"></asp:SqlDataSource>

</asp:Content>
