VERSION 5.00
Begin VB.Form Form1 
   BackColor       =   &H00C00000&
   Caption         =   "Come Sesos"
   ClientHeight    =   10800
   ClientLeft      =   60
   ClientTop       =   615
   ClientWidth     =   15180
   ForeColor       =   &H00C00000&
   Icon            =   "rompesesos01.frx":0000
   LinkTopic       =   "Form1"
   MousePointer    =   99  'Custom
   ScaleHeight     =   10800
   ScaleMode       =   0  'User
   ScaleWidth      =   26770.13
   WindowState     =   2  'Maximized
   Begin VB.ComboBox CBhoja 
      Height          =   315
      Left            =   6720
      Style           =   2  'Dropdown List
      TabIndex        =   20
      Top             =   10320
      Width           =   1455
   End
   Begin VB.Data Data1 
      Caption         =   "Data1"
      Connect         =   "Excel 8.0;"
      DatabaseName    =   ""
      DefaultCursorType=   0  'DefaultCursor
      DefaultType     =   2  'UseODBC
      Exclusive       =   0   'False
      Height          =   375
      Left            =   10920
      Options         =   0
      ReadOnly        =   0   'False
      RecordsetType   =   1  'Dynaset
      RecordSource    =   "GRUPO1$"
      Top             =   10320
      Visible         =   0   'False
      Width           =   4095
   End
   Begin VB.CommandButton boton 
      BackColor       =   &H00FFFF00&
      Caption         =   "Z4"
      DisabledPicture =   "rompesesos01.frx":0442
      BeginProperty Font 
         Name            =   "Arial Black"
         Size            =   24
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   -1  'True
         Strikethrough   =   0   'False
      EndProperty
      Height          =   1215
      Index           =   20
      Left            =   13320
      Style           =   1  'Graphical
      TabIndex        =   19
      Top             =   8760
      Width           =   1455
   End
   Begin VB.CommandButton boton 
      BackColor       =   &H00FFFF00&
      Caption         =   "Z3"
      DisabledPicture =   "rompesesos01.frx":07DA
      BeginProperty Font 
         Name            =   "Arial Black"
         Size            =   24
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   -1  'True
         Strikethrough   =   0   'False
      EndProperty
      Height          =   1215
      Index           =   15
      Left            =   13320
      Style           =   1  'Graphical
      TabIndex        =   18
      Top             =   6480
      Width           =   1455
   End
   Begin VB.CommandButton boton 
      BackColor       =   &H00FFFF00&
      Caption         =   "Z2"
      DisabledPicture =   "rompesesos01.frx":0B72
      BeginProperty Font 
         Name            =   "Arial Black"
         Size            =   24
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   -1  'True
         Strikethrough   =   0   'False
      EndProperty
      Height          =   1215
      Index           =   10
      Left            =   13320
      Style           =   1  'Graphical
      TabIndex        =   17
      Top             =   4320
      Width           =   1455
   End
   Begin VB.CommandButton boton 
      BackColor       =   &H00FFFF00&
      Caption         =   "Z1"
      DisabledPicture =   "rompesesos01.frx":0F0A
      BeginProperty Font 
         Name            =   "Arial Black"
         Size            =   24
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   -1  'True
         Strikethrough   =   0   'False
      EndProperty
      Height          =   1215
      Index           =   5
      Left            =   13320
      Style           =   1  'Graphical
      TabIndex        =   16
      Top             =   2040
      Width           =   1455
   End
   Begin VB.CommandButton boton 
      BackColor       =   &H00FFFF00&
      Caption         =   "A4"
      DisabledPicture =   "rompesesos01.frx":12A2
      BeginProperty Font 
         Name            =   "Arial Black"
         Size            =   24
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   -1  'True
         Strikethrough   =   0   'False
      EndProperty
      Height          =   1215
      Index           =   16
      Left            =   480
      Style           =   1  'Graphical
      TabIndex        =   15
      Top             =   8760
      Width           =   1418
   End
   Begin VB.CommandButton boton 
      BackColor       =   &H00FFFF00&
      Caption         =   "A3"
      DisabledPicture =   "rompesesos01.frx":163A
      BeginProperty Font 
         Name            =   "Arial Black"
         Size            =   24
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   -1  'True
         Strikethrough   =   0   'False
      EndProperty
      Height          =   1215
      Index           =   11
      Left            =   480
      Style           =   1  'Graphical
      TabIndex        =   14
      Top             =   6480
      Width           =   1418
   End
   Begin VB.CommandButton boton 
      BackColor       =   &H00FFFF00&
      Caption         =   "A2"
      DisabledPicture =   "rompesesos01.frx":19D2
      BeginProperty Font 
         Name            =   "Arial Black"
         Size            =   24
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   -1  'True
         Strikethrough   =   0   'False
      EndProperty
      Height          =   1215
      Index           =   6
      Left            =   480
      MaskColor       =   &H00E0E0E0&
      Style           =   1  'Graphical
      TabIndex        =   13
      Top             =   4320
      Width           =   1418
   End
   Begin VB.CommandButton boton 
      Appearance      =   0  'Flat
      BackColor       =   &H00FFFF00&
      Caption         =   "A1"
      DisabledPicture =   "rompesesos01.frx":1D6A
      BeginProperty Font 
         Name            =   "Arial Black"
         Size            =   24
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   -1  'True
         Strikethrough   =   0   'False
      EndProperty
      Height          =   1215
      Index           =   1
      Left            =   480
      Style           =   1  'Graphical
      TabIndex        =   12
      Top             =   2040
      UseMaskColor    =   -1  'True
      Width           =   1418
   End
   Begin VB.CommandButton boton 
      BackColor       =   &H00FFFF00&
      Caption         =   "C1"
      DisabledPicture =   "rompesesos01.frx":2102
      BeginProperty Font 
         Name            =   "Arial Black"
         Size            =   24
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   -1  'True
         Strikethrough   =   0   'False
      EndProperty
      Height          =   1215
      Index           =   2
      Left            =   3645
      Style           =   1  'Graphical
      TabIndex        =   11
      Top             =   2040
      Width           =   1418
   End
   Begin VB.CommandButton boton 
      BackColor       =   &H00FFFF00&
      Caption         =   "C2"
      DisabledPicture =   "rompesesos01.frx":249A
      BeginProperty Font 
         Name            =   "Arial Black"
         Size            =   24
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   -1  'True
         Strikethrough   =   0   'False
      EndProperty
      Height          =   1215
      Index           =   7
      Left            =   3645
      Style           =   1  'Graphical
      TabIndex        =   10
      Top             =   4320
      Width           =   1418
   End
   Begin VB.CommandButton boton 
      BackColor       =   &H00FFFF00&
      Caption         =   "C3"
      DisabledPicture =   "rompesesos01.frx":2832
      BeginProperty Font 
         Name            =   "Arial Black"
         Size            =   24
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   -1  'True
         Strikethrough   =   0   'False
      EndProperty
      Height          =   1215
      Index           =   12
      Left            =   3645
      Style           =   1  'Graphical
      TabIndex        =   9
      Top             =   6480
      Width           =   1418
   End
   Begin VB.CommandButton boton 
      BackColor       =   &H00FFFF00&
      Caption         =   "C4"
      DisabledPicture =   "rompesesos01.frx":2BCA
      BeginProperty Font 
         Name            =   "Arial Black"
         Size            =   24
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   -1  'True
         Strikethrough   =   0   'False
      EndProperty
      Height          =   1215
      Index           =   17
      Left            =   3645
      Style           =   1  'Graphical
      TabIndex        =   8
      Top             =   8760
      Width           =   1418
   End
   Begin VB.CommandButton boton 
      BackColor       =   &H00FFFF00&
      Caption         =   "Q4"
      DisabledPicture =   "rompesesos01.frx":2F62
      BeginProperty Font 
         Name            =   "Arial Black"
         Size            =   24
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   -1  'True
         Strikethrough   =   0   'False
      EndProperty
      Height          =   1215
      Index           =   19
      Left            =   10080
      Style           =   1  'Graphical
      TabIndex        =   7
      Top             =   8760
      Width           =   1418
   End
   Begin VB.CommandButton boton 
      BackColor       =   &H00FFFF00&
      Caption         =   "Q3"
      DisabledPicture =   "rompesesos01.frx":32FA
      BeginProperty Font 
         Name            =   "Arial Black"
         Size            =   24
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   -1  'True
         Strikethrough   =   0   'False
      EndProperty
      Height          =   1215
      Index           =   14
      Left            =   10080
      Style           =   1  'Graphical
      TabIndex        =   6
      Top             =   6480
      Width           =   1418
   End
   Begin VB.CommandButton boton 
      BackColor       =   &H00FFFF00&
      Caption         =   "Q2"
      DisabledPicture =   "rompesesos01.frx":3692
      BeginProperty Font 
         Name            =   "Arial Black"
         Size            =   24
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   -1  'True
         Strikethrough   =   0   'False
      EndProperty
      Height          =   1215
      Index           =   9
      Left            =   10080
      Style           =   1  'Graphical
      TabIndex        =   5
      Top             =   4320
      Width           =   1418
   End
   Begin VB.CommandButton boton 
      BackColor       =   &H00FFFF00&
      Caption         =   "Q1"
      DisabledPicture =   "rompesesos01.frx":3A2A
      BeginProperty Font 
         Name            =   "Arial Black"
         Size            =   24
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   -1  'True
         Strikethrough   =   0   'False
      EndProperty
      Height          =   1215
      Index           =   4
      Left            =   10080
      Style           =   1  'Graphical
      TabIndex        =   4
      Top             =   2040
      Width           =   1418
   End
   Begin VB.CommandButton boton 
      BackColor       =   &H00FFFF00&
      Caption         =   "L4"
      DisabledPicture =   "rompesesos01.frx":3DC2
      BeginProperty Font 
         Name            =   "Arial Black"
         Size            =   24
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   -1  'True
         Strikethrough   =   0   'False
      EndProperty
      Height          =   1215
      Index           =   18
      Left            =   6795
      Style           =   1  'Graphical
      TabIndex        =   3
      Top             =   8760
      Width           =   1418
   End
   Begin VB.CommandButton boton 
      BackColor       =   &H00FFFF00&
      Caption         =   "L3"
      DisabledPicture =   "rompesesos01.frx":415A
      BeginProperty Font 
         Name            =   "Arial Black"
         Size            =   24
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   -1  'True
         Strikethrough   =   0   'False
      EndProperty
      Height          =   1215
      Index           =   13
      Left            =   6795
      Style           =   1  'Graphical
      TabIndex        =   2
      Top             =   6480
      Width           =   1418
   End
   Begin VB.CommandButton boton 
      BackColor       =   &H00FFFF00&
      Caption         =   "L2"
      DisabledPicture =   "rompesesos01.frx":44F2
      BeginProperty Font 
         Name            =   "Arial Black"
         Size            =   24
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   -1  'True
         Strikethrough   =   0   'False
      EndProperty
      Height          =   1215
      Index           =   8
      Left            =   6795
      Style           =   1  'Graphical
      TabIndex        =   1
      Top             =   4320
      Width           =   1418
   End
   Begin VB.CommandButton boton 
      BackColor       =   &H00FFFF00&
      Caption         =   "L1"
      DisabledPicture =   "rompesesos01.frx":488A
      BeginProperty Font 
         Name            =   "Arial Black"
         Size            =   24
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   -1  'True
         Strikethrough   =   0   'False
      EndProperty
      Height          =   1215
      Index           =   3
      Left            =   6795
      Style           =   1  'Graphical
      TabIndex        =   0
      Top             =   2040
      Width           =   1418
   End
   Begin VB.Image Image1 
      Height          =   915
      Index           =   4
      Left            =   13200
      Picture         =   "rompesesos01.frx":4C22
      Stretch         =   -1  'True
      Top             =   360
      Width           =   1740
   End
   Begin VB.Image Image1 
      Height          =   915
      Index           =   3
      Left            =   9960
      Picture         =   "rompesesos01.frx":5CFB
      Stretch         =   -1  'True
      Top             =   360
      Width           =   1740
   End
   Begin VB.Image Image1 
      Height          =   915
      Index           =   2
      Left            =   6600
      Picture         =   "rompesesos01.frx":7A80
      Stretch         =   -1  'True
      Top             =   360
      Width           =   1740
   End
   Begin VB.Image Image1 
      Height          =   915
      Index           =   1
      Left            =   3480
      Picture         =   "rompesesos01.frx":9D48
      Stretch         =   -1  'True
      Top             =   360
      Width           =   1740
   End
   Begin VB.Image Image1 
      Height          =   915
      Index           =   0
      Left            =   360
      Picture         =   "rompesesos01.frx":B396
      Stretch         =   -1  'True
      Top             =   360
      Width           =   1740
   End
   Begin VB.Shape Shape1 
      BackColor       =   &H00C00000&
      BackStyle       =   1  'Opaque
      BorderColor     =   &H00FF8080&
      BorderWidth     =   5
      Height          =   9975
      Index           =   0
      Left            =   240
      Top             =   240
      Width           =   1935
   End
   Begin VB.Shape Shape1 
      BackColor       =   &H00C00000&
      BackStyle       =   1  'Opaque
      BorderColor     =   &H00FF8080&
      BorderWidth     =   5
      Height          =   9975
      Index           =   1
      Left            =   3360
      Top             =   240
      Width           =   1935
   End
   Begin VB.Shape Shape1 
      BackColor       =   &H00C00000&
      BackStyle       =   1  'Opaque
      BorderColor     =   &H00FF8080&
      BorderWidth     =   5
      Height          =   9975
      Index           =   2
      Left            =   6480
      Top             =   240
      Width           =   1935
   End
   Begin VB.Shape Shape1 
      BackColor       =   &H00C00000&
      BackStyle       =   1  'Opaque
      BorderColor     =   &H00FF8080&
      BorderWidth     =   5
      Height          =   9975
      Index           =   3
      Left            =   9840
      Top             =   240
      Width           =   1935
   End
   Begin VB.Shape Shape1 
      BackColor       =   &H00C00000&
      BackStyle       =   1  'Opaque
      BorderColor     =   &H00FF8080&
      BorderWidth     =   5
      Height          =   9975
      Index           =   4
      Left            =   13080
      Top             =   240
      Width           =   1935
   End
   Begin VB.Menu mnuEmergente 
      Caption         =   "Opciones"
      Index           =   1
      Visible         =   0   'False
      Begin VB.Menu mnuEmergente1 
         Caption         =   "Habilitar"
         Index           =   2
      End
      Begin VB.Menu mnuEmergente2 
         Caption         =   "DesHabilitar"
         Index           =   3
      End
   End
