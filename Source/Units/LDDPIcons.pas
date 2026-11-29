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
{ The program icons.

  The icons are drawn as SVG files, in gfx/icons. The LCL cannot render SVG,
  so gfx/icons/render.sh renders every icon in several sizes, once for light
  and once for dark desktop themes, and packs the results into lddpicons.res.
  Each resource is a PNG that holds all icons of one size side by side.

  LoadIcons fills an image list from these resources in exactly the pixel
  widths the interface needs. }
unit LDDPIcons;

{$mode delphi}

interface

uses
  Classes, SysUtils, Graphics, Controls, ImgList, Buttons;

const
  // Positions of the icons that are assigned in code. gfx/icons/icons.txt
  // lists all icons in the order they have in the image list
  IconOpen = 8;
  IconArrowUp = 63;
  IconCancel = 64;
  IconArrowDown = 65;
  IconOK = 66;
  IconReset = 67;

var
  // The image list all forms take their icons from. The main form sets it
  ProgramImages: TCustomImageList = nil;

// True if the desktop theme has light text on a dark background
function IsDarkTheme: Boolean;
// Fills the image list with the program icons. Widths are the icon widths in
// pixels the list is to offer; the first one becomes the default width
procedure LoadIcons(Images: TCustomImageList; const Widths: array of Integer);
// Adds a square of the given colour in all widths of the list and returns
// its index
function AddColorSwatch(Images: TCustomImageList; AColor: TColor): Integer;
// Shows a program icon on a button
procedure SetButtonIcon(Button: TBitBtn; IconIndex: Integer);

implementation

uses
  LCLType, Math, FPImage, FPReadPNG, IntfGraphics, GraphType;

{$R lddpicons.res}

const
  // Widths the icons were rendered in, see gfx/icons/render.sh
  RenderedSizes: array[0..7] of Integer = (16, 20, 24, 28, 32, 40, 48, 64);

function IsDarkTheme: Boolean;
var
  Face: TColor;

begin
  Face := ColorToRGB(clBtnFace);
  Result := (Red(Face) * 299 + Green(Face) * 587 + Blue(Face) * 114) div 1000 < 128;
end;

function LoadStrip(const ResourceName: string): TFPMemoryImage;
var
  Stream: TResourceStream;
  Reader: TFPReaderPNG;

begin
  Result := TFPMemoryImage.Create(0, 0);
  Stream := TResourceStream.Create(HInstance, ResourceName, RT_RCDATA);
  Reader := TFPReaderPNG.Create;
  try
    Result.LoadFromStream(Stream, Reader);
  finally
    Reader.Free;
    Stream.Free;
  end;
end;

function BitmapFromImage(Image: TLazIntfImage): TBitmap;
begin
  Result := TBitmap.Create;
  Result.LoadFromIntfImage(Image);
end;

function NewImage(Width: Integer): TLazIntfImage;
begin
  Result := TLazIntfImage.Create(0, 0, [riqfRGB, riqfAlpha]);
  Result.SetSize(Width, Width);
end;

function RenderIcon(Strip: TFPMemoryImage; Index, Width: Integer): TBitmap;
// Cuts one icon out of the strip and resamples it to the given width. Every
// target pixel is the average of the source area it covers
var
  Image: TLazIntfImage;
  Size, Offset, X, Y, SourceX, SourceY: Integer;
  Step, Left, Top, Cover, Opacity, Total, SumAlpha, SumRed, SumGreen, SumBlue: Double;
  Source, Pixel: TFPColor;

begin
  Size := Strip.Height;
  Offset := Index * Size;
  Step := Size / Width;
  Image := NewImage(Width);
  try
    for Y := 0 to Width - 1 do
    begin
      Top := Y * Step;
      for X := 0 to Width - 1 do
      begin
        Left := X * Step;
        Total := 0;
        SumAlpha := 0;
        SumRed := 0;
        SumGreen := 0;
        SumBlue := 0;
        for SourceY := Floor(Top) to Min(Ceil(Top + Step) - 1, Size - 1) do
          for SourceX := Floor(Left) to Min(Ceil(Left + Step) - 1, Size - 1) do
          begin
            Cover := (Min(Left + Step, SourceX + 1) - Max(Left, SourceX)) *
                     (Min(Top + Step, SourceY + 1) - Max(Top, SourceY));
            if Cover <= 0 then
              Continue;
            Source := Strip.Colors[Offset + SourceX, SourceY];
            Opacity := Cover * Source.alpha / 65535;
            Total := Total + Cover;
            SumAlpha := SumAlpha + Opacity;
            SumRed := SumRed + Opacity * Source.red;
            SumGreen := SumGreen + Opacity * Source.green;
            SumBlue := SumBlue + Opacity * Source.blue;
          end;
        if (SumAlpha > 0) and (Total > 0) then
        begin
          Pixel.red := Round(SumRed / SumAlpha);
          Pixel.green := Round(SumGreen / SumAlpha);
          Pixel.blue := Round(SumBlue / SumAlpha);
          Pixel.alpha := Round(SumAlpha / Total * 65535);
        end
        else
          Pixel := colTransparent;
        Image.Colors[X, Y] := Pixel;
      end;
    end;
    Result := BitmapFromImage(Image);
  finally
    Image.Free;
  end;
