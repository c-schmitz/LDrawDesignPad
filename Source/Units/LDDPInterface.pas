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
{ The size of the interface.

  The forms were laid out for an 8 point font on a 96 dpi screen. Desktops
  use larger fonts today, and the resolution of the screen alone does not tell
  how large: a Linux desktop may run an 11 point font on a screen it reports
  as 96 dpi. LDDP therefore scales its forms, fonts and icons by the size of
  the desktop font. The user can choose another size in the options.

  The automatic scaling of the LCL goes by the screen resolution only, so it
  is switched off (Application.Scaled is False) and TLDDPForm scales instead. }
unit LDDPInterface;

{$mode delphi}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics;

const
  DesignPixelsPerInch = 96;
  // Height in pixels of the font the forms were laid out with
  DesignFontHeight = 11;
  MinInterfaceScale = 100;
  MaxInterfaceScale = 300;

type
  { A form that takes the size of the interface when it is created. All forms
    of the program descend from it }
  TLDDPForm = class(TForm)
  protected
    procedure DoCreate; override;
  end;

// The interface size in percent that fits the font of the desktop
function AutomaticInterfaceScale: Integer;
// The interface size in percent that is in use
function InterfaceScale: Integer;
// Sets the interface size in percent, 0 selects the automatic size. Forms
// that exist already keep their size
procedure SetInterfaceScale(Percent: Integer);
// Width of the toolbar icons at an interface size of 100 percent
function ToolbarIconSize: Integer;
// Reads the interface size and the toolbar icon size from the options. To be
// called before the first form is created
procedure LoadInterfaceOptions(const IniFileName, Section: string);
// Converts a size in pixels of the form layout to pixels on the screen
function ScaleToInterface(DesignSize: Integer): Integer;

implementation

uses
  IniFiles, Math, Buttons, LCLType, lddpoptions, LDDPIcons;

var
  CurrentScale: Integer = 0;
  CurrentToolbarIconSize: Integer = DefaultToolbarIconSize;

function AutomaticInterfaceScale: Integer;
var
  FontHeight: Integer;

begin
  FontHeight := Abs(GetFontData(Screen.SystemFont.Reference.Handle).Height);
  if FontHeight = 0 then
    FontHeight := MulDiv(DesignFontHeight, Screen.PixelsPerInch, DesignPixelsPerInch);
  Result := EnsureRange(Round(FontHeight * 100 / DesignFontHeight),
                        MinInterfaceScale, MaxInterfaceScale);
end;

function InterfaceScale: Integer;
begin
  if CurrentScale = 0 then
    CurrentScale := AutomaticInterfaceScale;
  Result := CurrentScale;
end;

procedure SetInterfaceScale(Percent: Integer);
begin
  if Percent <= 0 then
    CurrentScale := AutomaticInterfaceScale
  else
    CurrentScale := EnsureRange(Percent, MinInterfaceScale, MaxInterfaceScale);
end;

function ToolbarIconSize: Integer;
begin
  Result := CurrentToolbarIconSize;
end;

procedure LoadInterfaceOptions(const IniFileName, Section: string);
var
  IniFile: TIniFile;

begin
  IniFile := TIniFile.Create(IniFileName);
  try
    SetInterfaceScale(IniFile.ReadInteger(Section, InterfaceScaleKey, 0));
    CurrentToolbarIconSize := EnsureRange(
      IniFile.ReadInteger(Section, ToolbarIconSizeKey, DefaultToolbarIconSize), 16, 64);
  finally
    IniFile.Free;
  end;
end;

function ScaleToInterface(DesignSize: Integer): Integer;
begin
  Result := MulDiv(DesignSize, InterfaceScale, 100);
end;

{ TLDDPForm }

procedure TLDDPForm.DoCreate;
var
  i: Integer;
  Button: TBitBtn;

begin
  if InterfaceScale <> 100 then
    AutoAdjustLayout(lapAutoAdjustForDPI, DesignPixelsPerInch,
                     ScaleToInterface(DesignPixelsPerInch), 0, 0);

  // The buttons that close a dialog get their icons here
  for i := 0 to ComponentCount - 1 do
    if Components[i] is TBitBtn then
    begin
      Button := TBitBtn(Components[i]);
      case Button.ModalResult of
        mrOK: SetButtonIcon(Button, IconOK);
        mrCancel: SetButtonIcon(Button, IconCancel);
      end;
    end;

  inherited DoCreate;
end;

end.