End
Attribute VB_Name = "Form1"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False
Public NombreBoton As CommandButton
Public cont, indice As Integer
Public xclave As String, xpregunta As String, xrespuesta As String, Tiempo As Single

Public Static Sub Asignacion()
Dim Criterio As String
Criterio = "CLAVE Like '*" & xclave & "*'"
Data1.Recordset.MoveNext
Data1.Recordset.FindFirst Criterio
xpregunta = Data1.Recordset.pregunta
xrespuesta = Data1.Recordset.respuesta
Form2.Text1.Text = xpregunta
cont = Tiempo
End Sub

Private Sub boton_Click(Index As Integer)
boton(Index).Enabled = False
Select Case Index
Case 1: xclave = "A1"
Case 2: xclave = "C1"
Case 3: xclave = "L1"
Case 4: xclave = "Q1"
Case 5: xclave = "Z1"
Case 6: xclave = "A2"
Case 7: xclave = "C2"
Case 8: xclave = "L2"
Case 9: xclave = "Q2"
Case 10: xclave = "Z2"
Case 11: xclave = "A3"
Case 12: xclave = "C3"
Case 13: xclave = "L3"
Case 14: xclave = "Q3"
Case 15: xclave = "Z3"
Case 16: xclave = "A4"
Case 17: xclave = "C4"
Case 18: xclave = "L4"
Case 19: xclave = "Q4"
Case 20: xclave = "Z4"
End Select
Asignacion
Form2.Show vbModal, Me
End Sub

