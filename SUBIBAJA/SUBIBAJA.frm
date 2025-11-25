VERSION 5.00
Object = "{C1A8AF28-1257-101B-8FB0-0020AF039CA3}#1.1#0"; "MCI32.OCX"
Begin VB.Form SUBIBAJA 
   Appearance      =   0  'Flat
   BackColor       =   &H00FFFFC0&
   BorderStyle     =   0  'None
   ClientHeight    =   11445
   ClientLeft      =   210
   ClientTop       =   210
   ClientWidth     =   14865
   ControlBox      =   0   'False
   KeyPreview      =   -1  'True
   LinkTopic       =   "Form1"
   MaxButton       =   0   'False
   MinButton       =   0   'False
   Moveable        =   0   'False
   NegotiateMenus  =   0   'False
   ScaleHeight     =   11445
   ScaleWidth      =   14865
   ShowInTaskbar   =   0   'False
   WindowState     =   2  'Maximized
   Begin VB.Frame frameEquipo01 
      BackColor       =   &H00FFFFFF&
      Height          =   10455
      Index           =   4
      Left            =   12000
      TabIndex        =   17
      Top             =   960
      Width           =   2055
      Begin VB.PictureBox imgEquipo 
         Appearance      =   0  'Flat
         BackColor       =   &H80000005&
         BorderStyle     =   0  'None
         ForeColor       =   &H80000008&
         Height          =   495
         Index           =   3
         Left            =   480
         Picture         =   "SUBIBAJA.frx":0000
         ScaleHeight     =   495
         ScaleWidth      =   975
         TabIndex        =   4
         Top             =   5040
         Width           =   975
      End
      Begin VB.Shape ShapeAZUL 
         BackColor       =   &H00FF0000&
         BackStyle       =   1  'Opaque
         BorderColor     =   &H00FFFFFF&
         BorderStyle     =   0  'Transparent
         Height          =   855
         Index           =   3
         Left            =   120
         Top             =   3960
         Visible         =   0   'False
         Width           =   1695
      End
      Begin VB.Shape ShapeROJO 
         BackColor       =   &H000000FF&
         BackStyle       =   1  'Opaque
         BorderStyle     =   0  'Transparent
         Height          =   735
         Index           =   3
         Left            =   120
         Top             =   6000
         Visible         =   0   'False
         Width           =   1695
      End
   End
   Begin VB.Frame frameEquipo01 
      BackColor       =   &H00FFFFFF&
      Height          =   10455
      Index           =   3
      Left            =   8280
      TabIndex        =   16
      Top             =   960
      Width           =   2055
      Begin VB.PictureBox imgEquipo 
         Appearance      =   0  'Flat
         BackColor       =   &H80000005&
         BorderStyle     =   0  'None
         ForeColor       =   &H80000008&
         Height          =   375
         Index           =   2
         Left            =   600
         Picture         =   "SUBIBAJA.frx":05D9
         ScaleHeight     =   375
         ScaleWidth      =   855
         TabIndex        =   3
         Top             =   5040
         Width           =   855
      End
      Begin VB.Shape ShapeROJO 
         BackColor       =   &H000000FF&
         BackStyle       =   1  'Opaque
         BorderStyle     =   0  'Transparent
         Height          =   735
         Index           =   2
         Left            =   120
         Top             =   6000
         Visible         =   0   'False
         Width           =   1695
      End
      Begin VB.Shape ShapeAZUL 
         BackColor       =   &H00FF0000&
         BackStyle       =   1  'Opaque
         BorderColor     =   &H00FFFFFF&
         BorderStyle     =   0  'Transparent
         Height          =   855
         Index           =   2
         Left            =   120
         Top             =   3960
         Visible         =   0   'False
         Width           =   1695
      End
   End
   Begin VB.Frame frameEquipo01 
      BackColor       =   &H00FFFFC0&
      BorderStyle     =   0  'None
      Height          =   11535
      Index           =   2
      Left            =   0
      TabIndex        =   6
      Top             =   0
      Width           =   855
      Begin VB.Label etNum 
         Alignment       =   2  'Center
         Appearance      =   0  'Flat
         BackColor       =   &H00FFFFC0&
         Caption         =   "-100"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   14.25
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   -1  'True
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H80000008&
         Height          =   375
         Index           =   20
         Left            =   120
         TabIndex        =   38
         Top             =   10920
         Width           =   615
      End
      Begin VB.Label etNum 
         Alignment       =   2  'Center
         Appearance      =   0  'Flat
         BackColor       =   &H00FFFFC0&
         Caption         =   "-90"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   14.25
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   -1  'True
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H80000008&
         Height          =   375
         Index           =   19
         Left            =   120
         TabIndex        =   37
         Top             =   10440
         Width           =   615
      End
      Begin VB.Label etNum 
         Alignment       =   2  'Center
         Appearance      =   0  'Flat
         BackColor       =   &H00FFFFC0&
         Caption         =   "-80"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   14.25
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   -1  'True
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H80000008&
         Height          =   375
         Index           =   18
         Left            =   120
         TabIndex        =   36
         Top             =   9960
         Width           =   615
      End
      Begin VB.Label etNum 
         Alignment       =   2  'Center
         Appearance      =   0  'Flat
         BackColor       =   &H00FFFFC0&
         Caption         =   "-70"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   14.25
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   -1  'True
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H80000008&
         Height          =   375
         Index           =   17
         Left            =   120
         TabIndex        =   35
         Top             =   9480
         Width           =   615
      End
      Begin VB.Label etNum 
         Alignment       =   2  'Center
         Appearance      =   0  'Flat
         BackColor       =   &H00FFFFC0&
         Caption         =   "-60"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   14.25
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   -1  'True
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H80000008&
         Height          =   375
         Index           =   16
         Left            =   120
         TabIndex        =   34
         Top             =   9000
         Width           =   615
      End
      Begin VB.Label etNum 
         Alignment       =   2  'Center
         Appearance      =   0  'Flat
         BackColor       =   &H00FFFFC0&
         Caption         =   "-50"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   14.25
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   -1  'True
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H80000008&
         Height          =   375
         Index           =   15
         Left            =   120
         TabIndex        =   33
         Top             =   8520
         Width           =   615
      End
      Begin VB.Label etNum 
         Alignment       =   2  'Center
         Appearance      =   0  'Flat
         BackColor       =   &H00FFFFC0&
         Caption         =   "100"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   14.25
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   -1  'True
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H80000008&
         Height          =   375
         Index           =   14
         Left            =   120
         TabIndex        =   32
         Top             =   960
         Width           =   615
      End
      Begin VB.Label etNum 
         Alignment       =   2  'Center
         Appearance      =   0  'Flat
         BackColor       =   &H00FFFFC0&
         Caption         =   "90"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   14.25
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   -1  'True
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H80000008&
         Height          =   375
         Index           =   13
         Left            =   120
         TabIndex        =   31
         Top             =   1560
         Width           =   615
      End
      Begin VB.Label etNum 
         Alignment       =   2  'Center
         Appearance      =   0  'Flat
         BackColor       =   &H00FFFFC0&
         Caption         =   "80"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   14.25
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   -1  'True
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H80000008&
         Height          =   375
         Index           =   12
         Left            =   120
         TabIndex        =   30
         Top             =   2160
         Width           =   615
      End
      Begin VB.Label etNum 
         Alignment       =   2  'Center
         Appearance      =   0  'Flat
         BackColor       =   &H00FFFFC0&
         Caption         =   "70"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   14.25
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   -1  'True
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H80000008&
         Height          =   375
         Index           =   11
         Left            =   120
         TabIndex        =   29
         Top             =   2640
         Width           =   615
      End
      Begin VB.Label etNum 
         Alignment       =   2  'Center
         Appearance      =   0  'Flat
         BackColor       =   &H00FFFFC0&
         Caption         =   "60"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   14.25
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   -1  'True
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H80000008&
         Height          =   375
         Index           =   6
         Left            =   120
         TabIndex        =   28
         Top             =   3120
         Width           =   615
      End
      Begin VB.Label etNum 
         Alignment       =   2  'Center
         Appearance      =   0  'Flat
         BackColor       =   &H00FFFFC0&
         Caption         =   "50"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   14.25
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   -1  'True
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H80000008&
         Height          =   375
         Index           =   5
         Left            =   120
         TabIndex        =   27
         Top             =   3600
         Width           =   615
      End
      Begin VB.Label etNum 
         Alignment       =   2  'Center
         Appearance      =   0  'Flat
         BackColor       =   &H00FFFFC0&
         Caption         =   "-10"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   14.25
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   -1  'True
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H80000008&
         Height          =   495
         Index           =   10
         Left            =   120
         TabIndex        =   15
         Top             =   6600
         Width           =   615
      End
      Begin VB.Label etNum 
         Alignment       =   2  'Center
         Appearance      =   0  'Flat
         BackColor       =   &H00FFFFC0&
         Caption         =   "-20"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   14.25
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   -1  'True
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H80000008&
         Height          =   495
         Index           =   9
         Left            =   120
         TabIndex        =   14
         Top             =   7080
         Width           =   615
      End
      Begin VB.Label etNum 
         Alignment       =   2  'Center
         Appearance      =   0  'Flat
         BackColor       =   &H00FFFFC0&
         Caption         =   "-30"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   14.25
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   -1  'True
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H80000008&
         Height          =   495
         Index           =   8
         Left            =   120
         TabIndex        =   13
         Top             =   7560
         Width           =   615
      End
      Begin VB.Label etNum 
         Alignment       =   2  'Center
         Appearance      =   0  'Flat
         BackColor       =   &H00FFFFC0&
         Caption         =   "-40"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   14.25
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   -1  'True
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H80000008&
         Height          =   495
         Index           =   7
         Left            =   120
         TabIndex        =   12
         Top             =   8040
         Width           =   615
      End
      Begin VB.Label etNum 
         Alignment       =   2  'Center
         Appearance      =   0  'Flat
         BackColor       =   &H00FFFFC0&
         Caption         =   "40"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   14.25
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   -1  'True
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H80000008&
         Height          =   375
         Index           =   4
         Left            =   120
         TabIndex        =   11
         Top             =   4080
         Width           =   615
      End
      Begin VB.Label etNum 
         Alignment       =   2  'Center
         Appearance      =   0  'Flat
         BackColor       =   &H00FFFFC0&
         Caption         =   "30"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   14.25
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   -1  'True
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H80000008&
         Height          =   375
         Index           =   3
         Left            =   120
         TabIndex        =   10
         Top             =   4560
         Width           =   615
      End
      Begin VB.Label etNum 
         Alignment       =   2  'Center
         Appearance      =   0  'Flat
         BackColor       =   &H00FFFFC0&
         Caption         =   "20"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   14.25
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   -1  'True
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H80000008&
         Height          =   375
         Index           =   2
         Left            =   120
         TabIndex        =   9
         Top             =   5040
         Width           =   615
      End
      Begin VB.Label etNum 
         Alignment       =   2  'Center
         Appearance      =   0  'Flat
         BackColor       =   &H00FFFFC0&
         Caption         =   "10"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   14.25
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   -1  'True
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H80000008&
         Height          =   375
         Index           =   1
         Left            =   120
         TabIndex        =   8
         Top             =   5520
         Width           =   615
      End
      Begin VB.Label etNum 
         Alignment       =   2  'Center
         Appearance      =   0  'Flat
         BackColor       =   &H00FFFFC0&
         Caption         =   "0"
         BeginProperty Font 
            Name            =   "Arial"
            Size            =   14.25
            Charset         =   0
            Weight          =   700
            Underline       =   0   'False
            Italic          =   -1  'True
            Strikethrough   =   0   'False
         EndProperty
         ForeColor       =   &H80000008&
         Height          =   495
         Index           =   0
         Left            =   120
         TabIndex        =   7
         Top             =   6120
         Width           =   615
      End
   End
   Begin VB.Frame frameEquipo01 
      BackColor       =   &H00FFFFFF&
      Height          =   10455
      Index           =   1
      Left            =   4680
      TabIndex        =   5
      Top             =   960
      Width           =   2055
      Begin VB.PictureBox imgEquipo 
         Appearance      =   0  'Flat
         BackColor       =   &H80000005&
         BorderStyle     =   0  'None
         ForeColor       =   &H80000008&
         Height          =   375
         Index           =   1
         Left            =   600
         Picture         =   "SUBIBAJA.frx":0B2A
         ScaleHeight     =   375
         ScaleWidth      =   615
         TabIndex        =   2
         Top             =   5040
         Width           =   615
      End
      Begin VB.Shape ShapeAZUL 
         BackColor       =   &H00FF0000&
         BackStyle       =   1  'Opaque
         BorderColor     =   &H00FFFFFF&
         BorderStyle     =   0  'Transparent
         Height          =   855
         Index           =   1
         Left            =   120
         Top             =   3960
         Visible         =   0   'False
         Width           =   1695
      End
      Begin VB.Shape ShapeROJO 
         BackColor       =   &H000000FF&
         BackStyle       =   1  'Opaque
         BorderStyle     =   0  'Transparent
         Height          =   735
         Index           =   1
         Left            =   120
         Top             =   6000
         Visible         =   0   'False
         Width           =   1695
      End
   End
   Begin MCI.MMControl MMControl1 
      Height          =   735
      Left            =   11280
      TabIndex        =   22
      Top             =   10680
      Visible         =   0   'False
      Width           =   3540
      _ExtentX        =   6244
      _ExtentY        =   1296
      _Version        =   393216
      DeviceType      =   ""
      FileName        =   ""
   End
   Begin VB.Frame frameEquipo01 
      BackColor       =   &H00FFFFFF&
      Height          =   10455
      Index           =   0
      Left            =   1200
      TabIndex        =   1
      Top             =   960
      Width           =   2055
      Begin VB.PictureBox imgEquipo 
         Appearance      =   0  'Flat
         BackColor       =   &H80000005&
         BorderStyle     =   0  'None
         ForeColor       =   &H80000008&
         Height          =   375
         Index           =   0
         Left            =   600
         Picture         =   "SUBIBAJA.frx":1010
         ScaleHeight     =   375
         ScaleWidth      =   855
         TabIndex        =   0
         Top             =   5040
         Width           =   855
      End
      Begin VB.Shape ShapeROJO 
         BackColor       =   &H000000FF&
         BackStyle       =   1  'Opaque
         BorderStyle     =   0  'Transparent
         Height          =   615
         Index           =   0
         Left            =   120
         Top             =   6120
         Visible         =   0   'False
         Width           =   1695
      End
      Begin VB.Shape ShapeAZUL 
         BackColor       =   &H00FF0000&
         BackStyle       =   1  'Opaque
         BorderColor     =   &H00FFFFFF&
         BorderStyle     =   0  'Transparent
         Height          =   855
         Index           =   0
         Left            =   120
         Top             =   3960
         Visible         =   0   'False
         Width           =   1695
      End
   End
   Begin VB.Label Label1 
      Alignment       =   2  'Center
      BackColor       =   &H00FFFFC0&
      Caption         =   "Equipo 4"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   13.5
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00FF0000&
      Height          =   375
      Index           =   3
      Left            =   12240
      TabIndex        =   26
      Top             =   120
      Width           =   1575
   End
   Begin VB.Label Label1 
      Alignment       =   2  'Center
      BackColor       =   &H00FFFFC0&
      Caption         =   "Equipo 3"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   13.5
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00FF0000&
      Height          =   375
      Index           =   2
      Left            =   8520
      TabIndex        =   25
      Top             =   120
      Width           =   1575
   End
   Begin VB.Label Label1 
      Alignment       =   2  'Center
      BackColor       =   &H00FFFFC0&
      Caption         =   "Equipo 2"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   13.5
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00FF0000&
      Height          =   375
      Index           =   1
      Left            =   4920
      TabIndex        =   24
      Top             =   120
      Width           =   1575
   End
   Begin VB.Label Label1 
      Alignment       =   2  'Center
      BackColor       =   &H00FFFFC0&
      Caption         =   "Equipo 1"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   13.5
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00FF0000&
      Height          =   375
      Index           =   0
      Left            =   1320
      TabIndex        =   23
      Top             =   120
      Width           =   1575
   End
   Begin VB.Label lblEquipo 
      Alignment       =   2  'Center
      Appearance      =   0  'Flat
      BackColor       =   &H00FFFFC0&
      Caption         =   "Puntos"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   18
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   -1  'True
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H000000FF&
      Height          =   375
      Index           =   0
      Left            =   1200
      TabIndex        =   18
      Top             =   480
      Width           =   1815
   End
   Begin VB.Label lblEquipo 
      Alignment       =   2  'Center
      Appearance      =   0  'Flat
      BackColor       =   &H00FFFFC0&
      Caption         =   "Puntos"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   18
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   -1  'True
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H000000FF&
      Height          =   375
      Index           =   1
      Left            =   4800
      TabIndex        =   19
      Top             =   480
      Width           =   1815
   End
   Begin VB.Label lblEquipo 
      Alignment       =   2  'Center
      Appearance      =   0  'Flat
      BackColor       =   &H00FFFFC0&
      Caption         =   "Puntos"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   18
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   -1  'True
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H000000FF&
      Height          =   375
      Index           =   3
      Left            =   12120
      TabIndex        =   21
      Top             =   480
      Width           =   1815
   End
   Begin VB.Label lblEquipo 
      Alignment       =   2  'Center
      Appearance      =   0  'Flat
      BackColor       =   &H00FFFFC0&
      Caption         =   "Puntos"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   18
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   -1  'True
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H000000FF&
      Height          =   375
      Index           =   2
      Left            =   8400
      TabIndex        =   20
      Top             =   480
      Width           =   1815
   End
