<%@ Page Title="Inicio" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.vb" Inherits="ClientesCrudWebFormsExam._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <main class="py-4">

        <!-- Hero / Encabezado -->
        <section class="text-center mb-5">
            <h1 class="display-5 fw-bold">Sistema de Gestión</h1>
            <p class="lead text-muted mb-1">
                Examen2 Modulos para administrar <strong>Usuarios</strong>, <strong>Proveedores</strong> y <strong>Clientes</strong>.
            </p>
            <p class="text-secondary">
                Examen 2 desarrollado con <strong>ASP.NET Web Forms</strong> y <strong>Bootstrap</strong>.
            </p>
        </section>

        <!-- Tarjetas informativas -->
        <section class="row g-4">
            <div class="col-12 col-md-4">
                <div class="card h-100 shadow-sm border-0">
                    <div class="card-body">
                        <h2 class="h5 fw-semibold">Usuarios</h2>
                        <p class="mb-0 text-muted small">
                            Gestión de perfiles, credenciales y roles. Control básico de acceso para la aplicación.
                        </p>
                    </div>
                    <div class="card-footer bg-transparent small text-muted">
                        Módulo informativo — sin acciones habilitadas.
                    </div>
                </div>
            </div>

            <div class="col-12 col-md-4">
                <div class="card h-100 shadow-sm border-0">
                    <div class="card-body">
                        <h2 class="h5 fw-semibold">Proveedores</h2>
                        <p class="mb-0 text-muted small">
                            Registro de datos de contacto, servicios ofrecidos y seguimiento general de relación comercial.
                        </p>
                    </div>
                    <div class="card-footer bg-transparent small text-muted">
                        Módulo informativo — sin acciones habilitadas.
                    </div>
                </div>
            </div>

            <div class="col-12 col-md-4">
                <a href="ClientesForm.aspx" class="text-decoration-none text-dark">
                    <div class="card h-100 shadow-sm border-0">
                        <div class="card-body text-center">
                            <h2 class="h5 fw-bold">Clientes</h2>
                            <p class="text-muted small">
                                Información básica de clientes para fines de demostración: identificación, contacto y notas.
                            </p>
                        </div>
                        <div class="card-footer bg-transparent small text-muted">
                            Ir al módulo de clientes →
                        </div>
                        </div>
                </a>
            </div>
        </section>

        <!-- Sección extra informativa -->
        <section class="mt-5">
            <div class="card shadow-sm border-0">
                <div class="card-body">
                    <h3 class="h6 text-uppercase text-muted mb-3">Acerca de este proyecto</h3>
                    <p class="mb-2">
                        Página Principal resume los módulos incluidos.
                    </p>
                    <ul class="small text-muted mb-0">
                        <li>Estructura responsiva con <strong>Bootstrap</strong>.</li>
                        <li>Contenido meramente informativo (no hay enlaces ni formularios).</li>
                    </ul>
                </div>
                <div class="card-footer bg-transparent small text-end text-muted">
                    Última actualización: <%= DateTime.Now.ToString("dd/MM/yyyy") %>
                </div>
            </div>
        </section>

    </main>
</asp:Content>