end;

type
  TIntegerArray = array of Integer;

function SortedWidths(const Widths: array of Integer): TIntegerArray;
// Returns the widths in ascending order, each one once
var
  i, j, k: Integer;

begin
  Result := nil;
  for i := Low(Widths) to High(Widths) do
  begin
    j := 0;
    while (j < Length(Result)) and (Result[j] < Widths[i]) do
      Inc(j);
    if (j < Length(Result)) and (Result[j] = Widths[i]) then
      Continue;
    SetLength(Result, Length(Result) + 1);
    for k := High(Result) downto j + 1 do
      Result[k] := Result[k - 1];
    Result[j] := Widths[i];
  end;
end;

procedure LoadIcons(Images: TCustomImageList; const Widths: array of Integer);
var
  Strips: array[Low(RenderedSizes)..High(RenderedSizes)] of TFPMemoryImage;
  WidthList, Sources: TIntegerArray;
  Cells: array of TCustomBitmap;
  Theme: string;
  i, j, Icon, IconCount: Integer;

begin
  if Length(Widths) = 0 then
    Exit;
  if IsDarkTheme then
    Theme := 'DARK'
  else
    Theme := 'LIGHT';

  for i := Low(Strips) to High(Strips) do
    Strips[i] := nil;
  Images.BeginUpdate;
  try
    WidthList := SortedWidths(Widths);
    SetLength(Sources, Length(WidthList));
    SetLength(Cells, Length(WidthList));

    // Every width is rendered from the smallest strip that is at least as big
    IconCount := 0;
    for i := 0 to High(WidthList) do
    begin
      j := Low(RenderedSizes);
      while (j < High(RenderedSizes)) and (RenderedSizes[j] < WidthList[i]) do
        Inc(j);
      Sources[i] := j;
      if Strips[j] = nil then
        Strips[j] := LoadStrip('ICONS_' + Theme + '_' + IntToStr(RenderedSizes[j]));
      IconCount := Strips[j].Width div Strips[j].Height;
    end;

    Images.Clear;
    Images.Scaled := False;
    Images.Width := Widths[Low(Widths)];
    Images.Height := Widths[Low(Widths)];
    Images.RegisterResolutions(Widths);

    for Icon := 0 to IconCount - 1 do
    begin
      for i := 0 to High(WidthList) do
        Cells[i] := RenderIcon(Strips[Sources[i]], Icon, WidthList[i]);
      try
        Images.AddMultipleResolutions(Cells);
      finally
        for i := 0 to High(Cells) do
          Cells[i].Free;
      end;
    end;
  finally
    Images.EndUpdate;
    for i := Low(Strips) to High(Strips) do
      Strips[i].Free;
  end;
end;

function RenderSwatch(Width: Integer; AColor: TColor): TBitmap;
var
  Image: TLazIntfImage;
  Margin, Border, X, Y: Integer;
  Fill, Edge: TFPColor;

begin
  Fill := TColorToFPColor(ColorToRGB(AColor));
  if IsDarkTheme then
    Edge := FPColor($A000, $A000, $A000)
  else
    Edge := FPColor($5000, $5000, $5000);
  Margin := Max(1, Round(Width / 8));
  Border := Max(1, Width div 16);

  Image := NewImage(Width);
  try
    for Y := 0 to Width - 1 do
      for X := 0 to Width - 1 do
        if (X < Margin) or (Y < Margin) or (X >= Width - Margin) or (Y >= Width - Margin) then
          Image.Colors[X, Y] := colTransparent
        else if (X < Margin + Border) or (Y < Margin + Border) or
                (X >= Width - Margin - Border) or (Y >= Width - Margin - Border) then
          Image.Colors[X, Y] := Edge
        else
          Image.Colors[X, Y] := Fill;
    Result := BitmapFromImage(Image);
  finally
    Image.Free;
  end;
end;

function AddColorSwatch(Images: TCustomImageList; AColor: TColor): Integer;
var
  Cells: array of TCustomBitmap;
  i: Integer;

begin
  // The resolutions of an image list are sorted by width
  SetLength(Cells, Images.ResolutionCount);
  for i := 0 to High(Cells) do
    Cells[i] := RenderSwatch(Images.ResolutionByIndex[i].Width, AColor);
  try
    Result := Images.AddMultipleResolutions(Cells);
  finally
    for i := 0 to High(Cells) do
      Cells[i].Free;
  end;
end;

procedure SetButtonIcon(Button: TBitBtn; IconIndex: Integer);
begin
  if ProgramImages = nil then
    Exit;
  Button.Glyph := nil;
  Button.Images := ProgramImages;
  Button.ImageIndex := IconIndex;
end;

end.