End
Attribute VB_Name = "SUBIBAJA"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False
Dim fso, txtfile
Public cero, mas1, mas2, mas3, mas4, mas5, mas6, mas7, mas8, mas9, mas10, menos1, menos2, menos3, menos4, menos5, menos6, menos7, menos8, menos9, menos10 As Integer
Public maximo, minimo As Integer
Dim Equipo(4) As Double

'Private Sub cmdBajar_Click()
'Equipo(1) = Equipo(1) - 1
'Select Case Equipo(1)
'Case -3
'imgEquipo01(0).Top = 6600
'ShapeAZUL(0).Visible = False
'ShapeROJO(0).Visible = True
'ShapeROJO(0).Height = 1455
'Case -2
'imgEquipo01(0).Top = 6240
'ShapeAZUL(0).Visible = False
'ShapeROJO(0).Visible = True
'ShapeROJO(0).Height = 1095
'Case -1
'imgEquipo01(0).Top = 5760
'ShapeAZUL(0).Visible = False
'ShapeROJO(0).Visible = True
'ShapeROJO(0).Height = 615
'Case 0
'imgEquipo01(0).Top = 3960
'ShapeAZUL(0).Visible = False
'ShapeROJO(0).Visible = False
'Case 1
'imgEquipo01(0).Top = 1920
'ShapeROJO(0).Visible = False
'ShapeAZUL(0).Visible = True
'ShapeAZUL(0).Height = 855
'ShapeAZUL(0).Top = 2880
'Case 2
'imgEquipo01(0).Top = 1320
'ShapeROJO(0).Visible = False
'ShapeAZUL(0).Visible = True
'ShapeAZUL(0).Height = 1455
'ShapeAZUL(0).Top = 2880 - (1455 - 855)
'Case 3
'imgEquipo01(0).Top = 240
'ShapeROJO(0).Visible = False
'ShapeAZUL(0).Visible = True
'ShapeAZUL(0).Height = 2655
'ShapeAZUL(0).Top = 2880 - (2655 - 855)
''31022115 gallard
'End Select
'End Sub


