<%@ Page Title="Clientes" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ClientesForm.aspx.vb" Inherits="ClientesCrudWebFormsExam.ClientesForm"%>

<asp:Content ID="c1" ContentPlaceHolderID="MainContent" runat="server">
    <main class="py-4">

        <!-- Encabezado -->
        <section class="text-center mb-4">
            <h1 class="display-6 fw-bold">Módulo de Clientes</h1>
            <p class="text-muted mb-0">Administra la información básica de tus clientes.</p>
        </section>

        <!-- Alertas -->
        <asp:PlaceHolder ID="phAlert" runat="server" Visible="false">
            <div class="alert alert-info shadow-sm border-0" role="alert">
                <asp:Label ID="lblAlert" runat="server" Text="Mensaje del sistema"></asp:Label>
            </div>
        </asp:PlaceHolder>

        <!-- Acciones rápidas -->
        <div class="d-flex flex-wrap justify-content-between align-items-center mb-3">
            <div class="d-flex gap-2">
                <asp:Button ID="btnNuevo" runat="server" Text="Nuevo cliente" CssClass="btn btn-primary" OnClick="btnNuevo_Click" />
                <asp:Button ID="btnCancelar" runat="server" Text="Cancelar" CssClass="btn btn-outline-secondary" Visible="false" OnClick="btnCancelar_Click"/>
            </div>
            <div class="d-flex gap-2">
                <div class="input-group">
                    <span class="input-group-text">Buscar</span>
                    <asp:TextBox ID="txtBuscar" runat="server" CssClass="form-control" placeholder="Nombre o Email"></asp:TextBox>
                </div>
                <asp:Button ID="btnBuscar" runat="server" Text="Buscar" CssClass="btn btn-secondary" OnClick="btnBuscar_Click" />
                <asp:Button ID="btnRefrescar" runat="server" Text="Refrescar" CssClass="btn btn-outline-secondary" OnClick="btnRefrescar_Click" />
            </div>
        </div>

        <!-- Formulario (Alta/Edición) -->
        <asp:Panel ID="pnlForm" runat="server" Visible="false" CssClass="card shadow-sm border-0 mb-4">
            <div class="card-body">
                <h2 class="h5 fw-semibold mb-3">Detalle del cliente</h2>

                <asp:HiddenField ID="hfId" runat="server" />

                <div class="row g-3">
                    <div class="col-12 col-md-6">
                        <label class="form-label">Nombre</label>
                        <asp:TextBox ID="txtNombre" runat="server" CssClass="form-control" MaxLength="100"></asp:TextBox>
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtNombre" Display="Dynamic"
                            CssClass="text-danger small" ErrorMessage="El nombre es requerido." ValidationGroup="vgCliente" />
                    </div>
                    <div class="col-12 col-md-6">
                        <label class="form-label">Apellidos</label>
                        <asp:TextBox ID="txtApellidos" runat="server" CssClass="form-control" MaxLength="100"></asp:TextBox>
                    </div>
                    <div class="col-12 col-md-6">
                        <label class="form-label">Teléfono</label>
                        <asp:TextBox ID="txtTelefono" runat="server" CssClass="form-control" MaxLength="30" placeholder="Opcional"></asp:TextBox>
                    </div>
                    <div class="col-12 col-md-6">
                        <label class="form-label">Email</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" MaxLength="150"></asp:TextBox>
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEmail" Display="Dynamic"
                            CssClass="text-danger small" ErrorMessage="El email es requerido." ValidationGroup="vgCliente" />
                        <asp:RegularExpressionValidator runat="server" ControlToValidate="txtEmail" Display="Dynamic"
                            CssClass="text-danger small" ErrorMessage="Formato de email no válido."
                            ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$" ValidationGroup="vgCliente" />
                    </div>
                </div>

                <div class="mt-3 d-flex gap-2">
                    <asp:Button ID="btnGuardar" runat="server" Text="Guardar" CssClass="btn btn-success" ValidationGroup="vgCliente" OnClick="btnGuardar_Click"  />
                    <asp:Button ID="btnLimpiar" runat="server" Text="Limpiar" CssClass="btn btn-outline-secondary" OnClick="btnLimpiar_Click" />
                </div>
            </div>
            <div class="card-footer bg-transparent small text-muted">
                Los campos marcados con validación son obligatorios.
            </div>
        </asp:Panel>

        <!-- Listado -->
        <div class="card shadow-sm border-0">
            <div class="card-body">
                <div class="d-flex justify-content-between align-items-center mb-2">
                    <h2 class="h6 text-uppercase text-muted mb-0">Listado de clientes</h2>
                    <small class="text-muted">Ordenado por registro más reciente</small>
                </div>

                <asp:GridView ID="gvClientes" runat="server" AutoGenerateColumns="False"
                    CssClass="table table-hover align-middle mb-0" GridLines="None"
                    DataKeyNames="ClienteId" AllowPaging="True" PageSize="10"
                    OnRowCommand="gvClientes_RowCommand" OnPageIndexChanging="gvClientes_PageIndexChanging">

                    <Columns>
                        <asp:BoundField DataField="ClienteId" HeaderText="ID" />
                        <asp:BoundField DataField="Nombre" HeaderText="Nombre" />
                        <asp:BoundField DataField="Apellidos" HeaderText="Apellidos" />
                        <asp:BoundField DataField="Telefono" HeaderText="Teléfono" />
                        <asp:BoundField DataField="Email" HeaderText="Email" />
                        <asp:BoundField DataField="FechaRegistro" HeaderText="Registrado"
                                        DataFormatString="{0:yyyy-MM-dd HH:mm}" HtmlEncode="False" />

                        <asp:TemplateField HeaderText="Acciones">
                            <ItemTemplate>
                                <asp:LinkButton ID="lnkEditar" runat="server" CommandName="Editar"
                                    CommandArgument='<%# Eval("ClienteId") %>'
                                    CssClass="btn btn-sm btn-outline-primary me-1">Editar</asp:LinkButton>

                                <asp:LinkButton ID="lnkEliminar" runat="server" CommandName="Eliminar"
                                    CommandArgument='<%# Eval("ClienteId") %>'
                                    OnClientClick="return confirm('¿Eliminar este cliente?');"
                                    CssClass="btn btn-sm btn-outline-danger">Eliminar</asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>

                    <PagerStyle CssClass="pagination-outer" />
                </asp:GridView>
            </div>
            <div class="card-footer bg-transparent small text-end text-muted">
                Total: <asp:Label ID="lblTotal" runat="server" Text="0"></asp:Label>
            </div>
        </div>
    </main>
</asp:Content>