Private Sub boton_MouseUp(Index As Integer, Button As Integer, Shift As Integer, X As Single, Y As Single)
   If Button = 2 Then   ' Comprueba si es el botón secundario.
      boton(Index).SetFocus
      indice = Index
      mnuEmergente1(2).Enabled = False
      PopupMenu mnuEmergente(1)   ' Presenta el menú Archivo como un menu emergente
      mnuEmergente1(2).Enabled = True
   End If
End Sub



Private Sub CBhoja_Click()
Select Case CBhoja.Text
Case "Grupo 1"
Data1.RecordSource = "GRUPO1$"
Data1.Refresh
Regenera
Case "Grupo 2"
Data1.RecordSource = "GRUPO2$"
Data1.Refresh
Regenera
Case "Grupo 3"
Data1.RecordSource = "GRUPO3$"
Data1.Refresh
Regenera
Case "Final"
Data1.RecordSource = "Final$"
Data1.Refresh
Regenera
End Select
End Sub

Private Sub Form_Load()
CBhoja.AddItem "Grupo 1"
CBhoja.AddItem "Grupo 2"
CBhoja.AddItem "Grupo 3"
CBhoja.AddItem "Final"
CBhoja.Text = "Grupo 1"
'Data1.Connect = "Excel 8.0"
Data1.DatabaseName = ruta & "\comesesos01.xls"
'Data1.RecordSource = "GRUPO1$"
Tiempo = 10
End Sub