Private Sub Form_KeyPress(KeyAscii As Integer)
    Debug.Print Chr(KeyAscii)
    If KeyAscii = vbKeyEscape Then
    resp = MsgBox("¿Desea salir?", vbYesNo, "Salir")
        If resp = vbYes Then
            logear "*************************** Termina juego " & Date & " " & Time & " ***************************"
            End
        End If
    End If
End Sub

Private Sub Form_Load()

mas10 = 340
mas9 = 840
mas8 = 1340
mas7 = 1840
mas6 = 2340
mas5 = 2840
mas4 = 3340
mas3 = 3840
mas2 = 4340
mas1 = 4840
cero = 5340
menos1 = 5796
menos2 = 6252
menos3 = 6708
menos4 = 7164
menos5 = 7620
menos6 = 8076
menos7 = 8532
menos8 = 8988
menos9 = 9444
menos10 = 9900


maximo = 10
minimo = -10

logear "*************************** Inicia juego " & Date & " " & Time & " ***************************"
NumPreg = 1
   MMControl1.Notify = False
   MMControl1.Wait = True
   MMControl1.Shareable = False
   MMControl1.DeviceType = "WaveAudio"
End Sub

Private Sub Form_Unload(Cancel As Integer)
    SUBIBAJA.MMControl1.Command = "Close"
