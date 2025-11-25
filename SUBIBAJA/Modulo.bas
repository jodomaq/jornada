Attribute VB_Name = "Modulo"

Public Sub DesplazarArriba(ByRef Team() As Double, i)
j = i - 1
Debug.Print Team(i)
Team(i) = Team(i) + 1

'Registra estado de los equipos
logear "Equipo: " & Str(i) & " / Nivel: " & Str(Team(i)) & " / Consecutivo: " & Str(NumPreg)
NumPreg = NumPreg + 1
logear "--------------------------" & Time & " " & Date
For x = 1 To 4
logear "Equipo: " & Str(x) & " Tiene: " & Str(Team(x)) & " puntos"
Next x
logear "--------------------------" & Time & " " & Date
logear "                          "

tocar "afirmativo"


Puntos Team(), i
Select Case Team(i)
Case 10
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.mas10
SUBIBAJA.ShapeROJO(j).Visible = False
SUBIBAJA.ShapeAZUL(j).Visible = True
SUBIBAJA.ShapeAZUL(j).Height = SUBIBAJA.cero - SUBIBAJA.mas10
SUBIBAJA.ShapeAZUL(j).Top = SUBIBAJA.mas10
Case 9
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.mas9 - SUBIBAJA.imgEquipo(j).Height
SUBIBAJA.ShapeROJO(j).Visible = False
SUBIBAJA.ShapeAZUL(j).Visible = True
SUBIBAJA.ShapeAZUL(j).Height = SUBIBAJA.cero - SUBIBAJA.mas9
SUBIBAJA.ShapeAZUL(j).Top = SUBIBAJA.mas9
Case 8
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.mas8 - SUBIBAJA.imgEquipo(j).Height
SUBIBAJA.ShapeROJO(j).Visible = False
SUBIBAJA.ShapeAZUL(j).Visible = True
SUBIBAJA.ShapeAZUL(j).Height = SUBIBAJA.cero - SUBIBAJA.mas8
SUBIBAJA.ShapeAZUL(j).Top = SUBIBAJA.mas8
Case 7
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.mas7 - SUBIBAJA.imgEquipo(j).Height
SUBIBAJA.ShapeROJO(j).Visible = False
SUBIBAJA.ShapeAZUL(j).Visible = True
SUBIBAJA.ShapeAZUL(j).Height = SUBIBAJA.cero - SUBIBAJA.mas7
SUBIBAJA.ShapeAZUL(j).Top = SUBIBAJA.mas7
Case 6
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.mas6 - SUBIBAJA.imgEquipo(j).Height
SUBIBAJA.ShapeROJO(j).Visible = False
SUBIBAJA.ShapeAZUL(j).Visible = True
SUBIBAJA.ShapeAZUL(j).Height = SUBIBAJA.cero - SUBIBAJA.mas6
SUBIBAJA.ShapeAZUL(j).Top = SUBIBAJA.mas6
Case 5
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.mas5 - SUBIBAJA.imgEquipo(j).Height
SUBIBAJA.ShapeROJO(j).Visible = False
SUBIBAJA.ShapeAZUL(j).Visible = True
SUBIBAJA.ShapeAZUL(j).Height = SUBIBAJA.cero - SUBIBAJA.mas5
SUBIBAJA.ShapeAZUL(j).Top = SUBIBAJA.mas5
Case 4
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.mas4 - SUBIBAJA.imgEquipo(j).Height
SUBIBAJA.ShapeROJO(j).Visible = False
SUBIBAJA.ShapeAZUL(j).Visible = True
SUBIBAJA.ShapeAZUL(j).Height = SUBIBAJA.cero - SUBIBAJA.mas4
SUBIBAJA.ShapeAZUL(j).Top = SUBIBAJA.mas4
Case 3
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.mas3 - SUBIBAJA.imgEquipo(j).Height
SUBIBAJA.ShapeROJO(j).Visible = False
SUBIBAJA.ShapeAZUL(j).Visible = True
SUBIBAJA.ShapeAZUL(j).Height = SUBIBAJA.cero - SUBIBAJA.mas3
SUBIBAJA.ShapeAZUL(j).Top = SUBIBAJA.mas3
Case 2
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.mas2 - SUBIBAJA.imgEquipo(j).Height
SUBIBAJA.ShapeROJO(j).Visible = False
SUBIBAJA.ShapeAZUL(j).Visible = True
SUBIBAJA.ShapeAZUL(j).Height = SUBIBAJA.cero - SUBIBAJA.mas2
SUBIBAJA.ShapeAZUL(j).Top = SUBIBAJA.mas2
Case 1
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.mas1 - SUBIBAJA.imgEquipo(j).Height
SUBIBAJA.ShapeROJO(j).Visible = False
SUBIBAJA.ShapeAZUL(j).Visible = True
SUBIBAJA.ShapeAZUL(j).Height = SUBIBAJA.cero - SUBIBAJA.mas1
SUBIBAJA.ShapeAZUL(j).Top = SUBIBAJA.mas1
Case 0
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.cero
SUBIBAJA.ShapeAZUL(j).Visible = False
SUBIBAJA.ShapeROJO(j).Visible = False
Case -1
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.menos1
SUBIBAJA.ShapeAZUL(j).Visible = False
SUBIBAJA.ShapeROJO(j).Visible = True
SUBIBAJA.ShapeROJO(j).Height = SUBIBAJA.menos1 - SUBIBAJA.cero
SUBIBAJA.ShapeROJO(j).Top = SUBIBAJA.cero
Case -2
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.menos2
SUBIBAJA.ShapeAZUL(j).Visible = False
SUBIBAJA.ShapeROJO(j).Visible = True
SUBIBAJA.ShapeROJO(j).Height = SUBIBAJA.menos2 - SUBIBAJA.cero
SUBIBAJA.ShapeROJO(j).Top = SUBIBAJA.cero
Case -3
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.menos3
SUBIBAJA.ShapeAZUL(j).Visible = False
SUBIBAJA.ShapeROJO(j).Visible = True
SUBIBAJA.ShapeROJO(j).Height = SUBIBAJA.menos3 - SUBIBAJA.cero
SUBIBAJA.ShapeROJO(j).Top = SUBIBAJA.cero
Case -4
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.menos4
SUBIBAJA.ShapeAZUL(j).Visible = False
SUBIBAJA.ShapeROJO(j).Visible = True
SUBIBAJA.ShapeROJO(j).Height = SUBIBAJA.menos4 - SUBIBAJA.cero
SUBIBAJA.ShapeROJO(j).Top = SUBIBAJA.cero
Case -5
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.menos5
SUBIBAJA.ShapeAZUL(j).Visible = False
SUBIBAJA.ShapeROJO(j).Visible = True
SUBIBAJA.ShapeROJO(j).Height = SUBIBAJA.menos5 - SUBIBAJA.cero
SUBIBAJA.ShapeROJO(j).Top = SUBIBAJA.cero
Case -6
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.menos6
SUBIBAJA.ShapeAZUL(j).Visible = False
SUBIBAJA.ShapeROJO(j).Visible = True
SUBIBAJA.ShapeROJO(j).Height = SUBIBAJA.menos6 - SUBIBAJA.cero
SUBIBAJA.ShapeROJO(j).Top = SUBIBAJA.cero
Case -7
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.menos7
SUBIBAJA.ShapeAZUL(j).Visible = False
SUBIBAJA.ShapeROJO(j).Visible = True
SUBIBAJA.ShapeROJO(j).Height = SUBIBAJA.menos7 - SUBIBAJA.cero
SUBIBAJA.ShapeROJO(j).Top = SUBIBAJA.cero
Case -8
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.menos8
SUBIBAJA.ShapeAZUL(j).Visible = False
SUBIBAJA.ShapeROJO(j).Visible = True
SUBIBAJA.ShapeROJO(j).Height = SUBIBAJA.menos8 - SUBIBAJA.cero
SUBIBAJA.ShapeROJO(j).Top = SUBIBAJA.cero
Case -9
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.menos9
SUBIBAJA.ShapeAZUL(j).Visible = False
SUBIBAJA.ShapeROJO(j).Visible = True
SUBIBAJA.ShapeROJO(j).Height = SUBIBAJA.menos9 - SUBIBAJA.cero
SUBIBAJA.ShapeROJO(j).Top = SUBIBAJA.cero
Case -10
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.menos10
SUBIBAJA.ShapeAZUL(j).Visible = False
SUBIBAJA.ShapeROJO(j).Visible = True
SUBIBAJA.ShapeROJO(j).Height = SUBIBAJA.menos10 - SUBIBAJA.cero
SUBIBAJA.ShapeROJO(j).Top = SUBIBAJA.cero
End Select
End Sub

