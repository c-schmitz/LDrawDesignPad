{These sources are copyright (C) 2003-2026 the LDDP project contributors.

This source is free software; you can redistribute it and/or
modify it under the terms of the GNU General Public License
as published by the Free Software Foundation; either version 2
of the License, or (at your option) any later version.

This source is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
GNU General Public License for more details.

You should have received a copy of the GNU General Public License
along with this program; if not, write to the Free Software
Foundation, Inc., 59 Temple Place - Suite 330, Boston, MA  02111-1307, USA.

-------------------------------------------------------------------------------}
{ The LDDP editor control: SynEdit plus the LDraw specific editing functions.

  Line numbers taken and returned by the methods of this class are zero based,
  like the index of the Lines property. }
unit LDDPEditor;

{$mode delphi}

interface

uses
  SysUtils, Classes, Controls, Graphics, SynEdit, SynEditTypes,
  SynHighlighterLDraw, DATBase, DATModel, lddpoptions;

type
  TLDDPGridSetting = (gsCoarse, gsMedium, gsFine, gsCustom);

  TLDDPEditor = class(TSynEdit)
  private
    FLDDPOptions: TLDDPOptions;
    FGridSetting: TLDDPGridSetting;
    FDATModel: TDATModel;

    procedure SetGridSetting(const Value: TLDDPGridSetting);
    function GetSelLength: Integer;
    function GetSelectionStart: Integer;
    function GetSelectionEnd: Integer;
    procedure SetSelectionStart(const Value: Integer);
    procedure SetSelectionEnd(const Value: Integer);
    function CreateWorkModel: TDATModel;

  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure ExpandSelection(out startln, endln: Integer);
    procedure SelectLine(Line: Integer);
    procedure SelectLines(StartLine, EndLine: Integer);
    procedure ReplaceLine(Line: Integer; const NewText: string);
    procedure InsertLine(Line: Integer; const NewText: string);
    procedure MirrorSelection(axis: TDATAxis);
    procedure AutoRound;
    procedure SetLineColor(line, color: Integer);
    function GetLineColor(line: Integer): Integer;
    procedure RotateSelection(w, x, y, z: Extended);
    procedure TranslateSelection(x, y, z: Extended);
    procedure ReverseWinding;
    function GridX: Double;
    function GridY: Double;
    function GridZ: Double;
    function GridAngle: Double;
    procedure GridRotateX(Negative: Boolean = False);
    procedure GridRotateY(Negative: Boolean = False);
    procedure GridRotateZ(Negative: Boolean = False);
    procedure GridMoveX(Negative: Boolean = False);
    procedure GridMoveY(Negative: Boolean = False);
    procedure GridMoveZ(Negative: Boolean = False);
    procedure SnapToGrid;
    procedure IndentSelection;
    procedure UnindentSelection;
    procedure CommentSelection;
    procedure UncommentSelection;
    procedure SetEditorOptions;
    procedure SetEditorStyles;
    procedure LoadFromFile(const FileName: string);
    procedure SaveToFile(const FileName: string);
    procedure SetSavePoint;

    // Zero based character positions of the selection
    property SelectionStart: Integer read GetSelectionStart write SetSelectionStart;
    property SelectionEnd: Integer read GetSelectionEnd write SetSelectionEnd;
    property SelLength: Integer read GetSelLength;

    // The options are shared with the main form, which owns them
    property LDDPOptions: TLDDPOptions read FLDDPOptions write FLDDPOptions;
    property GridSetting: TLDDPGridSetting read FGridSetting write SetGridSetting;
  end;

// Write the LDraw file with the line endings the LDraw file format asks for
procedure SaveLDrawFile(Lines: TStrings; const FileName: string);

// Set the colours and font styles of the highlighter from the editor options
procedure ApplyEditorStyles(Highlighter: TSynLDrawSyn; Options: TLDDPOptions);

implementation

uses
  DATUtils;

procedure SaveLDrawFile(Lines: TStrings; const FileName: string);
var
  Output: TStringList;

begin
  Output := TStringList.Create;
  try
    // Going through Text splits entries that hold more than one line
    Output.Text := Lines.Text;
    Output.TextLineBreakStyle := tlbsCRLF;
    Output.SaveToFile(FileName);
  finally
    Output.Free;
  end;
