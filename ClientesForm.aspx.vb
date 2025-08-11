Imports System.Data.SqlClient
Imports System.Data


Partial Public Class ClientesForm
        Inherits System.Web.UI.Page


    Private ReadOnly repo As New ClienteRepository()

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        If Not IsPostBack Then CargarClientes()
    End Sub

    Private Sub CargarClientes(Optional filtro As String = "")
        Dim dt As DataTable = repo.GetAll()
        gvClientes.DataSource = dt
        gvClientes.DataBind()
        If gvClientes.HeaderRow IsNot Nothing Then
            gvClientes.HeaderRow.TableSection = TableRowSection.TableHeader
        End If
    End Sub


    Protected Sub gvClientes_RowCommand(sender As Object, e As GridViewCommandEventArgs)
            Try
                Dim id As Integer = Convert.ToInt32(e.CommandArgument)

                If e.CommandName = "Editar" Then
                    Dim dt = repo.GetById(id)
                    If dt.Rows.Count > 0 Then
                        Dim r = dt.Rows(0)
                        hfId.Value = r("ClienteId").ToString()
                        txtNombre.Text = r("Nombre").ToString()
                        txtApellidos.Text = r("Apellidos").ToString()
                        txtTelefono.Text = r("Telefono").ToString()
                        txtEmail.Text = r("Email").ToString()
                        pnlForm.Visible = True
                        btnCancelar.Visible = True
                    End If

                ElseIf e.CommandName = "Eliminar" Then
                    repo.Delete(id)
                CargarClientes()
            End If
            Catch ex As Exception
            phAlert.Visible = True
            lblAlert.Text = “No se encontró el cliente solicitado.”
        End Try
        End Sub

        Protected Sub gvClientes_PageIndexChanging(sender As Object, e As GridViewPageEventArgs)
            gvClientes.PageIndex = e.NewPageIndex
        CargarClientes(txtBuscar.Text.Trim())
    End Sub

    Protected Sub btnNuevo_Click(sender As Object, e As EventArgs)
        hfId.Value = ""
        txtNombre.Text = ""
        txtApellidos.Text = ""
        txtTelefono.Text = ""
        txtEmail.Text = ""
        pnlForm.Visible = True
        btnCancelar.Visible = True
    End Sub

    Protected Sub btnCancelar_Click(sender As Object, e As EventArgs)
            pnlForm.Visible = False
        End Sub

    Protected Sub btnGuardar_Click(sender As Object, e As EventArgs)
        Page.Validate("vgCliente")
        If Not Page.IsValid Then Return

        Dim c As New Cliente With {
            .Nombre = txtNombre.Text.Trim(),
            .Apellidos = txtApellidos.Text.Trim(),
            .Telefono = txtTelefono.Text.Trim(),
            .Email = txtEmail.Text.Trim()
        }

        If String.IsNullOrEmpty(hfId.Value) Then
            repo.Insert(c)
        Else
            c.ClienteId = Convert.ToInt32(hfId.Value)
            repo.Update(c)
        End If

        pnlForm.Visible = False
        CargarClientes()
    End Sub


    ' Evento para buscar
    Protected Sub btnBuscar_Click(sender As Object, e As EventArgs)
        Dim filtro As String = txtBuscar.Text.Trim()
        CargarClientes(filtro)
    End Sub

    ' Evento para refrescar la lista
    Protected Sub btnRefrescar_Click(sender As Object, e As EventArgs)
        txtBuscar.Text = "" ' Limpia el filtro
        CargarClientes()
    End Sub

    Protected Sub btnLimpiar_Click(sender As Object, e As EventArgs)
        LimpiarFormulario()
    End Sub

    Private Sub LimpiarFormulario()
        ' Ajusta los IDs a los que tengas en tu formulario
        If Not IsNothing(hfId) Then hfId.Value = ""
        If Not IsNothing(txtNombre) Then txtNombre.Text = ""
        If Not IsNothing(txtApellidos) Then txtApellidos.Text = ""
        If Not IsNothing(txtTelefono) Then txtTelefono.Text = ""
        If Not IsNothing(txtEmail) Then txtEmail.Text = ""
        If Not IsNothing(txtBuscar) Then txtBuscar.Text = ""

        If Not IsNothing(gvClientes) Then gvClientes.SelectedIndex = -1

        ' Reset de validaciones del grupo (si usas ValidationGroup="vgCliente")
        Page.Validate("vgCliente")
        For Each v As BaseValidator In Page.Validators
            v.IsValid = True
        Next
    End Sub















End Class

