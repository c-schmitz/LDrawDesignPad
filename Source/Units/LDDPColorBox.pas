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
{ Helpers for colour combo boxes that list LDraw colours.

  Every entry has the form "<colour code>: <colour name>" and carries the
  colour it is drawn with. }
unit LDDPColorBox;

{$mode delphi}

interface

uses
  Classes, SysUtils, Graphics, ColorBox;

procedure ColorBoxAddColor(Box: TColorBox; AColor: TColor; const AText: string);
// Index of the first entry drawn with the given colour, -1 if there is none
function ColorBoxFindColor(Box: TColorBox; AColor: TColor): Integer;
// The colour of the selected entry
function ColorBoxColor(Box: TColorBox): TColor;
// The LDraw colour code of the selected entry, -1 if nothing is selected
function ColorBoxCode(Box: TColorBox): Integer;
// The colour name of the selected entry
function ColorBoxName(Box: TColorBox): string;

implementation

function SelectedText(Box: TColorBox): string;
begin
  if (Box.ItemIndex >= 0) and (Box.ItemIndex < Box.Items.Count) then
    Result := Box.Items[Box.ItemIndex]
  else
    Result := '';
end;

procedure ColorBoxAddColor(Box: TColorBox; AColor: TColor; const AText: string);
begin
  Box.Items.AddObject(AText, TObject(PtrInt(AColor)));
end;

function ColorBoxFindColor(Box: TColorBox; AColor: TColor): Integer;
var
  i: Integer;

begin
  Result := -1;
  for i := 0 to Box.Items.Count - 1 do
    if TColor(PtrInt(Box.Items.Objects[i])) = AColor then
    begin
      Result := i;
      Exit;
    end;
end;

function ColorBoxColor(Box: TColorBox): TColor;
begin
  if (Box.ItemIndex >= 0) and (Box.ItemIndex < Box.Items.Count) then
    Result := TColor(PtrInt(Box.Items.Objects[Box.ItemIndex]))
  else
    Result := clNone;
end;

function ColorBoxCode(Box: TColorBox): Integer;
var
  Entry: string;

begin
  Entry := SelectedText(Box);
  Result := StrToIntDef(Copy(Entry, 1, Pos(':', Entry) - 1), -1);
end;

function ColorBoxName(Box: TColorBox): string;
var
  Entry: string;

begin
  Entry := SelectedText(Box);
  Result := Trim(Copy(Entry, Pos(':', Entry) + 1, MaxInt));
end;

end.