end;

procedure ApplyEditorStyles(Highlighter: TSynLDrawSyn; Options: TLDDPOptions);
var
  i: Integer;
  Styles: TStringList;
  FontStyle: TFontStyles;

begin
  if not Assigned(Highlighter) or not Assigned(Options) then
    Exit;

  Styles := TStringList.Create;
  try
    for i := LDRAW_STYLE_FIRST to LDRAW_STYLE_LAST do
      if i < Options.EditorStyles.Count then
      begin
        Styles.CommaText := Options.EditorStyles[i];
        if Styles.Count < 7 then
          Continue;
        FontStyle := [];
        if StrToBoolDef(Styles[4], False) then
          Include(FontStyle, fsBold);
        if StrToBoolDef(Styles[5], False) then
          Include(FontStyle, fsItalic);
        if StrToBoolDef(Styles[6], False) then
          Include(FontStyle, fsUnderline);
        with Highlighter.Styles[i] do
        begin
          Foreground := TColor(StrToIntDef(Styles[2], clBlack));
          Background := TColor(StrToIntDef(Styles[3], clWhite));
          Style := FontStyle;
        end;
      end;
  finally
    Styles.Free;
  end;
end;

constructor TLDDPEditor.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FDATModel := TDATModel.Create;
  FGridSetting := gsCoarse;
  // LDraw lines are not indented and may end in significant blanks
  Options := Options - [eoAutoIndent, eoTrimTrailingSpaces, eoSmartTabs] +
             [eoTabsToSpaces];
  TabWidth := 1;
  BlockIndent := 1;
  RightEdge := -1;
end;

destructor TLDDPEditor.Destroy;
begin
  FDATModel.Free;
  inherited;
end;

function TLDDPEditor.CreateWorkModel: TDATModel;
// The model the editing functions work on
begin
  if LDDPOptions.OnlyRoundDuringAutoRound then
    Result := TDATModel.Create
  else
    Result := CreateDATModel(LDDPOptions.PositionDecAcc, LDDPOptions.RotationDecAcc);
end;

procedure TLDDPEditor.SelectLine(Line: Integer);
begin
  SelectLines(Line, Line);
end;

procedure TLDDPEditor.SelectLines(StartLine, EndLine: Integer);
var
  BlockStart, BlockStop: TPoint;

begin
  if Lines.Count = 0 then
    Exit;
  if EndLine > Lines.Count - 1 then
    EndLine := Lines.Count - 1;
  if StartLine > EndLine then
    StartLine := EndLine;
  if StartLine < 0 then
    StartLine := 0;

  BlockStart := Point(1, StartLine + 1);
  BlockStop := Point(Length(Lines[EndLine]) + 1, EndLine + 1);
  // The caret goes first: moving it afterwards would drop the selection
  LogicalCaretXY := BlockStop;
  BlockBegin := BlockStart;
  BlockEnd := BlockStop;
end;

procedure TLDDPEditor.ExpandSelection(out startln, endln: Integer);
{-------
Description: If the selected text begins and/or ends in the middle of a line
ExpandSelection will move the beginning of the selected text to the beginning of
the line and the end of the selected text to the end of the line
--------}
var
  startline, endline: Integer;

begin
  if SelAvail then
  begin
    startline := BlockBegin.Y - 1;
    endline := BlockEnd.Y - 1;
    // A selection that ends before the first character of a line does not
    // include that line
    if (BlockEnd.X <= 1) and (endline > startline) then
      Dec(endline);
  end
  else
  begin
    startline := CaretY - 1;
    endline := startline;
  end;

  SelectLines(startline, endline);

  startln := startline;
  endln := endline;
end;

procedure TLDDPEditor.ReplaceLine(Line: Integer; const NewText: string);
// Replace the text of a line in a way the user can undo
begin
  if (Line >= 0) and (Line < Lines.Count) then
    TextBetweenPoints[Point(1, Line + 1),
                      Point(Length(Lines[Line]) + 1, Line + 1)] := NewText;
end;

procedure TLDDPEditor.InsertLine(Line: Integer; const NewText: string);
// Insert a new line before the given line in a way the user can undo
var
  LastLine: Integer;

