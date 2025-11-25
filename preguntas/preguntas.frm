VERSION 5.00
Object = "{C1A8AF28-1257-101B-8FB0-0020AF039CA3}#1.1#0"; "MCI32.OCX"
Begin VB.Form Form1 
   BackColor       =   &H00FF8080&
   Caption         =   "Preguntas"
   ClientHeight    =   8265
   ClientLeft      =   195
   ClientTop       =   450
   ClientWidth     =   11715
   Icon            =   "preguntas.frx":0000
   LinkTopic       =   "Form1"
   ScaleHeight     =   8265
   ScaleWidth      =   11715
   Begin VB.ComboBox Combo 
      BackColor       =   &H00FF8080&
      Height          =   315
      Left            =   6000
      TabIndex        =   9
      Text            =   "Selecciona el Juego"
      Top             =   7320
      Width           =   1815
   End
   Begin VB.CommandButton CLRSCR 
      BackColor       =   &H00FF8080&
      Caption         =   "Limpia Pant."
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   13.5
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   495
      Left            =   7920
      MaskColor       =   &H00FF8080&
      Style           =   1  'Graphical
      TabIndex        =   4
      Top             =   7320
      Width           =   1815
   End
   Begin VB.CommandButton Tiempo 
      BackColor       =   &H00FF8080&
      Caption         =   "Corre Tiempo"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   13.5
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   495
      Left            =   240
      MaskColor       =   &H00FF8080&
      Style           =   1  'Graphical
      TabIndex        =   2
      Top             =   7320
      Width           =   3735
   End
   Begin VB.CommandButton Command3 
      BackColor       =   &H00FF8080&
      Caption         =   "Detener"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   13.5
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   495
      Left            =   4320
      MaskColor       =   &H00FF8080&
      Style           =   1  'Graphical
      TabIndex        =   5
      Top             =   7320
      Width           =   1455
   End
   Begin VB.TextBox NumPreg 
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   13.5
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   495
      Left            =   4320
      TabIndex        =   0
      Top             =   6720
      Width           =   1455
   End
   Begin MCI.MMControl MMControl1 
      Height          =   495
      Left            =   6120
      TabIndex        =   8
      Top             =   6120
      Visible         =   0   'False
      Width           =   3540
      _ExtentX        =   6244
      _ExtentY        =   873
      _Version        =   393216
      DeviceType      =   ""
      FileName        =   ""
   End
   Begin VB.Timer Timer1 
      Enabled         =   0   'False
      Interval        =   800
      Left            =   5640
      Top             =   6120
   End
   Begin VB.CommandButton Command2 
      BackColor       =   &H00FF8080&
      Caption         =   "Respuesta"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   13.5
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   495
      Left            =   6000
      MaskColor       =   &H00FF8080&
      Style           =   1  'Graphical
      TabIndex        =   3
      Top             =   6720
      UseMaskColor    =   -1  'True
      Width           =   3735
   End
   Begin VB.CommandButton Command1 
      BackColor       =   &H00FF8080&
      Caption         =   "Pregunta"
      Default         =   -1  'True
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   13.5
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   495
      Left            =   240
      MaskColor       =   &H00FF8080&
      Style           =   1  'Graphical
      TabIndex        =   1
      Top             =   6720
      UseMaskColor    =   -1  'True
      Width           =   3735
   End
   Begin VB.TextBox Text1 
      Alignment       =   2  'Center
      BackColor       =   &H00FF0000&
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   24
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0000FFFF&
      Height          =   6375
      Left            =   240
      MaxLength       =   500
      MultiLine       =   -1  'True
      TabIndex        =   6
      Top             =   240
      Width           =   11295
   End
   Begin VB.Data Data1 
      BackColor       =   &H00FF8080&
      Caption         =   "Data1"
      Connect         =   "Excel 8.0;"
      DatabaseName    =   "C:\preguntas\PREGUNTAS.xls"
      DefaultCursorType=   0  'DefaultCursor
      DefaultType     =   2  'UseODBC
      Exclusive       =   -1  'True
      Height          =   375
      Left            =   2400
      Options         =   0
      ReadOnly        =   0   'False
      RecordsetType   =   1  'Dynaset
      RecordSource    =   "SUBEYBAJA$"
      Top             =   6840
      Visible         =   0   'False
      Width           =   2595
   End
   Begin VB.Label BarraEstado 
      BackColor       =   &H008080FF&
      Height          =   255
      Left            =   240
      TabIndex        =   10
      Top             =   7920
      Width           =   11295
   End
   Begin VB.Image Imagen 
      Height          =   6420
      Left            =   360
      Picture         =   "preguntas.frx":0442
      Stretch         =   -1  'True
      Top             =   240
      Visible         =   0   'False
      Width           =   11280
   End
   Begin VB.Label Label1 
      Alignment       =   2  'Center
      BackColor       =   &H00FF8080&
      Caption         =   "15"
      BeginProperty Font 
         Name            =   "Verdana"
         Size            =   36
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   -1  'True
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H0000FFFF&
      Height          =   1095
      Left            =   10320
      TabIndex        =   7
      Top             =   6720
      Width           =   1215
   End
