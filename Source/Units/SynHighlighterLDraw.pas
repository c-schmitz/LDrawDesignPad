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
{ LDraw highlighter for SynEdit.

  This is a port of the Scintilla lexer LDDP used before (LexLDraw.cxx). It
  produces the same nineteen styles, numbered the same way, so that the editor
  styles stored in the options keep their meaning. }
unit SynHighlighterLDraw;

{$mode delphi}

interface

uses
  Classes, SysUtils, Graphics, SynEditHighlighter;

const
  // Style numbers. These match the SCE_LDRAW_* constants of the Scintilla lexer
  LDRAW_STYLE_DEFAULT = 0;
  LDRAW_STYLE_COMMENT = 1;
  LDRAW_STYLE_SUBFILE = 2;
  LDRAW_STYLE_LINE = 3;
  LDRAW_STYLE_TRIANGLE = 4;
  LDRAW_STYLE_QUAD = 5;
  LDRAW_STYLE_OPLINE = 6;
  LDRAW_STYLE_COLOR = 7;
  LDRAW_STYLE_POSITION = 8;
  LDRAW_STYLE_TRIPLE1 = 9;
  LDRAW_STYLE_TRIPLE2 = 10;
  LDRAW_STYLE_TRIPLE3 = 11;
  LDRAW_STYLE_TRIPLE4 = 12;
  LDRAW_STYLE_MATRIX1 = 13;
  LDRAW_STYLE_MATRIX2 = 14;
  LDRAW_STYLE_MATRIX3 = 15;
  LDRAW_STYLE_OFFICIAL_FILENAME = 16;
  LDRAW_STYLE_UNOFFICIAL_FILENAME = 17;
  LDRAW_STYLE_META = 18;

  LDRAW_STYLE_FIRST = LDRAW_STYLE_DEFAULT;
  LDRAW_STYLE_LAST = LDRAW_STYLE_META;

  LDrawStyleNames: array[LDRAW_STYLE_FIRST..LDRAW_STYLE_LAST] of string = (
    'Default', 'Comment', 'Subfile', 'Line', 'Triangle', 'Quad',
    'Optional Line', 'Color', 'Position', 'Triple 1', 'Triple 2', 'Triple 3',
    'Triple 4', 'Matrix 1', 'Matrix 2', 'Matrix 3', 'Official File',
    'Unofficial File', 'Meta Command');

type
  TSynLDrawSyn = class(TSynCustomHighlighter)
  private
    FLine: string;
    FLineLen: Integer;
    FTokenPos: Integer;   // 1-based start of the current token
    FTokenEnd: Integer;   // 1-based position after the current token
    FTokenStyle: Integer;
    FLineType: Char;
    FArgNumber: Integer;
    FStyles: array[LDRAW_STYLE_FIRST..LDRAW_STYLE_LAST] of TSynHighlighterAttributes;
    FOfficialFiles: TStringList;
    FMetaCommands: TStringList;
    function GetStyle(Index: Integer): TSynHighlighterAttributes;
    function StyleForArgument(const Word: string): Integer;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    class function GetLanguageName: string; override;

    procedure SetLine(const NewValue: string; LineNumber: Integer); override;
    procedure Next; override;
    function GetEol: Boolean; override;
    function GetToken: string; override;
    procedure GetTokenEx(out TokenStart: PChar; out TokenLength: Integer); override;
    function GetTokenAttribute: TSynHighlighterAttributes; override;
    function GetTokenKind: Integer; override;
    function GetTokenPos: Integer; override;
    function GetDefaultAttribute(Index: Integer): TSynHighlighterAttributes; override;

    // Names of the official library files, lower case, one per line
    procedure SetOfficialFiles(Files: TStrings);
    // Meta commands that get their own style, separated by spaces
    procedure SetMetaCommands(const Commands: string);

    property Styles[Index: Integer]: TSynHighlighterAttributes read GetStyle;
  end;

implementation