begin
  if Line < 0 then
    Line := 0;
  if Line < Lines.Count then
    TextBetweenPoints[Point(1, Line + 1), Point(1, Line + 1)] := NewText + LineEnding
  else if Lines.Count = 0 then
    TextBetweenPoints[Point(1, 1), Point(1, 1)] := NewText
  else
  begin
    LastLine := Lines.Count - 1;
    TextBetweenPoints[Point(Length(Lines[LastLine]) + 1, LastLine + 1),
                      Point(Length(Lines[LastLine]) + 1, LastLine + 1)] := LineEnding + NewText;
  end;
end;

procedure TLDDPEditor.CommentSelection;
var
  i, startline, endline: integer;

begin
  //Expand Selection block
  ExpandSelection(startline, endline);

  FDATModel.ModelText := SelText;

  for i := 0 to FDATModel.Count - 1 do
    FDATModel.CommentLine(i);

  SelText := FDATModel.ModelText;
  SelectLines(startline, endline);
end;

procedure TLDDPEditor.MirrorSelection(axis: TDATAxis);

var
  DModel: TDATModel;
  i, startline, endline: integer;

begin
  ExpandSelection(startline, endline);

  DModel := CreateWorkModel;
  try
    DModel.ModelText := SelText;

    for i := 0 to DModel.Count - 1 do
      if DModel[i] is TDATElement then
        (DModel[i] as TDATElement).Mirror(axis);

    SelText := DModel.ModelText;
    SelectLines(startline, endline);
  finally
    DModel.Free;
  end;
end;

procedure TLDDPEditor.ReverseWinding;
var
  startline, endline, i : Integer;
  DModel: TDATModel;

begin
  DModel := CreateWorkModel;
  try
    ExpandSelection(startline, endline);

    if SelLength <> 0 then
    begin
      DModel.ModelText := SelText;

      for i := 0 to DModel.Count-1 do
        if DModel[i] is TDATPolygon then
          (DModel[i] as TDATPolygon).ReverseWinding;

      SelText := DModel.ModelText;

      SelectLines(startline, endline);
    end;
  finally
    DModel.Free;
  end;
end;

procedure TLDDPEditor.RotateSelection(w, x, y, z: Extended);
var
  DModel: TDATModel;
  startline,endline: Integer;

begin
  ExpandSelection(startline, endline);

  DModel := CreateWorkModel;
  try
    DModel.ModelText := SelText;

    DModel.Rotate(w, x, y, z);

    SelText := DModel.ModelText;
    SelectLines(startline, endline);
  finally
    DModel.Free;
  end;
end;

procedure TLDDPEditor.AutoRound;
var
  DModel: TDATModel;
  startline,endline: Integer;

begin
  ExpandSelection(startline,endline);
  DModel := CreateDATModel(FLDDPOptions.PositionDecAcc, FLDDPOptions.RotationDecAcc);
  try
    DModel.ModelText := SelText;
    SelText := DModel.ModelText;
    SelectLines(startline, endline);
  finally
    DModel.Free;
  end;
end;

procedure TLDDPEditor.SetEditorOptions;
begin
  SetEditorStyles;
end;

procedure TLDDPEditor.SetEditorStyles;
// SynEdit draws all text with one font, so the font and the size of the
// default style are used for the whole editor. Colours and font styles are
// set per style, on the highlighter.
var
  Styles: TStringList;

begin
  if not Assigned(LDDPOptions) or (LDDPOptions.EditorStyles.Count = 0) then
    Exit;

  Styles := TStringList.Create;
  try
    Styles.CommaText := LDDPOptions.EditorStyles[0];
    if Styles.Count >= 4 then
    begin
      Font.Name := Styles[0];
      Font.Size := StrToIntDef(Styles[1], 10);
      Font.Color := TColor(StrToIntDef(Styles[2], clBlack));
      Color := TColor(StrToIntDef(Styles[3], clWhite));
    end;
  finally
    Styles.Free;
  end;

  if Highlighter is TSynLDrawSyn then
    ApplyEditorStyles(Highlighter as TSynLDrawSyn, LDDPOptions);
  Invalidate;
end;