End Sub

Private Sub imgEquipo_GotFocus(Index As Integer)
imgEquipo(Index).BorderStyle = 1
End Sub

Private Sub imgEquipo_KeyUp(Index As Integer, KeyCode As Integer, Shift As Integer)

If KeyCode = vbKeyUp Or KeyCode = vbKeyDown Then
    Dim NumEquipo As Single
    If Index = 0 Then NumEquipo = 1
    If Index = 1 Then NumEquipo = 2
    If Index = 2 Then NumEquipo = 3
    If Index = 3 Then NumEquipo = 4

    If Equipo(NumEquipo) < minimo Then
        MsgBox ("You Lose")
        If KeyCode = vbKeyUp Then
           DesplazarArriba Equipo(), NumEquipo
        End If
        GoTo ManejaError
    End If

    If Equipo(NumEquipo) > maximo Then
        MsgBox ("You Win")
        If KeyCode = vbKeyDown Then
            DesplazarAbajo Equipo(), NumEquipo
        End If
        GoTo ManejaError
    End If
    
'    If Equipo(NumEquipo) + 1 = 4 Then
'    tocar "prueba"
'    End If
    
    If KeyCode = vbKeyDown Then
        DesplazarAbajo Equipo(), NumEquipo
    End If
    If KeyCode = vbKeyUp Then
        DesplazarArriba Equipo(), NumEquipo
    End If
    
End If

Exit Sub
ManejaError:
End Sub

Private Sub imgEquipo_LostFocus(Index As Integer)
imgEquipo(Index).BorderStyle = 0
End Sub

'Private Sub imgEquipo_KeyPress(Index As Integer, KeyAscii As Integer)
'    Debug.Print Chr(KeyAscii)
'Dim NumEquipo As Single
'
'If Index = 0 Then NumEquipo = 1
'If Index = 1 Then NumEquipo = 2
'If Index = 2 Then NumEquipo = 3
'If Index = 3 Then NumEquipo = 4
'
'If Equipo(NumEquipo) > -4 Or Equipo(NumEquipo) < 4 Then
'    If KeyAscii = vbKeyUp Then
'        DesplazarArriba Equipo, NumEquipo
'    End If
'    If KeyAscii = vbKeyDown Then
'        DesplazarAbajo Equipo, NumEquipo
'    End If
'Else
'MsgBox ("Una de dos: o ya ganó, o ya tocó fondo")
'End If
'End Sub

Private Sub imgEquipo_Click(Index As Integer)

End Sub