Private Sub Form_MouseUp(Button As Integer, Shift As Integer, X As Single, Y As Single)
Dim ColA_Izq, ColB_Izq, ColC_Izq, ColD_Izq, ColE_Izq As Integer
Dim ColA_Der, ColB_Der, ColC_Der, ColD_Der, ColE_Der As Integer
Dim Fil1_Arr, Fil2_Arr, Fil3_Arr, Fil4_Arr As Integer
Dim Fil1_Aba, Fil2_Aba, Fil3_Aba, Fil4_Aba As Integer

mnuEmergente2(3).Enabled = False

ColA_Izq = Form1.Left + boton(1).Left
ColB_Izq = Form1.Left + boton(2).Left
ColC_Izq = Form1.Left + boton(3).Left
ColD_Izq = Form1.Left + boton(4).Left
ColE_Izq = Form1.Left + boton(5).Left

ColA_Der = Form1.Left + boton(1).Left + boton(1).Width
ColB_Der = Form1.Left + boton(2).Left + boton(2).Width
ColC_Der = Form1.Left + boton(3).Left + boton(3).Width
ColD_Der = Form1.Left + boton(4).Left + boton(4).Width
ColE_Der = Form1.Left + boton(5).Left + boton(5).Width

Fil1_Arr = Form1.Top + boton(1).Top
Fil2_Arr = Form1.Top + boton(6).Top
Fil3_Arr = Form1.Top + boton(11).Top
Fil4_Arr = Form1.Top + boton(16).Top