procedure TLDDPEditor.LoadFromFile(const FileName: string);
begin
  Lines.LoadFromFile(FileName);
  ClearUndo;
  SetSavePoint;
end;

procedure TLDDPEditor.SaveToFile(const FileName: string);
begin
  SaveLDrawFile(Lines, FileName);
end;

procedure TLDDPEditor.SetSavePoint;
begin
  MarkTextAsSaved;
  Modified := False;
end;

procedure TLDDPEditor.SetGridSetting(const Value: TLDDPGridSetting);
begin
  FGridSetting := Value;
end;

procedure TLDDPEditor.SetLineColor(line, color: Integer);

var
  DLine: TDATType;

begin
  if color >= 0 then
  begin
    DLine := StrToDAT(Lines[line]);
    if DLine is TDATElement then
    begin
      (DLine as TDATElement).Color := color;
      (DLine as TDATElement).PositionDecimalPlaces := FLDDPOptions.PositionDecAcc;
      (DLine as TDATElement).RotationDecimalPlaces := FLDDPOptions.RotationDecAcc;
      ReplaceLine(line, (DLine as TDATElement).DATString);
    end;
    DLine.Free;
  end;
end;

procedure TLDDPEditor.SnapToGrid;

var
  DModel: TDATModel;
  i, startline, endline: integer;
  diffx, diffy, diffz: Double;

begin
  ExpandSelection(startline, endline);

  DModel := CreateDATModel(FLDDPOptions.PositionDecAcc, FLDDPOptions.RotationDecAcc);
  try
    DModel.ModelText := SelText;

    for i := 0 to DModel.Count - 1 do
      if DModel[i] is TDATElement then
      begin
        diffx := 0;
        diffy := 0;
        diffz := 0;
        if DModel[i] is TDATGeometric then
          with DModel[i] as TDATGeometric do
          begin
            diffx := MaxX  - Trunc(MaxX / GridX) * GridX;
            diffy := MaxY  - Trunc(MaxY / GridY) * GridY;
            diffz := MaxZ  - Trunc(MaxZ / GridZ) * GridZ;
          end
        else if DModel[i] is TDATSubPart then
          with DModel[i] as TDATSubPart do
          begin
            diffx := X  - Trunc(X / GridX) * GridX;
            diffy := Y  - Trunc(Y / GridY) * GridY;
            diffz := Z  - Trunc(Z / GridZ) * GridZ;
          end;
        if diffx >= (GridX / 2) then
          diffx := GridX - diffx
        else
          diffx := -diffx;
        if diffy >= (GridY / 2) then
          diffy := GridY - diffy
        else
          diffy := -diffy;
        if diffz >= (GridZ / 2) then
          diffz := GridZ - diffz
        else
          diffz := -diffz;
        (DModel[i] as TDATElement).Translate(diffx, diffy, diffz);
      end;

    SelText := DModel.ModelText;
    SelectLines(startline, endline);
  finally
    DModel.Free;
  end;
end;

procedure TLDDPEditor.TranslateSelection(x, y, z: Extended);
var
  DModel: TDATModel;
  startline,endline: Integer;

begin
  ExpandSelection(startline, endline);

  DModel := CreateWorkModel;
  try
    DModel.ModelText := SelText;

    DModel.Translate(x, y, z);

    SelText := DModel.ModelText;
    SelectLines(startline, endline);
  finally
    DModel.Free;
  end;
end;

procedure TLDDPEditor.UncommentSelection;
var
  i, startline, endline: integer;

begin
  //Expand Selection block
  ExpandSelection(startline, endline);

  FDATModel.ModelText := SelText;

  for i := 0 to FDATModel.Count - 1 do
    FDATModel.UncommentLine(i);

  SelText := FDATModel.ModelText;
  SelectLines(startline, endline);
end;

procedure TLDDPEditor.UnindentSelection;
var
  startline, endline, i: Integer;

begin
  ExpandSelection(startline, endline);
  BeginUndoBlock;
  try
    for i := startline to endline do
      if (Lines[i] <> '') and (Lines[i][1] = ' ') then
        ReplaceLine(i, Copy(Lines[i], 2, MaxInt));
  finally
    EndUndoBlock;
  end;
  SelectLines(startline, endline);
