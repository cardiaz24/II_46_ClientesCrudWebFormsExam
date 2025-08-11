Imports System.Data
Imports System.Data.SqlClient

Public Class ClienteRepository
    Private ReadOnly db As New DatabaseHelper()

    Public Function GetAll() As DataTable
        Dim sql As String =
"SELECT ClienteID, Nombre, Apellidos, Telefono, Email, FechaRegistro
 FROM dbo.Clientes
 ORDER BY ClienteID DESC"
        Return db.ExecuteQuery(sql)
    End Function

    Public Function GetById(id As Integer) As DataTable
        Dim sql As String =
"SELECT TOP 1 ClienteID, Nombre, Apellidos, Telefono, Email, FechaRegistro
 FROM dbo.Clientes
 WHERE ClienteID = @Id"
        Return db.ExecuteQuery(sql, New List(Of SqlParameter) From {db.CreateParameter("@Id", id)})
    End Function

    Public Sub Insert(c As Cliente)
        Dim sql As String =
"INSERT INTO dbo.Clientes (Nombre, Apellidos, Telefono, Email)
 VALUES (@Nombre, @Apellidos, @Telefono, @Email)"
        Dim p = New List(Of SqlParameter) From {
            db.CreateParameter("@Nombre", c.Nombre),
            db.CreateParameter("@Apellidos", c.Apellidos),
            db.CreateParameter("@Telefono", c.Telefono),
            db.CreateParameter("@Email", c.Email)
        }
        db.ExecuteNonQuery(sql, p)
    End Sub

    Public Sub Update(c As Cliente)
        Dim sql As String =
"UPDATE dbo.Clientes
   SET Nombre=@Nombre, Apellidos=@Apellidos, Telefono=@Telefono, Email=@Email
 WHERE ClienteID=@Id"
        Dim p = New List(Of SqlParameter) From {
            db.CreateParameter("@Id", c.ClienteId),
            db.CreateParameter("@Nombre", c.Nombre),
            db.CreateParameter("@Apellidos", c.Apellidos),
            db.CreateParameter("@Telefono", c.Telefono),
            db.CreateParameter("@Email", c.Email)
        }
        db.ExecuteNonQuery(sql, p)
    End Sub

    Public Sub Delete(id As Integer)
        Dim sql As String = "DELETE FROM dbo.Clientes WHERE ClienteID=@Id"
        db.ExecuteNonQuery(sql, New List(Of SqlParameter) From {db.CreateParameter("@Id", id)})
    End Sub
End Class