Public Sub DesplazarAbajo(ByRef Team() As Double, i)
j = i - 1
Team(i) = Team(i) - 1

'Registra estado de los equipos
logear "Equipo: " & Str(i) & " / Nivel: " & Str(Team(i)) & " / Consecutivo: " & Str(NumPreg)
NumPreg = NumPreg + 1
logear "--------------------------" & Time & " " & Date
For x = 1 To 4
logear "Equipo: " & Str(x) & " Tiene: " & Str(Team(x)) & " puntos"
Next x
logear "--------------------------" & Time & " " & Date
logear "                          "

tocar "negativo"

Puntos Team(), i
Select Case Team(i)
Case 10
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.mas10
SUBIBAJA.ShapeROJO(j).Visible = False
SUBIBAJA.ShapeAZUL(j).Visible = True
SUBIBAJA.ShapeAZUL(j).Height = SUBIBAJA.cero - SUBIBAJA.mas10
SUBIBAJA.ShapeAZUL(j).Top = SUBIBAJA.mas10
Case 9
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.mas9 - SUBIBAJA.imgEquipo(j).Height
SUBIBAJA.ShapeROJO(j).Visible = False
SUBIBAJA.ShapeAZUL(j).Visible = True
SUBIBAJA.ShapeAZUL(j).Height = SUBIBAJA.cero - SUBIBAJA.mas9
SUBIBAJA.ShapeAZUL(j).Top = SUBIBAJA.mas9
Case 8
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.mas8 - SUBIBAJA.imgEquipo(j).Height
SUBIBAJA.ShapeROJO(j).Visible = False
SUBIBAJA.ShapeAZUL(j).Visible = True
SUBIBAJA.ShapeAZUL(j).Height = SUBIBAJA.cero - SUBIBAJA.mas8
SUBIBAJA.ShapeAZUL(j).Top = SUBIBAJA.mas8
Case 7
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.mas7 - SUBIBAJA.imgEquipo(j).Height
SUBIBAJA.ShapeROJO(j).Visible = False
SUBIBAJA.ShapeAZUL(j).Visible = True
SUBIBAJA.ShapeAZUL(j).Height = SUBIBAJA.cero - SUBIBAJA.mas7
SUBIBAJA.ShapeAZUL(j).Top = SUBIBAJA.mas7
Case 6
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.mas6 - SUBIBAJA.imgEquipo(j).Height
SUBIBAJA.ShapeROJO(j).Visible = False
SUBIBAJA.ShapeAZUL(j).Visible = True
SUBIBAJA.ShapeAZUL(j).Height = SUBIBAJA.cero - SUBIBAJA.mas6
SUBIBAJA.ShapeAZUL(j).Top = SUBIBAJA.mas6
Case 5
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.mas5 - SUBIBAJA.imgEquipo(j).Height
SUBIBAJA.ShapeROJO(j).Visible = False
SUBIBAJA.ShapeAZUL(j).Visible = True
SUBIBAJA.ShapeAZUL(j).Height = SUBIBAJA.cero - SUBIBAJA.mas5
SUBIBAJA.ShapeAZUL(j).Top = SUBIBAJA.mas5
Case 4
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.mas4 - SUBIBAJA.imgEquipo(j).Height
SUBIBAJA.ShapeROJO(j).Visible = False
SUBIBAJA.ShapeAZUL(j).Visible = True
SUBIBAJA.ShapeAZUL(j).Height = SUBIBAJA.cero - SUBIBAJA.mas4
SUBIBAJA.ShapeAZUL(j).Top = SUBIBAJA.mas4
Case 3
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.mas3 - SUBIBAJA.imgEquipo(j).Height
SUBIBAJA.ShapeROJO(j).Visible = False
SUBIBAJA.ShapeAZUL(j).Visible = True
SUBIBAJA.ShapeAZUL(j).Height = SUBIBAJA.cero - SUBIBAJA.mas3
SUBIBAJA.ShapeAZUL(j).Top = SUBIBAJA.mas3
Case 2
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.mas2 - SUBIBAJA.imgEquipo(j).Height
SUBIBAJA.ShapeROJO(j).Visible = False
SUBIBAJA.ShapeAZUL(j).Visible = True
SUBIBAJA.ShapeAZUL(j).Height = SUBIBAJA.cero - SUBIBAJA.mas2
SUBIBAJA.ShapeAZUL(j).Top = SUBIBAJA.mas2
Case 1
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.mas1 - SUBIBAJA.imgEquipo(j).Height
SUBIBAJA.ShapeROJO(j).Visible = False
SUBIBAJA.ShapeAZUL(j).Visible = True
SUBIBAJA.ShapeAZUL(j).Height = SUBIBAJA.cero - SUBIBAJA.mas1
SUBIBAJA.ShapeAZUL(j).Top = SUBIBAJA.mas1
Case 0
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.cero
SUBIBAJA.ShapeAZUL(j).Visible = False
SUBIBAJA.ShapeROJO(j).Visible = False
Case -1
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.menos1
SUBIBAJA.ShapeAZUL(j).Visible = False
SUBIBAJA.ShapeROJO(j).Visible = True
SUBIBAJA.ShapeROJO(j).Height = SUBIBAJA.menos1 - SUBIBAJA.cero
SUBIBAJA.ShapeROJO(j).Top = SUBIBAJA.cero
Case -2
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.menos2
SUBIBAJA.ShapeAZUL(j).Visible = False
SUBIBAJA.ShapeROJO(j).Visible = True
SUBIBAJA.ShapeROJO(j).Height = SUBIBAJA.menos2 - SUBIBAJA.cero
SUBIBAJA.ShapeROJO(j).Top = SUBIBAJA.cero
Case -3
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.menos3
SUBIBAJA.ShapeAZUL(j).Visible = False
SUBIBAJA.ShapeROJO(j).Visible = True
SUBIBAJA.ShapeROJO(j).Height = SUBIBAJA.menos3 - SUBIBAJA.cero
SUBIBAJA.ShapeROJO(j).Top = SUBIBAJA.cero
Case -4
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.menos4
SUBIBAJA.ShapeAZUL(j).Visible = False
SUBIBAJA.ShapeROJO(j).Visible = True
SUBIBAJA.ShapeROJO(j).Height = SUBIBAJA.menos4 - SUBIBAJA.cero
SUBIBAJA.ShapeROJO(j).Top = SUBIBAJA.cero
Case -5
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.menos5
SUBIBAJA.ShapeAZUL(j).Visible = False
SUBIBAJA.ShapeROJO(j).Visible = True
SUBIBAJA.ShapeROJO(j).Height = SUBIBAJA.menos5 - SUBIBAJA.cero
SUBIBAJA.ShapeROJO(j).Top = SUBIBAJA.cero
Case -6
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.menos6
SUBIBAJA.ShapeAZUL(j).Visible = False
SUBIBAJA.ShapeROJO(j).Visible = True
SUBIBAJA.ShapeROJO(j).Height = SUBIBAJA.menos6 - SUBIBAJA.cero
SUBIBAJA.ShapeROJO(j).Top = SUBIBAJA.cero
Case -7
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.menos7
SUBIBAJA.ShapeAZUL(j).Visible = False
SUBIBAJA.ShapeROJO(j).Visible = True
SUBIBAJA.ShapeROJO(j).Height = SUBIBAJA.menos7 - SUBIBAJA.cero
SUBIBAJA.ShapeROJO(j).Top = SUBIBAJA.cero
Case -8
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.menos8
SUBIBAJA.ShapeAZUL(j).Visible = False
SUBIBAJA.ShapeROJO(j).Visible = True
SUBIBAJA.ShapeROJO(j).Height = SUBIBAJA.menos8 - SUBIBAJA.cero
SUBIBAJA.ShapeROJO(j).Top = SUBIBAJA.cero
Case -9
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.menos9
SUBIBAJA.ShapeAZUL(j).Visible = False
SUBIBAJA.ShapeROJO(j).Visible = True
SUBIBAJA.ShapeROJO(j).Height = SUBIBAJA.menos9 - SUBIBAJA.cero
SUBIBAJA.ShapeROJO(j).Top = SUBIBAJA.cero
Case -10
SUBIBAJA.imgEquipo(j).Top = SUBIBAJA.menos10
SUBIBAJA.ShapeAZUL(j).Visible = False
SUBIBAJA.ShapeROJO(j).Visible = True
SUBIBAJA.ShapeROJO(j).Height = SUBIBAJA.menos10 - SUBIBAJA.cero
SUBIBAJA.ShapeROJO(j).Top = SUBIBAJA.cero
End Select
End Sub