Fil1_Aba = Form1.Top + boton(1).Top + boton(1).Height
Fil2_Aba = Form1.Top + boton(6).Top + boton(6).Height
Fil3_Aba = Form1.Top + boton(11).Top + boton(11).Height
Fil4_Aba = Form1.Top + boton(16).Top + boton(16).Height


If Button = 2 Then   ' Comprueba si es el botón secundario.
' Verifica si el boton derecho fue en la columna A
If X > ColA_Izq And X < ColA_Der Then
    If Y > Fil1_Arr And Y < Fil1_Aba Then
    indice = 1
    PopupMenu mnuEmergente(1)
    End If
    If Y > Fil2_Arr And Y < Fil2_Aba Then
    indice = 6
    PopupMenu mnuEmergente(1)
    End If
    If Y > Fil3_Arr And Y < Fil3_Aba Then
    indice = 11
    PopupMenu mnuEmergente(1)
    End If
    If Y > Fil4_Arr And Y < Fil4_Aba Then
    indice = 16
    PopupMenu mnuEmergente(1)
    End If
End If

' Verifica si el boton derecho fue en la columna B
If X > ColB_Izq And X < ColB_Der Then
    If Y > Fil1_Arr And Y < Fil1_Aba Then
    indice = 2
    PopupMenu mnuEmergente(1)
    End If
    If Y > Fil2_Arr And Y < Fil2_Aba Then
    indice = 7
    PopupMenu mnuEmergente(1)
    End If
    If Y > Fil3_Arr And Y < Fil3_Aba Then
    indice = 12
    PopupMenu mnuEmergente(1)
    End If
    If Y > Fil4_Arr And Y < Fil4_Aba Then
    indice = 17
    PopupMenu mnuEmergente(1)
    End If
