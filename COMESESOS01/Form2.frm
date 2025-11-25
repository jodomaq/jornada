VERSION 5.00
Object = "{C1A8AF28-1257-101B-8FB0-0020AF039CA3}#1.1#0"; "MCI32.OCX"
Begin VB.Form Form2 
   BackColor       =   &H00FFFFC0&
   Caption         =   "Rompe Sesos"
   ClientHeight    =   7665
   ClientLeft      =   60
   ClientTop       =   615
   ClientWidth     =   11745
   ControlBox      =   0   'False
   LinkTopic       =   "Form2"
   ScaleHeight     =   7665
   ScaleWidth      =   11745
   Begin VB.CommandButton CorreTiempo 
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
      Height          =   855
      Left            =   4320
      MaskColor       =   &H00FF8080&
      Style           =   1  'Graphical
      TabIndex        =   5
      Top             =   6480
      Width           =   1695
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
      Height          =   855
      Left            =   360
      MaskColor       =   &H00FF8080&
      Style           =   1  'Graphical
      TabIndex        =   4
      Top             =   6480
      UseMaskColor    =   -1  'True
      Width           =   1695
   End
   Begin MCI.MMControl MMControl1 
      Height          =   375
      Left            =   6360
      TabIndex        =   3
      Top             =   6840
      Visible         =   0   'False
      Width           =   3780
      _ExtentX        =   6668
      _ExtentY        =   661
      _Version        =   393216
      DeviceType      =   """WaveAudio"""
      FileName        =   "C:\COMESESOS01\Musica-Abrir.wav"
   End
   Begin VB.CommandButton Command1 
      BackColor       =   &H00FF8080&
      Caption         =   "Aceptar"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   13.5
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   855
      Left            =   2280
      MaskColor       =   &H00FF8080&
      Style           =   1  'Graphical
      TabIndex        =   1
      Top             =   6480
      UseMaskColor    =   -1  'True
      Width           =   1695
   End
   Begin VB.Timer Timer1 
      Interval        =   1000
      Left            =   840
      Top             =   6120
   End
   Begin VB.TextBox Text1 
      Alignment       =   2  'Center
      BackColor       =   &H00FF8080&
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   24
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00FFFFC0&
      Height          =   5895
      Left            =   360
      MaxLength       =   500
      MultiLine       =   -1  'True
      TabIndex        =   0
      Text            =   "Form2.frx":0000
      Top             =   240
      Width           =   11175
   End
   Begin VB.Image timeover 
      Height          =   5865
      Left            =   360
      Picture         =   "Form2.frx":0006
      Stretch         =   -1  'True
      Top             =   240
      Visible         =   0   'False
      Width           =   11040
   End
   Begin VB.Label Text2 
      Alignment       =   2  'Center
      BackColor       =   &H00FF8080&
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   48
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H000000FF&
      Height          =   1095
      Left            =   10200
      TabIndex        =   2
      Top             =   6360
      Width           =   1215
   End
End
Attribute VB_Name = "Form2"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False

Private Sub Command1_Click()
 Unload Form2
 Set Form2 = Nothing
' Form2.Hide
End Sub


Private Sub Command2_Click()
Responder
Form2.CorreTiempo.Enabled = False
End Sub

Private Sub CorreTiempo_Click()
    MMControl1.Command = "Play"
    Timer1.Enabled = True
End Sub

Private Sub Form_Load()
   MMControl1.Notify = False
   MMControl1.Wait = True
   MMControl1.Shareable = False
   MMControl1.DeviceType = "WaveAudio"
   MMControl1.FileName = ruta & "\tictac.wav"
   MMControl1.Command = "Open"
   Timer1.Enabled = False
End Sub

Private Sub Form_Unload(Cancel As Integer)
   MMControl1.Command = "Close"
End Sub

Private Sub Timer1_Timer()
If Form1.cont > 0 Then
Text2.Caption = Form1.cont
Form1.cont = Form1.cont - 1
Else
MostrarImagen
End If
End Sub

Private Sub Responder()
Form2.Text1.Visible = True
Timer1.Enabled = False
Form2.timeover.Visible = False
MMControl1.Command = "Close"
MMControl1.FileName = ruta & "\Musica-Abrir.wav"
MMControl1.Command = "Open"
MMControl1.Command = "Play"
Form2.Text1.Text = Form1.xrespuesta
End Sub

Private Sub MostrarImagen()
MMControl1.Command = "Close"
Timer1.Enabled = False
Form2.Text1.Visible = False
Form2.timeover.Visible = True
End Sub