Public Sub Puntos(ByRef Team() As Double, i)
j = i - 1
Select Case Team(i)
Case 10
SUBIBAJA.lblEquipo(j).Caption = "100 puntos"
Case 9
SUBIBAJA.lblEquipo(j).Caption = "90 puntos"
Case 8
SUBIBAJA.lblEquipo(j).Caption = "80 puntos"
Case 7
SUBIBAJA.lblEquipo(j).Caption = "70 puntos"
Case 6
SUBIBAJA.lblEquipo(j).Caption = "60 puntos"
Case 5
SUBIBAJA.lblEquipo(j).Caption = "50 puntos"
Case 4
SUBIBAJA.lblEquipo(j).Caption = "40 puntos"
Case 3
SUBIBAJA.lblEquipo(j).Caption = "30 puntos"
Case 2
SUBIBAJA.lblEquipo(j).Caption = "20 puntos"
Case 1
SUBIBAJA.lblEquipo(j).Caption = "10 puntos"
Case 0
SUBIBAJA.lblEquipo(j).Caption = "0 puntos"
Case -1
SUBIBAJA.lblEquipo(j).Caption = "-10 puntos"
Case -2
SUBIBAJA.lblEquipo(j).Caption = "-20 puntos"
Case -3
SUBIBAJA.lblEquipo(j).Caption = "-30 puntos"
Case -4
SUBIBAJA.lblEquipo(j).Caption = "-40 puntos"
Case -5
SUBIBAJA.lblEquipo(j).Caption = "-50 puntos"
Case -6
SUBIBAJA.lblEquipo(j).Caption = "-60 puntos"
Case -7
SUBIBAJA.lblEquipo(j).Caption = "-70 puntos"
Case -8
SUBIBAJA.lblEquipo(j).Caption = "-80 puntos"
Case -9
SUBIBAJA.lblEquipo(j).Caption = "-90 puntos"
Case -10
SUBIBAJA.lblEquipo(j).Caption = "-100 puntos"
End Select
End Sub

Public Sub logear(Cadena As String)
    Set fso = CreateObject("Scripting.FileSystemObject")
    Set txtfile = fso.OpenTextFile("c:\SUBIBAJA\log.txt", ForAppending, TristateFalse)
    txtfile.WriteLine (Cadena)
    txtfile.Close
End Sub

Public Sub tocar(Sonido As String)
   SUBIBAJA.MMControl1.Command = "Close"
   SUBIBAJA.MMControl1.FileName = "c:\SUBIBAJA\" & Sonido & ".wav"
   SUBIBAJA.MMControl1.Command = "Open"
   SUBIBAJA.MMControl1.Command = "Play"
End Sub

