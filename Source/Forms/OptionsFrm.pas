{These sources are copyright (C) 2003-2011 Orion Pobursky.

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
unit OptionsFrm;

interface

uses
  Dialogs, Forms, SysUtils, Graphics,
  ImgList, Controls, Inifiles, StdCtrls,
  ExtCtrls, ComCtrls, Buttons, Classes,
  Menus, Spin, EditBtn, ColorBox, lddpoptions, LDDPInterface;

type
  TLDDPOptionsForm = class(TLDDPForm)
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    btnCancel: TBitBtn;
    MainPages: TPageControl;
    tsExternal: TTabSheet;
    GroupBox1: TGroupBox;
    Label5: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    TabSheet1: TTabSheet;
    rgStyle: TRadioGroup;
    ColorDialog1: TColorDialog;
    GroupBox7: TGroupBox;
    Label12: TLabel;
    ColorBarSheet: TTabSheet;
    GroupBox9: TGroupBox;
    lbxColors: TListBox;
    Label15: TLabel;
    btnColorSelect: TButton;
    edColorName: TLabeledEdit;
    edColorNumber: TSpinEdit;
    lbColorNumber: TLabel;
    btnColorRestore: TBitBtn;
    lbxExternal: TListBox;
    Panel2: TPanel;
    Memo5: TMemo;
    Panel3: TPanel;
    Label19: TLabel;
    edExternalName: TEdit;
    Label11: TLabel;
    edParameters: TEdit;
    Label10: TLabel;
    cboWaitForFinish: TCheckBox;
    cboShowCommand: TCheckBox;
    Panel4: TPanel;
    btnAddExternal: TButton;
    btnDelExternal: TButton;
    ColorBarCombo: TColorBox;
    TabSheet5: TTabSheet;
    SearchPathsList: TListView;
    Panel5: TPanel;
    btnPathUp: TBitBtn;
    btnPathDown: TBitBtn;
    btnMLCadPathImport: TButton;
    btnDeleteInvalidPaths: TButton;
    btnDeletePath: TButton;
    btnReplacePath: TButton;
    btnAddPath: TButton;
    OptionImages: TImageList;
    TabSheet4: TTabSheet;
    ConfigPages: TPageControl;
    TabSheet6: TTabSheet;
    TabSheet7: TTabSheet;
    TabSheet8: TTabSheet;
    Label6: TLabel;
    NormalAngleEdit: TFloatSpinEdit;
    CollinearMaxAngleEdit: TFloatSpinEdit;
    Memo3: TMemo;
    Memo4: TMemo;
    lbPntAcc: TLabel;
    lbRotAcc: TLabel;
    cboAutoRoundOnly: TCheckBox;
    edName: TEdit;
    Label3: TLabel;
    Label7: TLabel;
    edUserName: TEdit;
    edEmail: TEdit;
    Label8: TLabel;
    Label1: TLabel;
    seCustomPollInterval: TFloatSpinEdit;
    TabSheet2: TTabSheet;
    GroupBox2: TGroupBox;
    Label13: TLabel;
    seGridFineX: TFloatSpinEdit;
    Label14: TLabel;
    seGridFineY: TFloatSpinEdit;
    Label16: TLabel;
    seGridFineZ: TFloatSpinEdit;
    Label18: TLabel;
    seGridFineAngle: TFloatSpinEdit;
    GroupBox3: TGroupBox;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    seGridMediumX: TFloatSpinEdit;
    seGridMediumY: TFloatSpinEdit;
    seGridMediumZ: TFloatSpinEdit;
    seGridMediumAngle: TFloatSpinEdit;
    GroupBox5: TGroupBox;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    seGridCoarseX: TFloatSpinEdit;
    seGridCoarseY: TFloatSpinEdit;
    seGridCoarseZ: TFloatSpinEdit;
    seGridCoarseAngle: TFloatSpinEdit;
    Memo1: TMemo;
    CollinearMinAngleEdit: TFloatSpinEdit;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    ColorSortOption: TComboBox;
    tsInterface: TTabSheet;
    lbInterfaceScale: TLabel;
    lbToolbarIconSize: TLabel;
    lbInterfaceRestart: TLabel;
    InterfaceScaleBox: TComboBox;
    ToolbarIconSizeBox: TComboBox;
    LDrawPathEditIcon: TImage;
    LDViewPathEditIcon: TImage;
    MLCadPAthEditIcon: TImage;
    LSynthPathEditIcon: TImage;
    ExternalPathEditIcon: TImage;
    LDrawPathEdit: TDirectoryEdit;
    LDViewPathEdit: TDirectoryEdit;
    MLCadPathEdit: TDirectoryEdit;
    LSynthPathEdit: TDirectoryEdit;
    edSearchPath: TDirectoryEdit;
    edExternal: TFileNameEdit;
    TabSheet3: TTabSheet;
    Label9: TLabel;
    Label17: TLabel;
    AttrList: TListBox;
    BackColor: TColorBox;
    GroupBox4: TGroupBox;
    cbItalic: TCheckBox;
    cbUnderline: TCheckBox;
    cbBold: TCheckBox;
    ForeColor: TColorBox;
    PositionAcc: TComboBox;
    RotationAcc: TComboBox;
    GroupBox6: TGroupBox;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    seGridCustomX: TFloatSpinEdit;
    seGridCustomY: TFloatSpinEdit;
    seGridCustomZ: TFloatSpinEdit;
    seGridCustomAngle: TFloatSpinEdit;
    shpColor: TShape;
    GroupBox8: TGroupBox;
    FontDialog1: TFontDialog;
    FontBox: TComboBox;
    FontSize: TComboBox;
    Label35: TLabel;
    procedure MainPagesChange(Sender: TObject);
    procedure btnColorSelectClick(Sender: TObject);
    procedure lbxColorsClick(Sender: TObject);
    procedure edColorNameChange(Sender: TObject);
    procedure btnColorRestoreClick(Sender: TObject);
    procedure lbxExternalDblClick(Sender: TObject);
    procedure lbxExternalClick(Sender: TObject);
    procedure edExternalNameChange(Sender: TObject);
    procedure btnDelExternalClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ColorBarSheetShow(Sender: TObject);
    procedure ColorBarComboChange(Sender: TObject);
    procedure btnMLCadPathImportClick(Sender: TObject);
    procedure SearchPathsListSelectItem(Sender: TObject; Item: TListItem;
      Selected: Boolean);
    procedure edSearchPathChange(Sender: TObject);
    procedure btnAddPathClick(Sender: TObject);
    procedure btnReplacePathClick(Sender: TObject);
    procedure btnDeletePathClick(Sender: TObject);
    procedure btnDeleteInvalidPathsClick(Sender: TObject);
    procedure btnPathDownClick(Sender: TObject);
    procedure btnPathUpClick(Sender: TObject);
    procedure LDrawPathEditChange(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure LDViewPathEditChange(Sender: TObject);
    procedure MLCadPathEditChange(Sender: TObject);
    procedure LSynthPathEditChange(Sender: TObject);
    procedure edExternalButtonClick(Sender: TObject);
    procedure AttrListClick(Sender: TObject);
    procedure ValueChange(Sender: TObject);

  private
    FLDDPOptions: TLDDPOptions;
    FLoadingStyle: Boolean;
    procedure UpdateControls;
    procedure LoadFormValues;
    procedure UpdateSearchPathList;
    procedure UpdateOptions;
    procedure UpdatePathIcon(Found: Boolean; Icon: TImage);
    procedure LoadOptionImages;
    procedure AssignValuesFromHighligher(index: Integer);
    procedure AssignValuesToHighligher(index: Integer);

  public
    property LDDPOptions: TLDDPOptions read FLDDPOptions write FLDDPOptions;

  end;

implementation

uses
  ActnList, DATBase, DATUtils, DATColour, StrUtils, LDDPColorBox,
  SynHighlighterLDraw, platformspecific, LDDPIcons;

const
  // Interface sizes in percent the options offer; 0 is the automatic size
  InterfaceScaleChoices: array[0..6] of Integer = (0, 100, 125, 150, 175, 200, 250);
  // Toolbar icon widths the options offer: small, medium, large, very large
  ToolbarIconSizeChoices: array[0..3] of Integer = (16, 20, 24, 32);


{$R *.lfm}

procedure TLDDPOptionsForm.UpdateControls;

var
  i: Integer;

begin
  for i := 0 to SearchPathsList.Items.Count - 1 do
    if DirectoryExists(SearchPathsList.Items[i].Caption) then
      SearchPathsList.Items[i].StateIndex := 0
    else
      SearchPathsList.Items[i].StateIndex := 1;

  UpdateOptions;
end;

procedure TLDDPOptionsForm.UpdateOptions;
begin
  LDDPOptions.LDrawPath := LDrawPathEdit.Text;
  LDDPOptions.LDViewPath := LDViewPathEdit.Text;
  LDDPOptions.LSynthPath := LSynthPathEdit.Text;
  LDDPOptions.MLCadPath := MLCadPathEdit.Text;
  LDDPOptions.ErrorCheckNormalAngle := NormalAngleEdit.Value;
  LDDPOptions.ErrorCheckCollinearMaxAngle := CollinearMaxAngleEdit.Value;
  LDDPOptions.ErrorCheckCollinearMinAngle := CollinearMinAngleEdit.Value;
  LDDPOptions.PositionDecAcc := PositionAcc.ItemIndex + 1;
  LDDPOptions.RotationDecAcc := RotationAcc.ItemIndex + 1;
  LDDPOptions.OnlyRoundDuringAutoRound := cboAutoRoundOnly.Checked;
  LDDPOptions.CustomPollInterval := seCustomPollInterval.Value;
  case ColorSortOption.ItemIndex of
    0: LDDPOptions.ColorComboSortTerm := csCode;
    1: LDDPOptions.ColorComboSortTerm := csColourName;
    2: LDDPOptions.ColorComboSortTerm := csMainColour;
    else LDDPOptions.ColorComboSortTerm := csCode;
  end;
  if InterfaceScaleBox.ItemIndex >= 0 then
    LDDPOptions.InterfaceScale := InterfaceScaleChoices[InterfaceScaleBox.ItemIndex];
  if ToolbarIconSizeBox.ItemIndex >= 0 then
    LDDPOptions.ToolbarIconSize := ToolbarIconSizeChoices[ToolbarIconSizeBox.ItemIndex];
  LDDPOptions.GridCoarseX := seGridCoarseX.Value;
  LDDPOptions.GridCoarseY := seGridCoarseY.Value;
  LDDPOptions.GridCoarseZ := seGridCoarseZ.Value;
  LDDPOptions.GridCoarseAngle := seGridCoarseAngle.Value;
  LDDPOptions.GridMedX := seGridMediumX.Value;
  LDDPOptions.GridMedY := seGridMediumY.Value;
  LDDPOptions.GridMedZ := seGridMediumZ.Value;
  LDDPOptions.GridMedAngle := seGridMediumAngle.Value;
  LDDPOptions.GridFineX := seGridFineX.Value;
  LDDPOptions.GridFineY := seGridFineY.Value;
  LDDPOptions.GridFineZ := seGridFineZ.Value;
  LDDPOptions.GridFineAngle := seGridFineAngle.Value;
  LDDPOptions.GridCustomX := seGridCustomX.Value;
  LDDPOptions.GridCustomY := seGridCustomY.Value;
  LDDPOptions.GridCustomZ := seGridCustomZ.Value;
  LDDPOptions.GridCustomAngle := seGridCustomAngle.Value;
  LDDPOptions.Username := edName.Text;
  LDDPOptions.UserPTName := edUsername.Text;
  LDDPOptions.UserEmail := edEmail.Text;
end;

procedure TLDDPOptionsForm.LoadOptionImages;
// Takes the marks for valid and invalid paths and the icons of the browse
// buttons from the program icons, in the size of the interface
var
  i: Integer;
  Bmp: TBitmap;

begin
  if ProgramImages = nil then
    Exit;

  OptionImages.Clear;
  OptionImages.Width := ProgramImages.Width;
  OptionImages.Height := ProgramImages.Height;
  Bmp := TBitmap.Create;
  try
    ProgramImages.GetBitmap(IconOK, Bmp);
    OptionImages.Add(Bmp, nil);
    ProgramImages.GetBitmap(IconCancel, Bmp);
    OptionImages.Add(Bmp, nil);
  finally
    Bmp.Free;
  end;

  for i := 0 to ComponentCount - 1 do
    if Components[i] is TDirectoryEdit then
    begin
      TDirectoryEdit(Components[i]).Images := ProgramImages;
      TDirectoryEdit(Components[i]).ImageIndex := IconOpen;
    end
    else if Components[i] is TFileNameEdit then
    begin
      TFileNameEdit(Components[i]).Images := ProgramImages;
      TFileNameEdit(Components[i]).ImageIndex := IconOpen;
    end;
end;

procedure TLDDPOptionsForm.UpdatePathIcon(Found: Boolean; Icon: TImage);

var
  Bmp: TPicture;

begin
  Bmp := TPicture.Create;
  try
    if Found then
      OptionImages.GetBitmap(0,Bmp.Bitmap)
    else
      OptionImages.GetBitmap(1,Bmp.Bitmap);
    Icon.Picture.Assign(Bmp);
  finally
    Bmp.Free;
  end;
end;

procedure TLDDPOptionsForm.MainPagesChange(Sender: TObject);
begin
  UpdateControls;
end;

procedure TLDDPOptionsForm.MLCadPathEditChange(Sender: TObject);
begin
  UpdatePathIcon(FindProgram(MLCadPathEdit.Text, MLCadNames) <> '', MLCadPathEditIcon);
end;

procedure TLDDPOptionsForm.btnReplacePathClick(Sender: TObject);
begin
  if Assigned(SearchPathsList.Selected) then
    SearchPathsList.Selected.Caption := edSearchPath.Text;
  UpdateControls;
end;

procedure TLDDPOptionsForm.LoadFormValues;

var
  i: Integer;
  CurrentItem: TStringList;
  SearchPath: TListItem;

begin
  LDrawPathEdit.Text := LDDPOptions.LDrawPath;
  LDViewPathEdit.Text := LDDPOptions.LDViewPath;
  LSynthPathEdit.Text := LDDPOptions.LSynthPath;
  MLCadPathEdit.Text := LDDPOptions.MLCadPath;
  NormalAngleEdit.Value := LDDPOptions.ErrorCheckNormalAngle;
  CollinearMaxAngleEdit.Value := LDDPOptions.ErrorCheckCollinearMaxAngle;
  CollinearMinAngleEdit.Value := LDDPOptions.ErrorCheckCollinearMinAngle;
  PositionAcc.ItemIndex := LDDPOptions.PositionDecAcc - 1;
  RotationAcc.ItemIndex := LDDPOptions.RotationDecAcc - 1;
  cboAutoRoundOnly.Checked := LDDPOptions.OnlyRoundDuringAutoRound;
  seCustomPollInterval.Value := LDDPOptions.CustomPollInterval;
  case LDDPOptions.ColorComboSortTerm of
    csCode: ColorSortOption.ItemIndex := 0;
    csColourName: ColorSortOption.ItemIndex := 1;
    csMainColour: ColorSortOption.ItemIndex := 2;
    else ColorSortOption.ItemIndex := 0;
  end;
  InterfaceScaleBox.ItemIndex := 0;
  for i := Low(InterfaceScaleChoices) to High(InterfaceScaleChoices) do
    if InterfaceScaleChoices[i] = LDDPOptions.InterfaceScale then
      InterfaceScaleBox.ItemIndex := i;
  ToolbarIconSizeBox.ItemIndex := 0;
  for i := Low(ToolbarIconSizeChoices) to High(ToolbarIconSizeChoices) do
    if ToolbarIconSizeChoices[i] = LDDPOptions.ToolbarIconSize then
      ToolbarIconSizeBox.ItemIndex := i;
  seGridCoarseX.Value := LDDPOptions.GridCoarseX;
  seGridCoarseY.Value := LDDPOptions.GridCoarseY;
  seGridCoarseZ.Value := LDDPOptions.GridCoarseZ;
  seGridCoarseAngle.Value := LDDPOptions.GridCoarseAngle;
  seGridMediumX.Value := LDDPOptions.GridMedX;
  seGridMediumY.Value := LDDPOptions.GridMedY;
  seGridMediumZ.Value := LDDPOptions.GridMedZ;
  seGridMediumAngle.Value := LDDPOptions.GridMedAngle;
  seGridFineX.Value := LDDPOptions.GridFineX;
  seGridFineY.Value := LDDPOptions.GridFineY;
  seGridFineZ.Value := LDDPOptions.GridFineZ;
  seGridFineAngle.Value := LDDPOptions.GridFineAngle;
  seGridCustomX.Value := LDDPOptions.GridCustomX;
  seGridCustomY.Value := LDDPOptions.GridCustomY;
  seGridCustomZ.Value := LDDPOptions.GridCustomZ;
  seGridCustomAngle.Value := LDDPOptions.GridCustomAngle;
  edName.Text := LDDPOptions.Username;
  edUsername.Text := LDDPOptions.UserPTName;
  edEmail.Text := LDDPOptions.UserEmail;

  if LDDPOptions.ColorBarList.Count <> 16 then
    LDDPOptions.SetColorListToDefault;

  CurrentItem := TStringList.Create;
  for i := 0 to 15 do
  begin
    CurrentItem.CommaText := LDDPOptions.ColorBarList[i];
    lbxColors.Items.Add(CurrentItem[0]);
  end;

  //Read and setup external program list
  for i := 0 to LDDPOptions.ExternalProgramList.Count - 1 do
  begin
    CurrentItem.CommaText := LDDPOptions.ExternalProgramList[i];
    lbxExternal.Items.Add(CurrentItem[0]);
  end;

  //Read and setup seach paths list
  SearchPathsList.Clear;
  for i := 0 to LDDPOptions.SearchPaths.Count - 1 do
  begin
    SearchPath := SearchPathsList.Items.Add;
    SearchPath.Caption := LDDPOptions.SearchPaths[i];
  end;

  CurrentItem.Free;
end;

procedure TLDDPOptionsForm.LSynthPathEditChange(Sender: TObject);
begin
  UpdatePathIcon(FindProgram(LSynthPathEdit.Text, LSynthNames) <> '', LSynthPathEditIcon);
end;

procedure TLDDPOptionsForm.btnColorSelectClick(Sender: TObject);
begin
  if lbxColors.ItemIndex >= 0 then
    if ColorDialog1.Execute then
      shpColor.Brush.Color := ColorDialog1.Color;
end;

procedure TLDDPOptionsForm.lbxColorsClick(Sender: TObject);

var
  SelectedColor: TStringList;

begin
  if lbxColors.ItemIndex >= 0 then
    begin
      edColorName.Enabled := true;
      edColorNumber.Enabled := true;
      lbColorNumber.Enabled := true;
      btnColorSelect.Enabled := true;
      ColorBarCombo.Enabled := true;
      SelectedColor := TStringList.Create;
      SelectedColor.CommaText := LDDPOptions.ColorBarList[lbxColors.ItemIndex];
      shpColor.Brush.Color := StrToInt(SelectedColor[2]);
      edColorName.Text := SelectedColor[0];
      edColorNumber.Value := StrToInt(SelectedColor[1]);
      if ColorBoxFindColor(ColorBarCombo, shpColor.Brush.Color) >= 0 then
        ColorBarCombo.ItemIndex := ColorBoxFindColor(ColorBarCombo, shpColor.Brush.Color);
      SelectedColor.Free;
    end;
end;

procedure TLDDPOptionsForm.edColorNameChange(Sender: TObject);
begin
  if lbxColors.ItemIndex >= 0 then
  begin
    LDDPOptions.ColorBarList[lbxColors.ItemIndex] := '"' + edColorName.Text + '",' +
                                         IntToStr(edColorNumber.Value) + ',' +
                                         IntToStr(shpColor.Brush.Color);
    lbxColors.Items[lbxColors.ItemIndex] := edColorName.Text
  end;
end;

procedure TLDDPOptionsForm.ColorBarComboChange(Sender: TObject);
var
  newcolornumber: Integer;
  newcolorname: string;

begin
  if (ColorBarCombo.ItemIndex < 0) or (lbxColors.ItemIndex < 0) then
    Exit;
  newcolornumber := ColorBoxCode(ColorBarCombo);
  newcolorname := ColorBoxName(ColorBarCombo);
  edColorName.Text := newcolorname;
  edColorNumber.Value := newcolornumber;
  shpColor.Brush.Color := ColorBoxColor(ColorBarCombo);
  LDDPOptions.ColorBarList[lbxColors.ItemIndex] := '"' + edColorName.Text + '",' +
                                       IntToStr(edColorNumber.Value) + ',' +
                                       IntToStr(shpColor.Brush.Color);
end;

procedure TLDDPOptionsForm.ColorBarSheetShow(Sender: TObject);
var
  i: Integer;
  ColourList: TDATColourList;
begin
  ColorBarCombo.Items.Clear;
  ColourList := MakeStandardDATColourList;
  for i := 0 to ColourList.Count - 1 do
    ColorBoxAddColor(ColorBarCombo, ColourList[i].MainColour, IntToStr(ColourList[i].Code) + ': ' + StringReplace(ColourList[i].ColourName, '_', ' ', [rfReplaceAll]));
  ColourList.Free;
end;

procedure TLDDPOptionsForm.AssignValuesFromHighligher(index: Integer);

var
  Styles: TStringList;

begin
  if (index < 0) or (index >= LDDPOptions.EditorStyles.Count) then
    Exit;

  Styles := TStringList.Create;
  FLoadingStyle := True;
  try
    Styles.CommaText := LDDPOptions.EditorStyles[index];
    if FontBox.Items.IndexOf(Styles[0]) < 0 then
      FontBox.Items.Add(Styles[0]);
    FontBox.ItemIndex := FontBox.Items.IndexOf(Styles[0]);
    if FontSize.Items.IndexOf(Styles[1]) >= 0 then
      FontSize.ItemIndex := FontSize.Items.IndexOf(Styles[1])
    else
      FontSize.Text := Styles[1];
    ForeColor.Selected := StrToInt(Styles[2]);
    BackColor.Selected := StrToInt(Styles[3]);
    cbBold.Checked := StrToBool(Styles[4]);
    cbItalic.Checked := StrToBool(Styles[5]);
    cbUnderline.Checked := StrToBool(Styles[6]);
  finally
    FLoadingStyle := False;
    Styles.Free;
  end;
end;

procedure TLDDPOptionsForm.AssignValuesToHighligher(index: Integer);

var
  StoreValue: string;

begin
  if FLoadingStyle or (index < 0) or (index >= LDDPOptions.EditorStyles.Count) then
    Exit;

  StoreValue := '"' + FontBox.Text;
  StoreValue := StoreValue + '",' + IntToStr(StrToIntDef(FontSize.Text, 10));
  StoreValue := StoreValue + ',' + IntToStr(ForeColor.Selected);
  StoreValue := StoreValue + ',' + IntToStr(BackColor.Selected);
  StoreValue := StoreValue + ',' + BoolToStr(cbBold.Checked);
  StoreValue := StoreValue + ',' + BoolToStr(cbItalic.Checked);
  StoreValue := StoreValue + ',' + BoolToStr(cbUnderline.Checked);
  LDDPOptions.EditorStyles[index] := StoreValue;
end;

procedure TLDDPOptionsForm.AttrListClick(Sender: TObject);
begin
  AssignValuesFromHighligher(AttrList.ItemIndex);
end;

procedure TLDDPOptionsForm.btnAddPathClick(Sender: TObject);

var
  SearchPath: TListItem;

begin
  SearchPath := SearchPathsList.Items.Add;
  SearchPath.Caption := edSearchPath.Text;
  SearchPathsList.Selected := SearchPath;
  UpdateControls;
end;

procedure TLDDPOptionsForm.btnColorRestoreClick(Sender: TObject);

var
  i: Integer;
  SelectedColor: TStringList;

begin
  LDDPOptions.SetColorListToDefault;
  SelectedColor := TStringList.Create;
  for i := 0 to 15 do
  begin
    SelectedColor.CommaText := LDDPOptions.ColorBarList[i];
    lbxColors.Items[i] := SelectedColor[0];
  end;
  SelectedColor.Free;

  lbxColors.ItemIndex := -1;
  ColorBarCombo.ItemIndex := 0;
  shpColor.Brush.Color := clBtnFace;
  edColorName.Text := '';
  edColorNumber.Value := 0;

  edColorName.Enabled := false;
  edColorNumber.Enabled := false;
  lbColorNumber.Enabled := false;
  btnColorSelect.Enabled := false;
  ColorBarCombo.Enabled := false;
end;

procedure TLDDPOptionsForm.lbxExternalDblClick(Sender: TObject);

begin
  lbxExternal.ItemIndex := -1;
  edExternalName.Text := 'New Program';
  edParameters.Text := '';
  edExternal.Text := '';
  cboShowCommand.Checked := False;
  cboWaitForFinish.Checked := False;
  rgStyle.ItemIndex := -1;
  LDDPOptions.ExternalProgramList.Add('"New Program",,,0,0,0');
  lbxExternal.ItemIndex := lbxExternal.Items.Add('New Program');
  UpdateControls;
end;

procedure TLDDPOptionsForm.lbxExternalClick(Sender: TObject);

var
  ExProgram: TStringList;

begin
  if (lbxExternal.ItemIndex < 0) or
     (lbxExternal.ItemIndex >= LDDPOptions.ExternalProgramList.Count) then
    Exit;

  ExProgram := TStringList.Create;
  FLoadingStyle := True;
  try
    ExProgram.CommaText := LDDPOptions.ExternalProgramList[lbxExternal.ItemIndex];
    while ExProgram.Count < 6 do
      ExProgram.Add('0');
    edExternalName.Text := ExProgram[0];
    edExternal.Text := Trim(ExProgram[1]);
    edParameters.Text := Trim(ExProgram[2]);
    cboWaitForFinish.Checked := StrToBoolDef(ExProgram[3], False);
    cboShowCommand.Checked := StrToBoolDef(ExProgram[4], False);
    rgStyle.ItemIndex := StrToIntDef(ExProgram[5], 0);
  finally
    FLoadingStyle := False;
    ExProgram.Free;
  end;
  UpdateControls;
  UpdatePathIcon(FileExists(Trim(edExternal.Text)), ExternalPathEditIcon);
end;

procedure TLDDPOptionsForm.edExternalButtonClick(Sender: TObject);
begin
  edExternal.InitialDir := ExtractFileDir(edExternal.Text);
end;

procedure TLDDPOptionsForm.edExternalNameChange(Sender: TObject);
begin
  if FLoadingStyle then
    Exit;

  if (lbxExternal.ItemIndex >= 0) and
     (lbxExternal.ItemIndex < LDDPOptions.ExternalProgramList.Count) then
  begin
    if edExternalName.Text = '' then
      ShowMessage('Program Name cannot be blank')
    else
    begin
      LDDPOptions.ExternalProgramList[lbxExternal.ItemIndex] := '"' + edExternalName.Text + '",';

      if edExternal.Text <> '' then
        LDDPOptions.ExternalProgramList[lbxExternal.ItemIndex] := LDDPOptions.ExternalProgramList[lbxExternal.ItemIndex] +
                                                      '"' + edExternal.Text + ' ",'
      else
        LDDPOptions.ExternalProgramList[lbxExternal.ItemIndex] := LDDPOptions.ExternalProgramList[lbxExternal.ItemIndex] +
                                                      ',';
      if edParameters.Text <> '' then
        LDDPOptions.ExternalProgramList[lbxExternal.ItemIndex] := LDDPOptions.ExternalProgramList[lbxExternal.ItemIndex] +
                                                      '"' + edParameters.Text + ' ",'
      else
        LDDPOptions.ExternalProgramList[lbxExternal.ItemIndex] := LDDPOptions.ExternalProgramList[lbxExternal.ItemIndex] +
                                                      ',';
      LDDPOptions.ExternalProgramList[lbxExternal.ItemIndex] := LDDPOptions.ExternalProgramList[lbxExternal.ItemIndex] +
                                                    BoolToStr(cboWaitForFinish.Checked) + ',' +
                                                    BoolToStr(cboShowCommand.Checked) + ',' +
                                                    IntToStr(rgStyle.ItemIndex);
      if (Sender as TComponent).Name = 'edExternalName' then
        lbxExternal.Items[lbxExternal.ItemIndex] := edExternalName.Text;
    end;
  end;
  UpdatePathIcon(FileExists(Trim(edExternal.Text)), ExternalPathEditIcon);
end;

procedure TLDDPOptionsForm.LDrawPathEditChange(Sender: TObject);

var
  SearchPath: TListItem;
  
begin
  SearchPath := SearchPathsList.FindCaption(0, LDrawPathEdit.Text + PathDelim + 'p', False, True, True);
  if not Assigned(SearchPath) and
     DirectoryExists(LDrawPathEdit.Text + PathDelim + 'p') then
  begin
    SearchPath := SearchPathsList.Items.Insert(0);
    SearchPath.Caption := LDrawPathEdit.Text +  PathDelim + 'p';
  end;
  SearchPath := SearchPathsList.FindCaption(0, LDrawPathEdit.Text + PathDelim + 'parts', False, True, True);
  if not Assigned(SearchPath) and
     DirectoryExists(LDrawPathEdit.Text + PathDelim + 'parts') then
  begin
    SearchPath := SearchPathsList.Items.Insert(0);
    SearchPath.Caption := LDrawPathEdit.Text + PathDelim + 'parts';
  end;
  if DirectoryExists(LDrawPathEdit.Text) then
    LDrawBasePath := LDrawPathEdit.Text;

  UpdatePathIcon(FindLDrawFile(LDrawPathEdit.Text, 'LDConfig.ldr') <> '', LDrawPathEditIcon);
end;

procedure TLDDPOptionsForm.LDViewPathEditChange(Sender: TObject);
begin
  UpdatePathIcon(FindProgram(LDViewPathEdit.Text, LDViewNames) <> '', LDViewPathEditIcon);
end;

procedure TLDDPOptionsForm.edSearchPathChange(Sender: TObject);
var
  SearchPath: TListItem;

begin
  SearchPath := SearchPathsList.FindCaption(0, edSearchPath.Text, False, True, True);
  if DirectoryExists(edSearchPath.Text) then
  begin
    if not Assigned(SearchPath) then
    begin
      btnAddPath.Enabled := True;
      btnReplacePath.Enabled := Assigned(SearchPathsList.Selected);
      btnDeletePath.Enabled := False;
    end
    else
    begin
      btnAddPath.Enabled := False;
      btnReplacePath.Enabled := False;
      btnDeletePath.Enabled := True;
    end;
  end
  else
  begin
    btnAddPath.Enabled := False;
    btnReplacePath.Enabled := False;
    btnDeletePath.Enabled := Assigned(SearchPath);
  end;
end;

procedure TLDDPOptionsForm.btnDeleteInvalidPathsClick(Sender: TObject);

var
 i: Integer;

begin
  for i := SearchPathsList.Items.Count - 1 downto 0  do
    if not DirectoryExists(SearchPathsList.Items[i].Caption) then
      SearchPathsList.Items[i].Free;
end;

procedure TLDDPOptionsForm.btnDeletePathClick(Sender: TObject);
var
  SearchPath: TListItem;

begin
  SearchPath := SearchPathsList.FindCaption(0, edSearchPath.Text, False, True, True);
  if Assigned(SearchPath) then
  begin
    SearchPath.Free;
    edSearchPath.Text := '';
  end;
end;

procedure TLDDPOptionsForm.btnDelExternalClick(Sender: TObject);

begin
  if lbxExternal.ItemIndex >= 0 then
  begin
    LDDPOptions.ExternalProgramList.Delete(lbxExternal.ItemIndex);
    lbxExternal.Items.Delete(lbxExternal.ItemIndex);
    lbxExternal.ItemIndex := -1;
    edExternalName.Text := '';
    edExternal.Text := '';
    edParameters.Text := '';
    cboWaitForFinish.Checked := False;
    cboShowCommand.Checked := False;
    rgStyle.ItemIndex := -1;
    UpdateControls;
  end;
end;

procedure TLDDPOptionsForm.btnMLCadPathImportClick(Sender: TObject);
// Construct the meta command menu from the ini file
var
  MLCadIni: TIniFile;
  ScanPathSection: TStringList;
  scanpath: string;
  i: Integer;
  SearchPath: TListItem;

begin
  if FileExists(MLCadPathEdit.Text + PathDelim + 'MLCad.ini') then
  begin
    ScanPathSection := TStringList.Create;
    ScanPathSection.Duplicates := dupIgnore;
    ScanPathSection.Sorted := True;
    ScanPathSection.CaseSensitive := False;

    MLCadIni := TIniFile.Create(MLCadPathEdit.Text + PathDelim + 'MLCad.ini');

    MLCadIni.ReadSection('SCAN_ORDER', ScanPathSection);

    for i := 0 to ScanPathSection.Count - 1 do
    begin
      scanpath := MLCadIni.ReadString('SCAN_ORDER', ScanPathSection[i], '');
      // strip out the SHOW or HIDE command
      scanpath := RightStr(scanpath, Length(scanpath) - 5);
      SearchPath := SearchPathsList.FindCaption(0, scanpath, False, True, True);
      if not Assigned(SearchPath) and
         (Pos('<LDRAWDIR>', scanpath) = 0) and
         (scanpath <> LDrawBasePath + PathDelim + 'parts') and
         (scanpath <> LDrawBasePath + PathDelim + 'parts' + PathDelim + 's') and
         (scanpath <> LDrawBasePath + PathDelim + 'p') and
         (scanpath <> LDrawBasePath + PathDelim + 'p' + PathDelim + '48') and
         DirectoryExists(scanpath) then
      begin
        SearchPath := SearchPathsList.Items.Add;
        SearchPath.Caption := scanpath;
      end;
    end;
    ScanPathSection.Free;
    MLCadIni.Free;
  end;
  UpdateControls;
end;

procedure TLDDPOptionsForm.btnPathDownClick(Sender: TObject);

var
  SearchPath: TListItem;

begin
  if Assigned(SearchPathsList.Selected) and
     (SearchPathsList.Selected.Index < SearchPathsList.Items.Count - 1) then
  begin
    SearchPath := SearchPathsList.Items.Insert(SearchPathsList.Selected.Index + 2);
    SearchPath.Caption := SearchPathsList.Selected.Caption;
    SearchPathsList.Selected.Free;
    SearchPathsList.Selected := SearchPath;
  end;
  UpdateControls;
end;

procedure TLDDPOptionsForm.btnPathUpClick(Sender: TObject);

var
  SearchPath: TListItem;

begin
  if Assigned(SearchPathsList.Selected) and
     (SearchPathsList.Selected.Index > 0) then
  begin
    SearchPath := SearchPathsList.Items.Insert(SearchPathsList.Selected.Index - 1);
    SearchPath.Caption := SearchPathsList.Selected.Caption;
    SearchPathsList.Selected.Free;
    SearchPathsList.Selected := SearchPath;
  end;
  UpdateControls;
end;

procedure TLDDPOptionsForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  UpdateOptions;
  UpdateSearchPathList;
end;

procedure TLDDPOptionsForm.FormCreate(Sender: TObject);
var
  i: Integer;

begin
  FLDDPOptions := TLDDPOptions.Create;
  FLoadingStyle := False;

  SetButtonIcon(btnPathUp, IconArrowUp);
  SetButtonIcon(btnPathDown, IconArrowDown);
  SetButtonIcon(btnColorRestore, IconReset);
  LoadOptionImages;

  InterfaceScaleBox.Items.Clear;
  InterfaceScaleBox.Items.Add('Automatic (' + IntToStr(AutomaticInterfaceScale) + ' %)');
  for i := Low(InterfaceScaleChoices) + 1 to High(InterfaceScaleChoices) do
    InterfaceScaleBox.Items.Add(IntToStr(InterfaceScaleChoices[i]) + ' %');

  // The fonts and the names of the editor styles
  FontBox.Items.Assign(Screen.Fonts);
  AttrList.Items.Clear;
  for i := LDRAW_STYLE_FIRST to LDRAW_STYLE_LAST do
    AttrList.Items.Add(LDrawStyleNames[i]);

  // A combo box reports a new selection through OnChange
  FontBox.OnChange := ValueChange;
  FontSize.OnChange := ValueChange;
  ForeColor.OnChange := ValueChange;
  BackColor.OnChange := ValueChange;

  edExternal.OnButtonClick := edExternalButtonClick;
  {$IFDEF MSWINDOWS}
  edExternal.Filter := 'Programs (*.exe)|*.exe|All files (*.*)|*.*';
  {$ELSE}
  edExternal.Filter := 'All files (*)|*';
  {$ENDIF}
end;

procedure TLDDPOptionsForm.FormDestroy(Sender: TObject);
begin
  LDDPOptions.Free;
end;

procedure TLDDPOptionsForm.FormShow(Sender: TObject);
begin
  LoadFormValues;
  if SearchPathsList.Items.Count > 0 then
    SearchPathsList.Selected := SearchPathsList.Items[0];
  UpdateControls;
  UpdateSearchPathList;
  MainPages.ActivePage := tsExternal;
end;

procedure TLDDPOptionsForm.SearchPathsListSelectItem(Sender: TObject; Item: TListItem;
  Selected: Boolean);
begin
  edSearchPath.Text := Item.Caption;
end;

procedure TLDDPOptionsForm.UpdateSearchPathList;

var
  i: Integer;
  
begin
  LDDPOptions.SearchPaths.Clear;
      
  for i := 0 to SearchPathsList.Items.Count - 1 do
    LDDPOptions.SearchPaths.Add(SearchPathsList.Items[i].Caption);
end;

procedure TLDDPOptionsForm.ValueChange(Sender: TObject);
begin
  AssignValuesToHighligher(AttrList.ItemIndex)
end;

end.