End If

' Verifica si el boton derecho fue en la columna C
If X > ColC_Izq And X < ColC_Der Then
    If Y > Fil1_Arr And Y < Fil1_Aba Then
    indice = 3
    PopupMenu mnuEmergente(1)
    End If
    If Y > Fil2_Arr And Y < Fil2_Aba Then
    indice = 8
    PopupMenu mnuEmergente(1)
    End If
    If Y > Fil3_Arr And Y < Fil3_Aba Then
    indice = 13
    PopupMenu mnuEmergente(1)
    End If
    If Y > Fil4_Arr And Y < Fil4_Aba Then
    indice = 18
    PopupMenu mnuEmergente(1)
    End If
End If

' Verifica si el boton derecho fue en la columna D
If X > ColD_Izq And X < ColD_Der Then
    If Y > Fil1_Arr And Y < Fil1_Aba Then
    indice = 4
    PopupMenu mnuEmergente(1)
    End If
    If Y > Fil2_Arr And Y < Fil2_Aba Then
    indice = 9
    PopupMenu mnuEmergente(1)
    End If
    If Y > Fil3_Arr And Y < Fil3_Aba Then
    indice = 14
    PopupMenu mnuEmergente(1)
    End If
    If Y > Fil4_Arr And Y < Fil4_Aba Then
    indice = 19
    PopupMenu mnuEmergente(1)
    End If
End If

' Verifica si el boton derecho fue en la columna E
If X > ColE_Izq And X < ColE_Der Then
    If Y > Fil1_Arr And Y < Fil1_Aba Then
    indice = 5
    PopupMenu mnuEmergente(1)
    End If
    If Y > Fil2_Arr And Y < Fil2_Aba Then
    indice = 10
    PopupMenu mnuEmergente(1)
    End If
    If Y > Fil3_Arr And Y < Fil3_Aba Then
    indice = 15
    PopupMenu mnuEmergente(1)
    End If
    If Y > Fil4_Arr And Y < Fil4_Aba Then
    indice = 20
    PopupMenu mnuEmergente(1)
    End If
End If
End If
mnuEmergente2(3).Enabled = True
End Sub

Private Sub Regenera()
For cuenta = 1 To boton.Count
boton(cuenta).Enabled = True
Next cuenta
End Sub



Private Sub Image6_Click()

End Sub

Private Sub Image2_Click()

End Sub

Private Sub Label1_Click(Index As Integer)
End Sub

Private Sub mnuEmergente1_Click(Index As Integer)
boton(indice).Enabled = True
End Sub

Private Sub mnuEmergente2_Click(Index As Integer)
ActiveControl.Enabled = False
End Sub