End
Attribute VB_Name = "Form1"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False
Dim contador As Integer
Private Sub Rell_Com()
Dim Indice As Integer
Combo.AddItem "SUBEYBAJA"
Combo.AddItem "ULTIMOESF"
End Sub

Private Sub CLRSCR_Click()
Text1.Text = ""
End Sub

Private Sub Combo_Click()
If Combo.Text = "SUBEYBAJA" Then
    Data1.RecordSource = "SUBEYBAJA$"
    Data1.Refresh
    BarraEstado.Caption = "Escribir la clave de la pregunta en número"
ElseIf Combo.Text = "ULTIMOESF" Then
    Data1.RecordSource = "ULTIMOESF$"
    Data1.Refresh
    BarraEstado.Caption = "Escribir la clave de la pregunta en número"
Else
    MsgBox "Selecciona otro juego"
End If
End Sub

Private Sub Command1_Click()
' contador = contador + 1
Dim CLAVEX As String, criterio As String
Imagen.Visible = False
Text1.Visible = True
If NumPreg = Empty Then
MsgBox ("Debe insertar un número de pregunta...")
Else
CLAVEX = UCase(NumPreg)
criterio = "CLAVE Like '*" & CLAVEX & "*'"
Data1.Recordset.MoveNext
Data1.Recordset.FindFirst criterio
If Data1.Recordset.NoMatch Then
Data1.Recordset.MoveLast
MsgBox ("no encontrado")
End If
Text1.Text = Data1.Recordset.PREGUNTA
End If
End Sub
Private Sub Command2_Click()
Dim resultado As String
Timer1.Enabled = False
Imagen.Visible = False
Form1.Text1.Visible = True
If IsNumeric(Data1.Recordset.RESPUESTA) Then
resultado = Str(Data1.Recordset.RESPUESTA)
Else
resultado = Data1.Recordset.RESPUESTA
End If
Form1.Text1.Text = resultado
SonidoRespuesta
contador = 15
End Sub

Private Sub Command3_Click()
MMControl1.Command = "Close"
Imagen.Visible = False
Text1.Visible = True
Timer1.Enabled = False
contador = 15
End Sub


Private Sub Form_Load()
contador = 15
  ' Establece las propiedades necesarias para abrir MCI.
   MMControl1.Notify = False
   MMControl1.Wait = True
   MMControl1.Shareable = False
   MMControl1.DeviceType = "WaveAudio"
   Rell_Com
End Sub

Private Sub Form_Unload(Cancel As Integer)
   MMControl1.Command = "Close"
   Timer1.Enabled = False
End Sub

Private Sub Tiempo_Click()
Timer1.Enabled = True
End Sub

Private Sub Timer1_Timer()
Label1.Caption = contador
If contador = 0 Then
tiempoterminado
Else
contador = contador - 1
SonidoReloj
End If
End Sub

Private Sub tiempoterminado()
MMControl1.Command = "Close"
MMControl1.FileName = "C:\preguntas\CHICHARRA.wav"
MMControl1.Command = "Open"
MMControl1.Command = "Play"
Text1.Visible = False
Imagen.Visible = True
Timer1.Enabled = False
contador = 15
End Sub


Private Sub SonidoRespuesta()
   MMControl1.Command = "Close"
   MMControl1.FileName = "C:\preguntas\drumroll.wav"
   MMControl1.Command = "Open"
   MMControl1.Command = "Play"
End Sub


Private Sub SonidoReloj()
   MMControl1.Command = "Close"
   MMControl1.FileName = "C:\preguntas\CLICK.wav"
   MMControl1.Command = "Open"
   MMControl1.Command = "Play"
End Sub
