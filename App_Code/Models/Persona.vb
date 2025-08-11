Public Class Persona

    Public Property Id As Integer
    Public Property Nombre As String
    Public Property Apellido As String
    Public Property Email As String
    Public Property Password As String

    Public Sub New()
    End Sub

    Public Overrides Function Equals(obj As Object) As Boolean
        Dim persona = TryCast(obj, Persona)
        Return persona IsNot Nothing AndAlso
               Id = persona.Id AndAlso
               Nombre = persona.Nombre AndAlso
               Apellido = persona.Apellido AndAlso
               Email = persona.Email AndAlso
               Password = persona.Password
    End Function

    Public Overrides Function GetHashCode() As Integer
        Return (Id, Nombre, Apellido, Email, Password).GetHashCode()
    End Function
End Class