function IsLDrawWhiteSpace(c: Char): Boolean; inline;
begin
  Result := (c = ' ') or (c = #9);
end;

constructor TSynLDrawSyn.Create(AOwner: TComponent);
var
  i: Integer;

begin
  inherited Create(AOwner);

  FOfficialFiles := TStringList.Create;
  FOfficialFiles.CaseSensitive := True;
  FOfficialFiles.Sorted := True;
  FOfficialFiles.Duplicates := dupIgnore;

  FMetaCommands := TStringList.Create;
  FMetaCommands.CaseSensitive := True;
  FMetaCommands.Sorted := True;
  FMetaCommands.Duplicates := dupIgnore;

  for i := LDRAW_STYLE_FIRST to LDRAW_STYLE_LAST do
  begin
    FStyles[i] := TSynHighlighterAttributes.Create(LDrawStyleNames[i],
                                                   'LDraw' + IntToStr(i));
    AddAttribute(FStyles[i]);
  end;
  SetAttributesOnChange(DefHighlightChange);
end;

destructor TSynLDrawSyn.Destroy;
begin
  FOfficialFiles.Free;
  FMetaCommands.Free;
  inherited Destroy;
end;

class function TSynLDrawSyn.GetLanguageName: string;
begin
  Result := 'LDraw';
end;

function TSynLDrawSyn.GetStyle(Index: Integer): TSynHighlighterAttributes;
begin
  if (Index >= LDRAW_STYLE_FIRST) and (Index <= LDRAW_STYLE_LAST) then
    Result := FStyles[Index]
  else
    Result := FStyles[LDRAW_STYLE_DEFAULT];
end;

procedure TSynLDrawSyn.SetOfficialFiles(Files: TStrings);
begin
  FOfficialFiles.Sorted := False;
  FOfficialFiles.Assign(Files);
  FOfficialFiles.Sorted := True;
  DefHighlightChange(Self);
end;

procedure TSynLDrawSyn.SetMetaCommands(const Commands: string);
var
  Words: TStringList;

begin
  Words := TStringList.Create;
  try
    Words.Delimiter := ' ';
    Words.StrictDelimiter := True;
    Words.DelimitedText := Trim(Commands);
    FMetaCommands.Clear;
    FMetaCommands.AddStrings(Words);
  finally
    Words.Free;
  end;
  DefHighlightChange(Self);
end;

procedure TSynLDrawSyn.SetLine(const NewValue: string; LineNumber: Integer);
begin
  inherited SetLine(NewValue, LineNumber);
  FLine := NewValue;
  FLineLen := Length(FLine);
  FTokenEnd := 1;
  FLineType := ' ';
  FArgNumber := 0;
  Next;
end;

function TSynLDrawSyn.StyleForArgument(const Word: string): Integer;
// Decide the style of an argument from the line type and its position on the line
var
  Idx: Integer;

begin
  Result := LDRAW_STYLE_DEFAULT;

  if FArgNumber = 1 then
  begin
    if (Length(Word) = 1) and (Word[1] in ['0'..'5']) then
    begin
      FLineType := Word[1];
      case FLineType of
        '0': Result := LDRAW_STYLE_COMMENT;
        '1': Result := LDRAW_STYLE_SUBFILE;
        '2': Result := LDRAW_STYLE_LINE;
        '3': Result := LDRAW_STYLE_TRIANGLE;
        '4': Result := LDRAW_STYLE_QUAD;
        '5': Result := LDRAW_STYLE_OPLINE;
      end;
    end;
    Exit;
  end;

  case FLineType of
    '0':
      if FMetaCommands.Find(Word, Idx) then
        Result := LDRAW_STYLE_META
      else
        Result := LDRAW_STYLE_COMMENT;
    '1'..'5':
      case FArgNumber of
        2: Result := LDRAW_STYLE_COLOR;
        3..5:
          if FLineType = '1' then
            Result := LDRAW_STYLE_POSITION
          else
            Result := LDRAW_STYLE_TRIPLE1;
        6..8:
          if FLineType = '1' then
            Result := LDRAW_STYLE_MATRIX1
          else
            Result := LDRAW_STYLE_TRIPLE2;
        9..11:
          if FLineType = '1' then
            Result := LDRAW_STYLE_MATRIX2
          else if FLineType >= '3' then
            Result := LDRAW_STYLE_TRIPLE3;
        12..14:
          if FLineType = '1' then
            Result := LDRAW_STYLE_MATRIX3
          else if FLineType >= '4' then
            Result := LDRAW_STYLE_TRIPLE4;
        else
          if FLineType = '1' then
          begin
            if FOfficialFiles.Find(StringReplace(LowerCase(Word), '/', '\', [rfReplaceAll]), Idx) then
              Result := LDRAW_STYLE_OFFICIAL_FILENAME
            else
              Result := LDRAW_STYLE_UNOFFICIAL_FILENAME;
          end;
      end;
  end;
end;

procedure TSynLDrawSyn.Next;
begin
  FTokenPos := FTokenEnd;
  if FTokenPos > FLineLen then
    Exit;

  if IsLDrawWhiteSpace(FLine[FTokenEnd]) then
  begin
    while (FTokenEnd <= FLineLen) and IsLDrawWhiteSpace(FLine[FTokenEnd]) do
      Inc(FTokenEnd);
    // Inside a comment the whole rest of the line is a comment
    if FLineType = '0' then
      FTokenStyle := LDRAW_STYLE_COMMENT
    else
      FTokenStyle := LDRAW_STYLE_DEFAULT;
  end
  else
  begin
    Inc(FArgNumber);
    if (FLineType = '1') and (FArgNumber >= 15) then
      // The file name is the rest of the line. It may contain spaces
      FTokenEnd := Length(TrimRight(FLine)) + 1
    else
      while (FTokenEnd <= FLineLen) and not IsLDrawWhiteSpace(FLine[FTokenEnd]) do
        Inc(FTokenEnd);
    FTokenStyle := StyleForArgument(Copy(FLine, FTokenPos, FTokenEnd - FTokenPos));
  end;
end;

function TSynLDrawSyn.GetEol: Boolean;
begin
  Result := FTokenPos > FLineLen;
end;

function TSynLDrawSyn.GetToken: string;
begin
  Result := Copy(FLine, FTokenPos, FTokenEnd - FTokenPos);
end;

procedure TSynLDrawSyn.GetTokenEx(out TokenStart: PChar; out TokenLength: Integer);
begin
  TokenLength := FTokenEnd - FTokenPos;
  if TokenLength > 0 then
    TokenStart := @FLine[FTokenPos]
  else
    TokenStart := nil;
end;

function TSynLDrawSyn.GetTokenAttribute: TSynHighlighterAttributes;
begin
  Result := FStyles[FTokenStyle];
end;

function TSynLDrawSyn.GetTokenKind: Integer;
begin
  Result := FTokenStyle;
end;

function TSynLDrawSyn.GetTokenPos: Integer;
begin
  Result := FTokenPos - 1;
end;

function TSynLDrawSyn.GetDefaultAttribute(Index: Integer): TSynHighlighterAttributes;
begin
  case Index of
    SYN_ATTR_COMMENT: Result := FStyles[LDRAW_STYLE_COMMENT];
    SYN_ATTR_WHITESPACE: Result := FStyles[LDRAW_STYLE_DEFAULT];
    else Result := nil;
  end;
end;

end.
