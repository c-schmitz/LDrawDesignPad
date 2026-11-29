{These sources are copyright (C) 2003-2010 Orion Pobursky.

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
program LDDesignPad;

{$mode delphi}

uses
  {$IFDEF UNIX}
  cthreads,
  {$ENDIF}
  Interfaces, // this includes the LCL widgetset
  Forms,
  DATBase,
  DATCheck,
  DATColour,
  DATErrorFix,
  DATFlexObject,
  DATMath,
  DATModel,
  DATUtils,
  AboutDlg {LDDPAbout},
  BezWindow {FlexObjectDlg},
  SubpartForm {LDDPSubFileDlg},
  MainFrm {LDDPMain},
  SortDlg {LDDPSortDlg},
  splash {LDDPSplash},
  ReplaceDlg {LDDPReplaceDlg},
  OptionsFrm {LDDPOptionsForm},
  ColorReplaceFrm {LDDPColorReplaceForm},
  commonprocs,
  lddpoptions,
  platformspecific,
  LDDPEditor,
  SynHighlighterLDraw,
  LDDPColorBox,
  LDDPIcons,
  LDDPInterface,
  LDDPHelperTypes;

{$R *.res}

begin
  RequireDerivedFormResource := True;
  // LDDP scales its forms itself, see LDDPInterface
  Application.Scaled := False;
  Application.Title := 'LDraw Design Pad';
  Application.Initialize;
  LoadInterfaceOptions(IniFilePath + DirectorySeparator + 'LDDP.ini',
                       'LDDP Options ' + GetAppVersion(Application.ExeName));
  Application.CreateForm(TLDDPMain, LDDPMain);
  Application.CreateForm(TLDDPReplaceDlg, LDDPReplaceDlg);
  Application.Run;
end.