end;

function TLDDPEditor.GetLineColor(line: Integer): Integer;

var
  DLine: TDATType;

begin
  DLine := StrToDAT(Lines[line]);
  if DLine is TDATElement then
    Result := (DLine as TDATElement).Color
  else
    Result := -1;
  DLine.Free;
end;

function TLDDPEditor.GetSelLength: Integer;
begin
  Result := SelEnd - SelStart;
end;

function TLDDPEditor.GetSelectionStart: Integer;
begin
  Result := SelStart - 1;
end;

function TLDDPEditor.GetSelectionEnd: Integer;
begin
  Result := SelEnd - 1;
end;

procedure TLDDPEditor.SetSelectionStart(const Value: Integer);
begin
  SelStart := Value + 1;
end;

procedure TLDDPEditor.SetSelectionEnd(const Value: Integer);
begin
  SelEnd := Value + 1;
end;

function TLDDPEditor.GridAngle: Double;
begin
  case GridSetting of
    gsCoarse: Result := LDDPOptions.GridCoarseAngle;
    gsMedium: Result := LDDPOptions.GridMedAngle;
    gsFine: Result := LDDPOptions.GridFineAngle;
    gsCustom: Result := LDDPOptions.GridCustomAngle;
    else Result := 90;
  end;
end;

procedure TLDDPEditor.GridMoveX(Negative: Boolean = False);
begin
  if not Negative then
    TranslateSelection(GridX, 0, 0)
  else
    TranslateSelection(-GridX, 0, 0)
end;

procedure TLDDPEditor.GridMoveY(Negative: Boolean = False);
begin
  if not Negative then
    TranslateSelection(0, GridY, 0)
  else
    TranslateSelection(0, -GridY, 0)
end;

procedure TLDDPEditor.GridMoveZ(Negative: Boolean = False);
begin
  if not Negative then
    TranslateSelection(0, 0, GridZ)
  else
    TranslateSelection(0, 0, -GridZ)
end;

procedure TLDDPEditor.GridRotateX(Negative: Boolean = False);
begin
  if not Negative then
    RotateSelection(GridAngle, 1, 0, 0)
  else
    RotateSelection(GridAngle, -1, 0, 0)
end;

procedure TLDDPEditor.GridRotateY(Negative: Boolean = False);
begin
  if not Negative then
    RotateSelection(GridAngle, 0, 1, 0)
  else
    RotateSelection(GridAngle, 0, -1, 0)
end;

procedure TLDDPEditor.GridRotateZ(Negative: Boolean = False);
begin
  if not Negative then
    RotateSelection(GridAngle, 0, 0, 1)
  else
    RotateSelection(GridAngle, 0, 0, -1)
end;

function TLDDPEditor.GridX: Double;
begin
  case GridSetting of
    gsCoarse: Result := LDDPOptions.GridCoarseX;
    gsMedium: Result := LDDPOptions.GridMedX;
    gsFine: Result := LDDPOptions.GridFineX;
    gsCustom: Result := LDDPOptions.GridCustomX;
    else Result := 10;
  end;
end;

function TLDDPEditor.GridY: Double;
begin
  case GridSetting of
    gsCoarse: Result := LDDPOptions.GridCoarseY;
    gsMedium: Result := LDDPOptions.GridMedY;
    gsFine: Result := LDDPOptions.GridFineY;
    gsCustom: Result := LDDPOptions.GridCustomY;
    else Result := 10;
  end;
end;

function TLDDPEditor.GridZ: Double;
begin
  case GridSetting of
    gsCoarse: Result := LDDPOptions.GridCoarseZ;
    gsMedium: Result := LDDPOptions.GridMedZ;
    gsFine: Result := LDDPOptions.GridFineZ;
    gsCustom: Result := LDDPOptions.GridCustomZ;
    else Result := 10;
  end;
end;

procedure TLDDPEditor.IndentSelection;
var
  startline, endline, i: Integer;

begin
  ExpandSelection(startline, endline);
  BeginUndoBlock;
  try
    for i := startline to endline do
      ReplaceLine(i, ' ' + Lines[i]);
  finally
    EndUndoBlock;
  end;
  SelectLines(startline, endline);
end;

end.
