Imports Persona.Utils
Public Class FormPersona
    Inherits System.Web.UI.Page
    Public persona As New Persona()
    Protected dbHelper As New DataBaseHelper()

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

    End Sub

    Protected Sub btn_guardar(sender As Object, e As EventArgs)

        If txtNombre.Text = "" Or txtApellido.Text = "" Or txtEdad.Text = "" Then
            ShowSwalError(Me, "Debe completar todos los campos")
            Return
        End If

        persona.Nombre = txtNombre.Text
        persona.Apellido = txtApellido.Text
        persona.Edad = txtEdad.Text

        If persona.Edad < 0 Then
            lblMensaje.Text = "Edad no puede ser negativo"
            lblMensaje.CssClass = "alert alert-danger"
            Return
        End If

        If dbHelper.create(persona) Then
            ShowSwal(Me, "Persona creada")
            lblMensaje.Text = "Persona creada"
            txtNombre.Text = ""
            txtApellido.Text = ""
            txtEdad.Text = ""
        Else
            lblMensaje.Text = "Ocurrio un error"
        End If

        gvPersonas.DataBind()

    End Sub

    Protected Sub gvPersonas_RowDeleting(sender As Object, e As GridViewDeleteEventArgs)

        Try
            Dim id As Integer = Convert.ToInt32(gvPersonas.DataKeys(e.RowIndex).Value)
            dbHelper.delete(id)
            e.Cancel = True
            gvPersonas.DataBind()
        Catch ex As Exception
            ShowSwalError(Me, "Error al eliminar la persona: " & ex.Message)
        End Try

    End Sub

    Protected Sub gvPersonas_RowEditing(sender As Object, e As GridViewEditEventArgs)



    End Sub

    Protected Sub gvPersonas_RowCancelingEdit(sender As Object, e As GridViewCancelEditEventArgs)

        gvPersonas.EditIndex = -1
        gvPersonas.DataBind()


    End Sub

    Protected Sub gvPersonas_RowUpdating(sender As Object, e As GridViewUpdateEventArgs)
        e.Cancel = True
        Dim id As Integer = Convert.ToInt32(gvPersonas.DataKeys(e.RowIndex).Value)
        Dim persona As Persona = New Persona With {
            .Nombre = e.NewValues("Nombre"),
            .Apellido = e.NewValues("Apellido"),
            .Edad = e.NewValues("Edad"),
            .Id = id
        }
        Dim mensaje = dbHelper.update(persona)
        If mensaje.Contains("Error") Then
            ShowSwalError(Me, mensaje)
            Return
        Else
            ShowSwal(Me, mensaje)
        End If
        gvPersonas.DataBind()
        gvPersonas.EditIndex = -1
        btnGuardar.Visible = True
    End Sub

    Protected Sub gvPersonas_SelectedIndexChanged(sender As Object, e As EventArgs)

        Dim row As GridViewRow = gvPersonas.SelectedRow()
        Dim idPersona As Integer
        Integer.TryParse(gvPersonas.SelectedDataKey.Value?.ToString(), idPersona)
        Dim persona As Persona = New Persona()

        txtNombre.Text = row.Cells(3).Text
        txtApellido.Text = row.Cells(4).Text
        txtEdad.Text = row.Cells(5).Text

        editando.Value = idPersona

        btnActualizar.Visible = True
        btnGuardar.Visible = False
        btnCancelar.Visible = True
    End Sub

    Protected Sub btnActualizar_Click(sender As Object, e As EventArgs)


        Dim persona As Persona = New Persona With {
            .Nombre = txtNombre.Text(),
            .Apellido = txtApellido.Text(),
            .Edad = txtEdad.Text(),
            .Id = editando.Value()
        }

        Dim mensaje = dbHelper.update(persona)

        If mensaje.Contains("Error") Then
            ShowSwalError(Me, mensaje)
            lblMensaje.Text = mensaje
            Return
        Else
            ShowSwal(Me, mensaje)
        End If

        gvPersonas.DataBind()
        gvPersonas.EditIndex = -1

        LimpiarCampos()
    End Sub

    Protected Sub LimpiarCampos()
        'limpiar campos
        btnActualizar.Visible = False
        btnGuardar.Visible = True
        btnCancelar.Visible = False
        txtNombre.Text = ""
        txtApellido.Text = ""
        txtEdad.Text = ""
    End Sub

    Protected Sub btnCancelar_Click(sender As Object, e As EventArgs)
        LimpiarCampos()
    End Sub
End Class