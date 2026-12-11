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
unit MainFrm;

interface

uses
  Dialogs, ExtCtrls, Menus, ImgList, Controls, Classes, ActnList, ComCtrls,
  LCLType, LCLIntf, Graphics, Forms, SysUtils, Types, StdCtrls, Buttons,
  Generics.Collections, SynEdit, SynEditTypes, SynHighlighterLDraw,
  LDDPEditor, lddpoptions, LDDPHelperTypes, LDDPInterface;

type
  TLDDPMain = class(TLDDPForm)
    acCommentBlock: TAction;
    acCommentBlock1: TMenuItem;
    acDecIndent: TAction;
    acEditCopy: TAction;
    acEditCut: TAction;
    acEditPaste: TAction;
    acFileExit: TAction;
    acFileNew: TAction;
    acFileRevert: TAction;
    acFileSave: TAction;
    acFind: TAction;
    acFindNext: TAction;
    acHomepage: TAction;
    acincIndent: TAction;
    acInline: TAction;
    acInsertPartHeader: TAction;
    acInsertHistoryStatement: TAction;
    acLDView: TAction;
    acMLCad: TAction;
    acMRUList: TAction;
    acOptions: TAction;
    acRedo: TAction;
    acReplace: TAction;
    acReplaceColor: TAction;
    acSelectAll: TAction;
    MainFormActions: TActionList;
    acTrimLines: TAction;
    acUncommentBlock: TAction;
    acUncommentBlock1: TMenuItem;
    acUndo: TAction;
    acUserDefined: TAction;
    btPolling: TToolButton;
    ChangeColor1: TMenuItem;
    ControlBar1: TCoolBar;
    Cut1: TMenuItem;
    pmuEditing: TMenuItem;
    pmuExternalPrograms: TMenuItem;
    pmuFile: TMenuItem;
    HelpAbout: TAction;
    ProgramIcons: TImageList;
    InlinePart1: TMenuItem;
    Insert2: TMenuItem;
    MenuItem2: TMenuItem;
    mnuEnablePolling: TMenuItem;
    mnuPollToSelected: TMenuItem;
    N5: TMenuItem;
    N8: TMenuItem;
    N10: TMenuItem;
    Paste1: TMenuItem;
    EditorPopupMenu: TPopupMenu;
    PollingMenuList: TPopupMenu;
    ToolbarPopupMenu: TPopupMenu;
    mnuPollEvery5sec: TMenuItem;
    mnuPollEvery1sec: TMenuItem;
    mnuPollevery2sec: TMenuItem;
    StandardPartHeader2: TMenuItem;
    StatusBar: TStatusBar;
    PollTimer: TTimer;
    tbrFile: TToolBar;
    tbrExternalPrograms: TToolBar;
    tbrEditing: TToolBar;
    ToolButton1: TToolButton;
    ToolButton10: TToolButton;
    ToolButton11: TToolButton;
    ToolButton13: TToolButton;
    ToolButton14: TToolButton;
    ToolButton15: TToolButton;
    ToolButton16: TToolButton;
    tbUserDefined: TToolButton;
    ToolButton28: TToolButton;
    ToolButton32: TToolButton;
    ToolButton4: TToolButton;
    ToolButton8: TToolButton;
    TrimLines2: TMenuItem;
    UpdateHeader2: TMenuItem;
    OpenFileDialog: TOpenDialog;
    SaveFileDialog: TSaveDialog;
    acFileOpen: TAction;
    acFileSaveAs: TAction;
    acFilePrint: TAction;
    acFileCloseAll: TAction;
    MainMenu1: TMainMenu;
    File1: TMenuItem;
    FileNewItem: TMenuItem;
    FileOpenItem: TMenuItem;
    FileCloseItem: TMenuItem;
    CloseAll1: TMenuItem;
    FileSaveItem: TMenuItem;
    FileSaveAsItem: TMenuItem;
    Print1: TMenuItem;
    Revert1: TMenuItem;
    N2: TMenuItem;
    LastOpen1: TMenuItem;
    N1: TMenuItem;
    FileExitItem: TMenuItem;
    Edit1: TMenuItem;
    Undo1: TMenuItem;
    Redo1: TMenuItem;
    N4: TMenuItem;
    CutItem: TMenuItem;
    CopyItem: TMenuItem;
    PasteItem: TMenuItem;
    SelectAll1: TMenuItem;
    Toolbars: TMenuItem;
    mnuFile: TMenuItem;
    mnuEditing: TMenuItem;
    mnuExternalPrograms: TMenuItem;
    N3: TMenuItem;
    miMiscOptions: TMenuItem;
    Insert1: TMenuItem;
    Find1: TMenuItem;
    FindNext1: TMenuItem;
    Replace1: TMenuItem;
    ChangeColor2: TMenuItem;
    Tools1: TMenuItem;
    StandardPartHeader1: TMenuItem;
    UpdateHeader1: TMenuItem;
    ExternalPrograms1: TMenuItem;
    acLDView1: TMenuItem;
    acMLCad1: TMenuItem;
    mnuUserDefined: TMenuItem;
    InlinePart2: TMenuItem;
    Help1: TMenuItem;
    HelpAboutItem: TMenuItem;
    LDDPHomepage1: TMenuItem;
    ReverseWinding1: TMenuItem;
    acReverseWinding: TAction;
    ReverseWinding2: TMenuItem;
    ErrorCheck1: TMenuItem;
    N7: TMenuItem;
    View1: TMenuItem;
    MarkAll1: TMenuItem;
    UnmarkAll2: TMenuItem;
    MarkAllofSelectedType1: TMenuItem;
    UnmarkAllofSelectedType2: TMenuItem;
    N18: TMenuItem;
    AutofixSelectedError1: TMenuItem;
    N19: TMenuItem;
    AutofixAllMarkedErrorsofSelectedType1: TMenuItem;
    AutofixAllMarkedErrors1: TMenuItem;
    N20: TMenuItem;
    AutofixAllErrorsofSelectedType1: TMenuItem;
    AutofixAllErrors1: TMenuItem;
    N21: TMenuItem;
    E1: TMenuItem;
    N22: TMenuItem;
    ProcessthroughLSynth1: TMenuItem;
    acLSynth: TAction;
    GenrateBendibleObject1: TMenuItem;
    acBendableObject: TAction;
    acAutoRound: TAction;
    AutoRoundSelection1: TMenuItem;
    AutoRoundSelection2: TMenuItem;
    GenerateBendibleObject1: TMenuItem;
    acSortSelection: TAction;
    N14: TMenuItem;
    CopyErrorListToClipboard1: TMenuItem;
    mnuMeta: TMenuItem;
    mnuMeta2: TMenuItem;
    acTriangleCombine: TAction;
    CombineTrianglesIntoQuad1: TMenuItem;
    CombineTrianglesIntoQuad2: TMenuItem;
    SortByPosition1: TMenuItem;
    acRandomizeColors: TAction;
    RandomizeColorsinSelection1: TMenuItem;
    RandomizeColorsinSelection2: TMenuItem;
    mnuPollOnRequest: TMenuItem;
    acMirrorX: TAction;
    acMirrorY: TAction;
    acMirrorZ: TAction;
    Mirror1: TMenuItem;
    XAxis1: TMenuItem;
    YAxis1: TMenuItem;
    ZAxis1: TMenuItem;
    N13: TMenuItem;
    MirrorLineOn1: TMenuItem;
    XAxis2: TMenuItem;
    YAxis2: TMenuItem;
    ZAxis2: TMenuItem;
    tbrColorReplace: TToolBar;
    mnuColorReplace: TMenuItem;
    acColorReplaceShortcut: TAction;
    tbnColor0: TToolButton;
    tbnColor1: TToolButton;
    tbnColor2: TToolButton;
    tbnColor3: TToolButton;
    tbnColor4: TToolButton;
    tbnColor5: TToolButton;
    tbnColor6: TToolButton;
    tbnColor7: TToolButton;
    tbnColor8: TToolButton;
    tbnColor9: TToolButton;
    tbnColor10: TToolButton;
    tbnColor11: TToolButton;
    tbnColor12: TToolButton;
    tbnColor13: TToolButton;
    tbnColor14: TToolButton;
    tbnColor15: TToolButton;
    ExternalMenuList: TPopupMenu;
    pmuColorReplace: TMenuItem;
    acSubFile: TAction;
    SubfileSelection1: TMenuItem;
    SubfileSelection2: TMenuItem;
    Sort1: TMenuItem;
    EditorOptions1: TMenuItem;
    acEditorOptions: TAction;
    acErrorList: TAction;
    mnuErrorList: TMenuItem;
    acFileClose: TAction;
    tbrTools: TToolBar;
    ToolButton35: TToolButton;
    ToolButton36: TToolButton;
    ToolButton37: TToolButton;
    ToolButton38: TToolButton;
    ToolButton43: TToolButton;
    ToolButton12: TToolButton;
    mnuTools: TMenuItem;
    pmuTools: TMenuItem;
    ToolButton17: TToolButton;
    ToolButton18: TToolButton;
    ToolButton19: TToolButton;
    ToolButton2: TToolButton;
    MirrorMenuList: TPopupMenu;
    XAxis3: TMenuItem;
    YAxis3: TMenuItem;
    ZAxis3: TMenuItem;
    mnuPollOnCustomInterval: TMenuItem;
    Search1: TMenuItem;
    acMoveXPos: TAction;
    acMoveXNeg: TAction;
    acMoveYPos: TAction;
    acMoveYNeg: TAction;
    acMoveZPos: TAction;
    acMoveZNeg: TAction;
    acMoveRotXPos: TAction;
    acMoveRotXNeg: TAction;
    acMoveRotYPos: TAction;
    acMoveRotYNeg: TAction;
    acMoveRotZPos: TAction;
    acMoveRotZNeg: TAction;
    acSaveAll: TAction;
    tbrMovement: TToolBar;
    ToolButton7: TToolButton;
    ToolButton29: TToolButton;
    ToolButton42: TToolButton;
    ToolButton45: TToolButton;
    ToolButton46: TToolButton;
    ToolButton47: TToolButton;
    ToolButton48: TToolButton;
    ToolButton49: TToolButton;
    ToolButton50: TToolButton;
    ToolButton51: TToolButton;
    ToolButton52: TToolButton;
    ToolButton53: TToolButton;
    ToolButton20: TToolButton;
    ToolButton21: TToolButton;
    ToolButton22: TToolButton;
    ToolButton23: TToolButton;
    ToolButton25: TToolButton;
    ToolButton26: TToolButton;
    ToolButton55: TToolButton;
    ToolButton56: TToolButton;
    ToolButton5: TToolButton;
    mnuMovement: TMenuItem;
    pmuMovement: TMenuItem;
    acViewFileToolbar: TAction;
    acViewToolsToolbar: TAction;
    acViewExternalProgramToolbar: TAction;
    acViewMovementToolbar: TAction;
    acViewEditToolbar: TAction;
    acViewColorReplaceToolbar: TAction;
    IncreaseIndent1: TMenuItem;
    DecreaseIndent1: TMenuItem;
    Comment2: TMenuItem;
    Uncomment2: TMenuItem;
    rimBlankLines1: TMenuItem;
    tbrGrid: TToolBar;
    ToolButton6: TToolButton;
    ToolButton24: TToolButton;
    ToolButton33: TToolButton;
    acMoveGridFine: TAction;
    acMoveGridMedium: TAction;
    acMoveGridCoarse: TAction;
    acViewGridToolbar: TAction;
    N11: TMenuItem;
    Move1: TMenuItem;
    Rotate1: TMenuItem;
    RotateX1: TMenuItem;
    X1: TMenuItem;
    Y1: TMenuItem;
    Y2: TMenuItem;
    Z1: TMenuItem;
    Z2: TMenuItem;
    RotateX2: TMenuItem;
    RotateX3: TMenuItem;
    RotateY1: TMenuItem;
    RotateY2: TMenuItem;
    RotateZ1: TMenuItem;
    RotaeZ1: TMenuItem;
    GridGranularity1: TMenuItem;
    ModelTree1: TMenuItem;
    MediumGrid1: TMenuItem;
    FineGrid1: TMenuItem;
    N12: TMenuItem;
    acMoveSnapToGrid: TAction;
    SnaptoGrid1: TMenuItem;
    Movement1: TMenuItem;
    N9: TMenuItem;
    N15: TMenuItem;
    acPollEnablePolling: TAction;
    acPollToSelectedLine: TAction;
    acPoll1Second: TAction;
    acPoll2Seconds: TAction;
    acPoll5Seconds: TAction;
    acPollOnDemand: TAction;
    acPollCustom: TAction;
    Polling1: TMenuItem;
    EnablePolling1: TMenuItem;
    PollToSelectedLine1: TMenuItem;
    N6: TMenuItem;
    N1SecondPollInterval1: TMenuItem;
    N2SecondsPollInterval1: TMenuItem;
    N5SecondsPollInterval1: TMenuItem;
    CustomPollInterval1: TMenuItem;
    CustomPollInterval2: TMenuItem;
    PluginMenu: TMenuItem;
    acFindDown: TAction;
    acFindUp: TAction;
    acFindReset: TAction;
    acFindClose: TAction;
    ControlBar2: TPanel;
    FindToolbar: TToolBar;
    FindComboBox: TComboBox;
    ToolButton3: TToolButton;
    ToolButton27: TToolButton;
    ToolButton31: TToolButton;
    ToolButton34: TToolButton;
    ToolButton39: TToolButton;
    ToolButton30: TToolButton;
    DocTabBar: TTabControl;
    ToolButton40: TToolButton;
    acMoveGridCustom: TAction;
    TabImages: TImageList;
    procedure acHomepageExecute(Sender: TObject);
    procedure acLDViewExecute(Sender: TObject);
    procedure acMLCadExecute(Sender: TObject);
    procedure acUserDefinedExecute(Sender: TObject);
    procedure PluginClick(Sender: TObject);
    procedure acOptionsExecute(Sender: TObject);
    procedure acInlineExecute(Sender: TObject);
    procedure acCommentBlockExecute(Sender: TObject);
    procedure acDecIndentExecute(Sender: TObject);
    procedure acEditCopyExecute(Sender: TObject);
    procedure acEditCutExecute(Sender: TObject);
    procedure acEditPasteExecute(Sender: TObject);
    procedure acFileExitExecute(Sender: TObject);
    procedure acFileNewExecute(Sender: TObject);
    procedure acFileRevertExecute(Sender: TObject);
    procedure acFileSaveExecute(Sender: TObject);
    procedure acFindExecute(Sender: TObject);
    procedure acFindNextExecute(Sender: TObject);
    procedure acincIndentExecute(Sender: TObject);
    procedure acInsertPartHeaderExecute(Sender: TObject);
    procedure acInsertHistoryStatementExecute(Sender: TObject);
    procedure acMRUListExecute(Sender: TObject);
    procedure acRedoExecute(Sender: TObject);
    procedure acReplaceColorExecute(Sender: TObject);
    procedure acReplaceExecute(Sender: TObject);
    procedure acSelectAllExecute(Sender: TObject);
    procedure acTrimLinesExecute(Sender: TObject);
    procedure acUncommentBlockExecute(Sender: TObject);
    procedure acUndoExecute(Sender: TObject);
    procedure btPollingClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure HelpAboutExecute(Sender: TObject);
    procedure PollTimerTimer(Sender: TObject);
    procedure acFileSaveAsExecute(Sender: TObject);
    procedure acFileOpenExecute(Sender: TObject);
    procedure acFileCloseAllExecute(Sender: TObject);
    procedure acReverseWindingExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acLSynthExecute(Sender: TObject);
    procedure acBendableObjectExecute(Sender: TObject);
    procedure acAutoRoundExecute(Sender: TObject);
    procedure MetaMenuClick(Sender: TObject);
    procedure acTriangleCombineExecute(Sender: TObject);
    procedure acRandomizeColorsExecute(Sender: TObject);
    procedure acMirrorExecute(Sender: TObject);
    procedure acColorReplaceShortcutExecute(Sender: TObject);
    procedure tbUserDefinedClick(Sender: TObject);
    procedure acSubFileExecute(Sender: TObject);
    procedure acSortSelectionExecute(Sender: TObject);
//    procedure acEditorOptionsExecute(Sender: TObject);
    procedure acErrorListExecute(Sender: TObject);
    procedure acFileCloseExecute(Sender: TObject);
    procedure AppInstCmdLineReceived(Sender: TObject;
      CmdLine: TStrings);
    procedure acFilePrintExecute(Sender: TObject);
    procedure acSaveAllExecute(Sender: TObject);
    procedure acViewFileToolbarExecute(Sender: TObject);
    procedure acViewToolsToolbarExecute(Sender: TObject);
    procedure acViewExternalProgramToolbarExecute(Sender: TObject);
    procedure acViewMovementToolbarExecute(Sender: TObject);
    procedure acViewEditToolbarExecute(Sender: TObject);
    procedure acViewColorReplaceToolbarExecute(Sender: TObject);
    procedure acMoveXPosExecute(Sender: TObject);
    procedure acMoveXNegExecute(Sender: TObject);
    procedure acMoveYPosExecute(Sender: TObject);
    procedure acMoveYNegExecute(Sender: TObject);
    procedure acMoveZPosExecute(Sender: TObject);
    procedure acMoveZNegExecute(Sender: TObject);
    procedure acMoveRotXPosExecute(Sender: TObject);
    procedure acMoveRotXNegExecute(Sender: TObject);
    procedure acMoveRotYPosExecute(Sender: TObject);
    procedure acMoveRotYNegExecute(Sender: TObject);
    procedure acMoveRotZPosExecute(Sender: TObject);
    procedure acMoveRotZNegExecute(Sender: TObject);
    procedure acViewGridToolbarExecute(Sender: TObject);
    procedure acMoveGridCoarseExecute(Sender: TObject);
    procedure acMoveGridMediumExecute(Sender: TObject);
    procedure acMoveGridFineExecute(Sender: TObject);
    procedure SetPollTime(Sender: TObject);
    procedure acPollEnablePollingExecute(Sender: TObject);
    procedure acPollToSelectedLineExecute(Sender: TObject);
    procedure acPollOnDemandExecute(Sender: TObject);
    procedure acMoveSnapToGridExecute(Sender: TObject);
    procedure acFindDownExecute(Sender: TObject);
    procedure acFindUpExecute(Sender: TObject);
    procedure acFindResetExecute(Sender: TObject);
    procedure acFindCloseExecute(Sender: TObject);
    procedure DocTabBarChange(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormDropFiles(Sender: TObject; const FileNames: array of string);
    procedure acMoveGridCustomExecute(Sender: TObject);
    procedure FormActivate(Sender: TObject);

  private
    Initialized: Boolean;
    Closing: Boolean;
    UpdatingUI: Boolean;
    Metas: string;
    SearchOptions: TSynSearchOptions;

    procedure LoadPlugins;
    function CreateEditor: TLDDPEditor;
    procedure ActivateDoc(Index: Integer);
    procedure SelectDoc(Index: Integer);
    procedure UpdateUI;
    procedure CheckExternalChanges;
    procedure SetToolbarVisible(Toolbar: TToolBar; AVisible: Boolean);
    procedure SetupIcons;
    procedure UpdateToolbarBands;
    procedure editorStatusChange(Sender: TObject; Changes: TSynStatusChanges);
    procedure editorReplaceText(Sender: TObject; const ASearch, AReplace: string;
      Line, Column: Integer; var ReplaceAction: TSynReplaceAction);

  protected
    procedure AppInitialize;
    function tempFileName(index: Integer): string;
    function ParseExternalPath(const ExternalPath: string): string;
    procedure SetKeyWordList;
    procedure MakeExternalPrograms;
    procedure MakeColorBar;
    procedure BuildMetaMenu;
    function CloseTabQuery(const FileName: string): TModalResult;

  public
    PluginActionList: TActionList;
    DocPointerList: TList<PEditorDoc>;
    // The program options. Every editor shares this one object
    Options: TLDDPOptions;
    LDrawSyn: TSynLDrawSyn;
    strChangedCompleteText, strChangedSelText: string;
    // The editor of the active document, nil when no document is open
    function editor: TLDDPEditor;
    procedure OpenFile(filename: string; Revert: Boolean = false);
    procedure CloseFile(DocNumber: Integer);
    procedure SaveFile(DocNumber: Integer);
    procedure UpdateMRU(NewFileName: TFileName = '');
    procedure LoadFormValues;
    procedure SaveFormValues;
    procedure FindText(SearchText: string);
  end;

const
  sUntitled = '<Untitled.dat>';

var
  LDDPMain: TLDDPMain;

implementation

{$R *.lfm}

uses
  AboutDlg, BezWindow, SortDlg, Splash, ColorReplaceFrm, LDDPIcons,
  SubpartForm, platformspecific, OptionsFrm, FileUtil, Math,
  DATModel, DATUtils, DATCheck, DATErrorFix,
  StrUtils, IniFiles, DATColour, ReplaceDlg, commonprocs,
  LCLProc, DATBase;

const
  // The section of LDDP.ini that holds the options
  OptionsSection = 'LDDP Options';
  // 2.1.0 named that section after its version
  OptionsSection210 = 'LDDP Options 2.1.0.0';

function OptionsSectionToLoad(const IniFileName: string): string;
// The section to load the options from: the one of 2.1.0 as long as the
// options have not been saved in their own section yet
var
  IniFile: TIniFile;

begin
  Result := OptionsSection;
  IniFile := TIniFile.Create(IniFileName);
  try
    if not IniFile.SectionExists(OptionsSection) and
       IniFile.SectionExists(OptionsSection210) then
      Result := OptionsSection210;
  finally
    IniFile.Free;
  end;
end;

// Document handling

function TLDDPMain.editor: TLDDPEditor;
begin
  if Assigned(DocPointerList) and (DocTabBar.TabIndex >= 0) and
     (DocTabBar.TabIndex < DocPointerList.Count) then
    Result := DocPointerList[DocTabBar.TabIndex]^.Editor
  else
    Result := nil;
end;

function TLDDPMain.CreateEditor: TLDDPEditor;
// Every document has an editor of its own. Only the active one is visible
begin
  Result := TLDDPEditor.Create(Self);
  Result.Visible := False;
  Result.Parent := DocTabBar;
  Result.Align := alClient;
  Result.BorderStyle := bsNone;
  Result.LDDPOptions := Options;
  Result.Highlighter := LDrawSyn;
  Result.PopupMenu := EditorPopupMenu;
  Result.OnStatusChange := editorStatusChange;
  Result.OnReplaceText := editorReplaceText;
  Result.SetEditorOptions;
  if acMoveGridFine.Checked then
    Result.GridSetting := gsFine
  else if acMoveGridMedium.Checked then
    Result.GridSetting := gsMedium
  else if acMoveGridCustom.Checked then
    Result.GridSetting := gsCustom
  else
    Result.GridSetting := gsCoarse;
end;

procedure TLDDPMain.ActivateDoc(Index: Integer);
// Show the editor of the given document and hide all others
var
  i: Integer;

begin
  for i := 0 to DocPointerList.Count - 1 do
    DocPointerList[i]^.Editor.Visible := i = Index;
  if Assigned(editor) and Visible and editor.CanFocus then
    editor.SetFocus;
  UpdateUI;
end;

procedure TLDDPMain.SelectDoc(Index: Integer);
// Make the given document the active one
begin
  if (Index < 0) or (Index >= DocPointerList.Count) then
    Exit;
  if DocTabBar.TabIndex <> Index then
    DocTabBar.TabIndex := Index;
  ActivateDoc(Index);
end;

procedure TLDDPMain.SetToolbarVisible(Toolbar: TToolBar; AVisible: Boolean);
// Show or hide a toolbar together with the band that holds it
var
  i: Integer;

begin
  Toolbar.Visible := AVisible;
  for i := 0 to ControlBar1.Bands.Count - 1 do
    if ControlBar1.Bands[i].Control = Toolbar then
      ControlBar1.Bands[i].Visible := AVisible;
end;

// General Editor Actions

procedure TLDDPMain.acEditCutExecute(Sender: TObject);
// Cut text
begin
  editor.CutToClipboard;
end;

procedure TLDDPMain.acEditCopyExecute(Sender: TObject);
// Copy text
begin
  editor.CopyToClipboard;
end;

procedure TLDDPMain.acEditPasteExecute(Sender: TObject);
// Paste text
begin
  editor.PasteFromClipboard;
end;

procedure TLDDPMain.acUndoExecute(Sender: TObject);
// Undo
begin
  editor.Undo;
end;

procedure TLDDPMain.acRedoExecute(Sender: TObject);
// Redo
begin
  editor.Redo;
end;

procedure TLDDPMain.acIncIndentExecute(Sender: TObject);
// Indent line/selection based on tabWidth
begin
  editor.IndentSelection;
end;

procedure TLDDPMain.acDecIndentExecute(Sender: TObject);
// Un-indent line/selection based on tabWidth
begin
  editor.UnindentSelection;
end;

procedure TLDDPMain.acInsertPartHeaderExecute(Sender: TObject);
// Insert standard LDraw part header
var
  HeaderText: string;

begin
  HeaderText := '0 Part name'+ #13#10 +
                '0 Name: ' + ExtractFileName(DocPointerList[DocTabBar.TabIndex]^.FileName) + #13#10 +
                '0 Author: ' + Options.Username;
  if Options.UserPTName <> '' then
    HeaderText := HeaderText + ' [' + Options.UserPTName + ']';

  HeaderText := HeaderText + #13#10 + '0 !LDRAW_ORG Unofficial Part';

  editor.InsertLine(0, HeaderText);
end;

procedure TLDDPMain.acInsertHistoryStatementExecute(Sender: TObject);
// Insert standard update line
begin
  editor.InsertLine(editor.CaretY - 1,
               '0 !HISTORY ' + FormatDateTime('yyyy-mm-dd', Now) + ' [' +
               Options.Username + '] Update description');
end;

procedure TLDDPMain.acCommentBlockExecute(Sender: TObject);
// Comment selected text
begin
  editor.CommentSelection;
end;

procedure TLDDPMain.acUncommentBlockExecute(Sender: TObject);
// Uncomment selected text
begin
  editor.UncommentSelection;
end;

procedure TLDDPMain.acTrimLinesExecute(Sender: TObject);
// Trim empty Lines
var
  j:integer;
  trimtext: TStringList;
  startline, endline: Integer;

begin
  //Expand Selection block
  editor.ExpandSelection(startline, endline);

  trimtext := TStringList.Create;
  trimtext.Text := editor.SelText;

  for j := trimtext.Count - 1 downto 0 do
    if IsBlankLine(trimtext[j]) then
      trimtext.Delete(j);

  editor.SelText := StripEndingCRLF(trimtext.Text);

  editor.SelectLines(startline, endline);
  trimtext.Free;
end;

procedure TLDDPMain.acInlineExecute(Sender: TObject);
// Inline - Transform a subfile command into an expanded list of the subfiles contents
var
  i: Integer;
  DATModel1: TDATModel;

begin
  DATModel1 := LDDPCreateDATModel;

  editor.ExpandSelection(i, i);

  DATModel1.FilePath := ExtractFilePath(DocPointerList[DocTabBar.TabIndex]^.FileName);
  DATModel1.ModelText := editor.SelText;

  for i := DATModel1.Count - 1 downto 0 do
    if DATModel1[i] is TDATSubPart then
    begin
      DATModel1.Insert(i,'');
      DATModel1.Insert(i,'0 Inlined with LDraw Design Pad');
      DATModel1.Insert(i,'0 Original Line: ' + DATModel1[i+2].DATString );
      DATModel1.Insert(i+4, '0 End of Inlined Part');
      DATModel1.Insert(i+5, '');
      DATModel1.InlinePart(i+3, Options.SearchPaths);
    end;

  editor.SelText := DATModel1.ModelText;

  DATModel1.Free;
end;

procedure TLDDPMain.acSelectAllExecute(Sender: TObject);
// Select all text
begin
  editor.SelectAll;
end;

procedure TLDDPMain.acReverseWindingExecute(Sender: TObject);
// Reverse the winding of a block of text
begin
  editor.ReverseWinding;
end;

procedure TLDDPMain.acTriangleCombineExecute(Sender: TObject);
// Combine 2 triangle commands into a quad command
// Also checks for non coplanarity and issues a warning
var
  DModel: TDATModel;
  i, j, startline, endline: Integer;
  quad: TDATQuad;
  line1, line2: TDATGeometric;
  errorlist: TObjectList<TDATError>;
  DoNotCombine: Boolean;

begin
  DModel := LDDPCreateDATModel;
  line1 := TDATTriangle.Create;
  line2 := TDATTriangle.Create;

  editor.ExpandSelection(startline, endline);
  DModel.ModelText := editor.SelText;

  i := 0;

  if DModel.Count >= 2 then
    while i < DModel.Count do
    begin
      if i <= DModel.Count - 2 then
        if (DModel[i] is TDATTriangle) and (DModel[i+1] is TDATTriangle) then
        begin
          line1.DATString := DModel[i].DATString;
          line2.DATString := DModel[i+1].DATString;
          quad := CombineGeometrics(line1, line2);
          if Assigned(quad) then
          begin
            errorlist := L3CheckLine(quad.DATString);
            DoNotCombine := False;
            if errorlist.Count > 0 then
            begin
              for j := 0 to errorlist.Count - 1 do
                if errorlist[j].ErrorType = deBowtieQuad1423 then
                  FixBowtieQuad1423(quad)
                else if errorlist[j].ErrorType = deBowtieQuad1243 then
                  FixBowtieQuad1243(quad);
              errorlist := L3CheckLine(quad.DATString);
              for j := 0 to errorlist.Count - 1 do
                if (errorlist[j].ErrorType = deQuadCollinear) or
                   (errorlist[j].ErrorType = deNonCoplanerVerticesNormAngle) or
                   (errorlist[j].ErrorType = deConcaveQuadSplit24) or
                   (errorlist[j].ErrorType = deConcaveQuadSplit13) then
                  case MessageDlg('Combining these triangles:' + #13#10 +
                                    line1.DATString + ' (Line: ' + IntToStr(startline + i + 1) + ')' + #13#10 +
                                    line2.DATString + ' (Line: ' + IntToStr(startline + i + 2) + ')' + #13#10 +
                                    'gives the following error:' + #13#10 +
                                    GetErrorString(errorlist[j] as TDATError) + #13#10 + #13#10 +
                                    'Combine anyway?', mtWarning, [mbYes, mbNo, mbAbort], 0, mbNo) of
                    mrNo:
                    begin
                      DoNotCombine := True;
                      Break;
                    end;
                    mrYes: DoNotCombine := False;
                    mrAbort:
                    begin
                      DModel.Free;
                      line1.Free;
                      line2.Free;
                      errorlist.Free;
                      Exit;
                    end;
                    else DoNotCombine := True;
                  end;
              errorlist.Free;
            end;

            if not DoNotCombine then
            begin
              DModel.Insert(i, quad.DATString);
              DModel.Delete(i+1);
              DModel.Delete(i+1);
            end;
          end;
        end;
      inc(i);
    end;
  editor.SelText := DModel.ModelText;
  DModel.Free;
  line1.Free;
  line2.Free;
end;

procedure TLDDPMain.acSubFileExecute(Sender: TObject);
// Save a block of text as a separate file and add the appropriate subfile line
var
  SubFileDlg: TLDDPSubFileDlg;

begin
  SubFileDlg := TLDDPSubFileDlg.Create(Application);
  try
    SubFileDlg.ShowModal;
  finally
    SubFileDlg.Free;
  end;
end;

// External Program actions

procedure TLDDPMain.acLDViewExecute(Sender: TObject);
// Execute LDView with active file
var
  LDView: string;

begin
  LDView := FindProgram(Options.LDViewPath, LDViewNames);
  if LDView = '' then
  begin
    MessageDlg('You have to specify a valid path to LDView first!', mtError, [mbOK], 0);
    acOptionsExecute(Sender);
    Exit;
  end;
  editor.SaveToFile(tempFileName(DocTabBar.TabIndex));
  DoProgram(LDView, ['-Poll=3', tempFileName(DocTabBar.TabIndex)], SW_SHOWNA, False);
end;

procedure TLDDPMain.acMLCadExecute(Sender: TObject);
// Execute MLCad with active file
var
  MLCad: string;

begin
  if editor.Modified then
    if MessageDlg('File has been modified. ' + #13#10 +
                    'Do you want to save and then view the file in MLCad ' + #13#10 +
                    'or cancel the operation?', mtWarning, [mbOK, mbCancel], 0) = mrCancel then
      Exit;
  acFileSaveExecute(Sender);
  MLCad := FindProgram(Options.MLCadPath, MLCadNames);
  if MLCad = '' then
  begin
    MessageDlg('You have to specify a valid path to MLCad first!', mtError, [mbOK], 0);
    acOptionsExecute(Sender);
    Exit;
  end;
  DoProgram(MLCad, [DocPointerList[DocTabBar.TabIndex]^.Filename], SW_SHOWNA, False);
end;

procedure TLDDPMain.acUserDefinedExecute(Sender: TObject);
// Execute user defined program with active file
var
  opt: byte;
  ExProgram: TStringList;
  ProgramFile, CommandLine: string;

begin
  ExProgram := TStringList.Create;
  try
    ExProgram.CommaText := Options.ExternalProgramList[(Sender as TAction).ActionComponent.Tag];
    while ExProgram.Count < 6 do
      ExProgram.Add('0');
    ProgramFile := Trim(ExProgram[1]);
    if not FileExists(ProgramFile) then
    begin
      MessageDlg('You have to specify a valid external program first!', mtError, [mbOK], 0);
      acOptionsExecute(Sender);
      Exit;
    end;
    case StrToIntDef(ExProgram[5], 0) of
      1: opt := SW_HIDE;
      2: opt := SW_SHOWNOACTIVATE;
      3: opt := SW_MAXIMIZE;
      else
        opt := SW_SHOWNORMAL;
    end;

    CommandLine := '"' + ProgramFile + '" ' + ParseExternalPath(Trim(ExProgram[2]));

    if StrToBoolDef(ExProgram[4], False) then
      ShowMessage(CommandLine);

    editor.SaveToFile(tempFilename(DocTabBar.TabIndex));
    DoCommand(CommandLine, opt, StrToBoolDef(ExProgram[3], False));
  finally
    ExProgram.Free;
  end;
end;

// File actions

procedure TLDDPMain.acFileNewExecute(Sender: TObject);
// Creates a new untitled document
var
  NewDoc: PEditorDoc;

begin
  NewDoc := New(PEditorDoc);
  NewDoc^.Editor := CreateEditor;
  NewDoc^.Filename := sUntitled;
  NewDoc^.FileAge := 0;
  DocPointerList.Add(NewDoc);

  DocTabBar.Tabs.Add(sUntitled);
  SelectDoc(DocTabBar.Tabs.Count - 1);

  NewDoc^.Editor.SetSavePoint;
  UpdateUI;
end;

procedure TLDDPMain.acFileOpenExecute(Sender: TObject);
// Opens chosen existing filenames in a new tab
var
  i: Integer;

begin
  if OpenFileDialog.Execute then
    for i := 0 to OpenFileDialog.Files.Count - 1 do
      OpenFile(OpenFileDialog.Files[i]);
end;

procedure TLDDPMain.acFilePrintExecute(Sender: TObject);
begin
//  printer.Title := TLDDPEditorDoc(DocTabBar.SelectedTab.Data).FileName;
//  printer.Print;
end;

procedure TLDDPMain.OpenFile(filename: string; Revert: Boolean = false);
// Open the specified file and set initial data
var
  i: Integer;

begin
  if FileExists(filename) then
  begin
    for i := 0 to DocTabBar.Tabs.Count - 1 do
    begin
      if DocPointerList[i]^.Filename = filename then
      begin
        SelectDoc(i);
        if (editor.Modified or Revert)
           and (MessageDlg('External changes detected' + #13#10 +
                           'Reload last saved version?' + #13#10 +
                           'All changes will be lost!',
                           mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
        begin
          editor.LoadFromFile(DocPointerList[DocTabBar.TabIndex]^.Filename);
          FileAge(DocPointerList[DocTabBar.TabIndex]^.Filename, DocPointerList[DocTabBar.TabIndex]^.FileAge);
          editor.SetSavePoint;
          UpdateUI;
        end;
        Exit;
      end;
    end;
    acFileNew.Execute;
    DocPointerList[DocTabBar.TabIndex]^.Filename := filename;
    DocTabBar.Tabs[DocTabBar.TabIndex] := ExtractFileName(filename);
    editor.LoadFromFile(filename);
    FileAge(DocPointerList[DocTabBar.TabIndex]^.Filename, DocPointerList[DocTabBar.TabIndex]^.FileAge);
    editor.SetSavePoint;
    UpdateMRU(filename);
    UpdateUI;
  end
  else
    MessageDlg('File ' + filename + ' not found', mtError, [mbOK], 0);
end;

procedure TLDDPMain.acFileSaveExecute(Sender: TObject);
// Save file to disk if it already exists otherwise run Save As
begin
  SaveFile(DocTabBar.TabIndex);
end;

procedure TLDDPMain.acFileSaveAsExecute(Sender: TObject);
// Saves a file to disk after asking for filename
begin
  SaveFileDialog.FileName := DocPointerList[DocTabBar.TabIndex]^.Filename;
  if SaveFileDialog.Execute then
  begin
    if ((DocPointerList[DocTabBar.TabIndex]^.Filename = sUntitled) or
        (DocPointerList[DocTabBar.TabIndex]^.Filename <> SaveFileDialog.FileName)) then
      UpdateMRU(SaveFileDialog.FileName);
    DocPointerList[DocTabBar.TabIndex]^.Filename := SaveFileDialog.FileName;
    DocTabBar.Tabs[DocTabBar.TabIndex] := ExtractFileName(DocPointerList[DocTabBar.TabIndex]^.Filename);
    SaveFile(DocTabBar.TabIndex);
  end;
end;

procedure TLDDPMain.acSaveAllExecute(Sender: TObject);
// Save all open documents
var
  i: Integer;

begin
   for i := DocTabBar.Tabs.Count - 1 downto 0 do
     SaveFile(i);
end;

procedure TLDDPMain.SaveFile(DocNumber: Integer);
// Save the file of the specified tab
var
  OldIndex: Integer;

begin
  OldIndex := DocTabBar.TabIndex;
  SelectDoc(DocNumber);
  if DocPointerList[DocNumber]^.Filename = sUntitled then
    acFileSaveAs.Execute
  else
  begin
    editor.SaveToFile(DocPointerList[DocNumber]^.Filename);
    FileAge(DocPointerList[DocNumber]^.Filename, DocPointerList[DocNumber]^.FileAge);
    editor.SetSavePoint;
  end;
  SelectDoc(OldIndex);
  UpdateUI;
end;

procedure TLDDPMain.acFileExitExecute(Sender: TObject);
// Close application
begin
  Close;
end;

procedure TLDDPMain.acFileRevertExecute(Sender: TObject);
// Reloads active document losing any changes
begin
    OpenFile(DocPointerList[DocTabBar.TabIndex]^.Filename, True);
end;

procedure TLDDPMain.acFileCloseAllExecute(Sender: TObject);
// Closes all open document tabs
var
  i: Integer;

begin
   for i:= DocTabBar.Tabs.Count - 1 downto 0 do
     CloseFile(i);
end;

procedure TLDDPMain.acFileCloseExecute(Sender: TObject);
// Close tab under cursor
begin
  CloseFile(DocTabBar.TabIndex);
end;

procedure TLDDPMain.CloseFile(DocNumber: Integer);

var
  OldIndex: Integer;
  Doc: PEditorDoc;

begin
  if (DocNumber < 0) or (DocNumber >= DocPointerList.Count) then
    Exit;

  OldIndex := DocTabBar.TabIndex;
  SelectDoc(DocNumber);

  if editor.Modified then
    case CloseTabQuery(DocPointerList[DocNumber]^.Filename) of
      mrYes: SaveFile(DocNumber);
      mrCancel: Exit;
    end;
  if FileExists(tempFilename(DocNumber)) then
    DeleteFile(tempFilename(DocNumber));

  Doc := DocPointerList[DocNumber];
  DocPointerList.Delete(DocNumber);
  DocTabBar.Tabs.Delete(DocNumber);
  Doc^.Editor.Free;
  Dispose(Doc);

  if DocPointerList.Count = 0 then
  begin
    // There is always one document to work on
    if not Closing then
      acFileNew.Execute;
  end
  else
    SelectDoc(Min(OldIndex, DocPointerList.Count - 1));
end;

function TLDDPMain.CloseTabQuery(const FileName: string): TModalResult;
begin
  Result := MessageDlg('Save changes to ' + FileName + '?' +
                       #13#10 + #13#10 +
                       'Yes: Saves the changes and closes this document.' + #13#10 +
                       'No: Closes the document without saving any changes.'+ #13#10 +
                       'Cancel: Keeps the document open',
                       mtConfirmation, [mbYes, mbNo, mbCancel], 0)
end;

// Help actions

procedure TLDDPMain.HelpAboutExecute(Sender: TObject);
// Show the 'About' Box
begin
  with TLDDPAbout.Create(Application) do
  begin
    ShowModal;
    Free;
  end;
end;

// Misc actions

procedure TLDDPMain.acOptionsExecute(Sender: TObject);
// Show options window
var
  i: Integer;
  OptionsForm: TLDDPOptionsForm;

begin
  OptionsForm := TLDDPOptionsForm.Create(Application);
  try
    OptionsForm.LDDPOptions.Assign(Options);
    if OptionsForm.ShowModal = mrOK then
      Options.Assign(OptionsForm.LDDPOptions);
  finally
    OptionsForm.Free;
  end;

  SetKeyWordList;

  MakeColorBar;
  MakeExternalPrograms;

  for i := 0 to DocPointerList.Count - 1 do
    DocPointerList[i]^.Editor.SetEditorOptions;
end;

procedure TLDDPMain.acHomepageExecute(Sender: TObject);
// Open LDDP project homepage
begin
  OpenInBrowser('https://github.com/c-schmitz/lddp');
end;

procedure TLDDPMain.acMRUListExecute(Sender: TObject);
// Opens a file from the MRU Manager
begin
  if FileExists((Sender as TMenuItem).Caption) then
    OpenFile((Sender as TMenuItem).Caption)
  else
    MessageDlg('File ' + (Sender as TMenuItem).Caption + ' not found!', mtError, [mbOK], 0);
end;

procedure TLDDPMain.acLSynthExecute(Sender: TObject);
// Execues LSynth and replaces current text with the output
var
  TempFile: TStringList;
  LSynth, InputFile, OutputFile: string;

begin
  LSynth := FindProgram(Options.LSynthPath, LSynthNames);
  if LSynth = '' then
  begin
    MessageDlg('You have to specify a valid path to lsynthcp first!', mtError, [mbOK], 0);
    acOptionsExecute(Sender);
  end
  else
  begin
    InputFile := WinTempDir + GetTmpFileName + '_in.ldr';
    OutputFile := WinTempDir + GetTmpFileName + '_out.ldr';
    TempFile := TStringList.Create;
    try
      editor.SaveToFile(InputFile);
      DoProgram(LSynth, [InputFile, OutputFile], SW_HIDE, True);
      if FileExists(OutputFile) then
      begin
        TempFile.LoadFromFile(OutputFile);
        editor.SelectAll;
        editor.SelText := TempFile.Text;
      end
      else
        MessageDlg('LSynth did not produce any output', mtError, [mbOK], 0);
    finally
      TempFile.Free;
      DeleteFile(OutputFile);
      DeleteFile(InputFile);
    end;
  end;
end;

procedure TLDDPMain.acBendableObjectExecute(Sender: TObject);
// Show the bendible parts dialog and then insert the object
var
  startline, endline: Integer;
  frmDatCurve: TFlexObjectDlg;

begin
    editor.ExpandSelection(startline, endline);
    if endline - startline = 1 then
    begin
      frmDATCurve := TFlexObjectDlg.Create(Application);
      try
        frmDATCurve.Line1.DATString := editor.Lines[startline];
        frmDATCurve.Line2.DATString := editor.Lines[endline];
        if frmDATCurve.ShowModal = mrOk then
        begin
          frmDATCurve.HoseDATCode.RotationDecimalPlaces := Options.RotationDecAcc;
          frmDATCurve.HoseDATCode.PositionDecimalPlaces := Options.PositionDecAcc;
          editor.SelText := frmDATCurve.HoseDATCode.ModelText + #13#10;
        end;
      finally
        frmDATCurve.Free;
      end;
    end;
end;

procedure TLDDPMain.acAutoRoundExecute(Sender: TObject);
// Auto rounds selection to decimal places in the options
begin
  editor.AutoRound;
end;

procedure TLDDPMain.acSortSelectionExecute(Sender: TObject);
// Show the sort dialog
var
  SortDlg: TLDDPSortDlg;

begin
  SortDlg := TLDDPSortDlg.Create(Application);
  try
    SortDlg.ShowModal;
  finally
    SortDlg.Free;
  end;
end;

procedure TLDDPMain.acRandomizeColorsExecute(Sender: TObject);
// Randomizes the colors of the selection
var
  RandColor, i, startline, endline: Integer;

begin
    editor.ExpandSelection(startline, endline);
    for i := startline to endline do
    begin
      Randomize;
        // This if statement ensures that a single line selection is not
        // assigned its current color.  i.e. the color of the line will change
        if i = startline then
          repeat
            RandColor := Trunc(Random(16));
          until RandColor <> editor.GetLineColor(i)
        else
          RandColor := Trunc(Random(16));
      editor.SetLineColor(i, RandColor);
    end;
    editor.SelectLines(startline, endline);
end;

procedure TLDDPMain.acMirrorExecute(Sender: TObject);
// Mirrors the selected lines
begin
    case (Sender as TComponent).Tag of
      1: editor.MirrorSelection(axisX);
      2: editor.MirrorSelection(axisY);
      3: editor.MirrorSelection(axisZ);
    end;
end;

// Movement actions

procedure TLDDPMain.acMoveGridCoarseExecute(Sender: TObject);
begin
  if acMoveGridCoarse.Checked and Assigned(editor) then
    editor.GridSetting := gsCoarse;
end;

procedure TLDDPMain.acMoveGridCustomExecute(Sender: TObject);
begin
  if acMoveGridCustom.Checked and Assigned(editor) then
    editor.GridSetting := gsCustom;
end;

procedure TLDDPMain.acMoveGridMediumExecute(Sender: TObject);
begin
  if acMoveGridMedium.Checked and Assigned(editor) then
    editor.GridSetting := gsMedium;
end;

procedure TLDDPMain.acMoveGridFineExecute(Sender: TObject);
begin
  if acMoveGridFine.Checked and Assigned(editor) then
    editor.GridSetting := gsFine;
end;

procedure TLDDPMain.acMoveRotXNegExecute(Sender: TObject);
begin
  editor.GridRotateX(True);
end;

procedure TLDDPMain.acMoveRotXPosExecute(Sender: TObject);
begin
  editor.GridRotateX;
end;

procedure TLDDPMain.acMoveRotYNegExecute(Sender: TObject);
begin
  editor.GridRotateY(True);
end;

procedure TLDDPMain.acMoveRotYPosExecute(Sender: TObject);
begin
  editor.GridRotateY;
end;

procedure TLDDPMain.acMoveRotZNegExecute(Sender: TObject);
begin
  editor.GridRotateZ(True);
end;

procedure TLDDPMain.acMoveRotZPosExecute(Sender: TObject);
begin
  editor.GridRotateZ;
end;

procedure TLDDPMain.acMoveSnapToGridExecute(Sender: TObject);
begin
  editor.SnapToGrid;
end;

procedure TLDDPMain.acMoveXNegExecute(Sender: TObject);
begin
  editor.GridMoveX(True);
end;

procedure TLDDPMain.acMoveXPosExecute(Sender: TObject);
begin
  editor.GridMoveX;
end;

procedure TLDDPMain.acMoveYNegExecute(Sender: TObject);
begin
  editor.GridMoveY(True);
end;

procedure TLDDPMain.acMoveYPosExecute(Sender: TObject);
begin
  editor.GridMoveY;
end;

procedure TLDDPMain.acMoveZNegExecute(Sender: TObject);
begin
  editor.GridMoveZ(True);
end;

procedure TLDDPMain.acMoveZPosExecute(Sender: TObject);
begin
  editor.GridMoveZ;
end;

// Polling Actions

procedure TLDDPMain.acPollEnablePollingExecute(Sender: TObject);
begin
  PollTimer.Enabled := acPollEnablePolling.Checked;
end;

procedure TLDDPMain.acPollOnDemandExecute(Sender: TObject);
begin
  acPollOnDemand.ShortCut := TextToShortCut('F11');
  PollTimer.Enabled := False;
  PollTimerTimer(nil);
end;

procedure TLDDPMain.acPollToSelectedLineExecute(Sender: TObject);
begin
  // Do nothing;
end;

procedure TLDDPMain.SetPollTime(Sender: TObject);
begin
  PollTimer.Enabled := False;
  PollTimer.Interval := (Sender as TAction).Tag;
  PollTimer.Enabled := True;
  acPollOnDemand.ShortCut := TextToShortCut('')
end;

// Search actions

procedure TLDDPMain.acFindCloseExecute(Sender: TObject);
begin
  ControlBar2.Visible := False;
  acFindNext.Enabled := False;
  if Assigned(editor) and editor.CanFocus then
    editor.SetFocus;
end;

procedure TLDDPMain.acFindDownExecute(Sender: TObject);
begin
  SearchOptions := [];
  FindText(FindComboBox.Text);
end;

procedure TLDDPMain.acFindResetExecute(Sender: TObject);
begin
  SearchOptions := [ssoEntireScope];
  FindText(FindComboBox.Text);
end;

procedure TLDDPMain.acFindUpExecute(Sender: TObject);
begin
  SearchOptions := [ssoBackwards];
  FindText(FindComboBox.Text);
end;

procedure TLDDPMain.acFindExecute(Sender: TObject);
// Execute Find Dialogue
begin
  if not ControlBar2.Visible then
  begin
    ControlBar2.Visible := True;
    acFindNext.Enabled := True;

    if editor.SelText <> '' then
      FindComboBox.Text := editor.SelText;
  end;
  if FindComboBox.CanFocus then
    FindComboBox.SetFocus;
end;

procedure TLDDPMain.acFindNextExecute(Sender: TObject);
// Find Next occurence of a previous find procedure
begin
  SearchOptions := [];
  FindText(FindComboBox.Text);
end;

procedure TLDDPMain.acReplaceExecute(Sender: TObject);
// Execute Replace Dialogue
begin
  if editor.SelLength > 0 then
  begin
    LDDPReplaceDlg.cbSearchText.Text := editor.SelText;
    LDDPReplaceDlg.rgScope.ItemIndex := 1;
  end
  else
    LDDPReplaceDlg.rgScope.ItemIndex := 0;

  case LDDPReplaceDlg.ShowModal of
    mrOk:
    begin
      SearchOptions := LDDPReplaceDlg.SearchOptions;
      editor.SearchReplace(LDDPReplaceDlg.cbSearchText.Text, LDDPReplaceDlg.cbReplaceText.Text, SearchOptions);
    end;
    mrAll:
    begin
      SearchOptions := LDDPReplaceDlg.SearchOptions;
      Include(SearchOptions, ssoReplaceAll);
      editor.SearchReplace(LDDPReplaceDlg.cbSearchText.Text, LDDPReplaceDlg.cbReplaceText.Text, SearchOptions);
    end;
  end;
end;


procedure TLDDPMain.FindText(SearchText: string);
var
  Text: string;
  Idx: Integer;

begin
  if (SearchText = '') or not Assigned(editor) then
    Exit;

  Text := FindComboBox.Text;
  if Text <> '' then
  begin
    Idx := FindComboBox.Items.IndexOf(Text);
    if Idx > -1 then
    begin
      FindComboBox.Items.Delete(Idx);
      FindComboBox.Items.Insert(0, Text);
      FindComboBox.Text := Text;
    end
    else
      FindComboBox.Items.Insert(0, Text);
  end;

  if editor.SearchReplace(SearchText, '', SearchOptions) = 0 then
    StatusBar.Panels[0].Text := 'Found 0 matches'
  else
    StatusBar.Panels[0].Text := '';
end;


procedure TLDDPMain.acReplaceColorExecute(Sender: TObject);
// Replace Colors using a color dialogue
var
  ColorReplaceForm: TLDDPColorReplaceForm;

begin
  ColorReplaceForm := TLDDPColorReplaceForm.Create(Application);
  try
    ColorReplaceForm.Editor := editor;
    ColorReplaceForm.ShowModal;
  finally
    ColorReplaceForm.Free;
  end;
end;

procedure TLDDPMain.acColorReplaceShortcutExecute(Sender: TObject);
// Replace the color of the selection with the clicked color on the color bar
var
  i, startline, endline: Integer;

begin
    editor.ExpandSelection(startline, endline);
    for i := startline to endline do
      editor.SetLineColor(i, (Sender as TComponent).Tag);
    editor.SelectLines(startline, endline);
end;

// View Menu actions
procedure TLDDPMain.acViewColorReplaceToolbarExecute(Sender: TObject);
begin
  SetToolbarVisible(tbrColorReplace, (Sender as TAction).Checked);
end;

procedure TLDDPMain.acViewEditToolbarExecute(Sender: TObject);
begin
  SetToolbarVisible(tbrEditing, (Sender as TAction).Checked);
end;

procedure TLDDPMain.acViewExternalProgramToolbarExecute(Sender: TObject);
begin
  SetToolbarVisible(tbrExternalPrograms, (Sender as TAction).Checked);
end;

procedure TLDDPMain.acViewFileToolbarExecute(Sender: TObject);
begin
  SetToolbarVisible(tbrFile, (Sender as TAction).Checked);
end;

procedure TLDDPMain.acViewGridToolbarExecute(Sender: TObject);
begin
  SetToolbarVisible(tbrGrid, (Sender as TAction).Checked);
end;

procedure TLDDPMain.acViewMovementToolbarExecute(Sender: TObject);
begin
  SetToolbarVisible(tbrMovement, (Sender as TAction).Checked);
end;

procedure TLDDPMain.acViewToolsToolbarExecute(Sender: TObject);
begin
  SetToolbarVisible(tbrTools, (Sender as TAction).Checked);
end;

procedure TLDDPMain.acErrorListExecute(Sender: TObject);
begin
(*
  if (Sender as TAction).Checked then
    frErrorWindow.Show
  else
    frErrorWindow.Close;

  if frErrorWindow.Visible then
  begin
    frErrorWindow.RestorePosition;
    frErrorWindow.acErrorCheck.Execute;
  end;
*)
end;

// Other procedures

procedure TLDDPMain.AppInstCmdLineReceived(Sender: TObject;
  CmdLine: TStrings);
var
  i: Integer;

begin
  if CmdLine.Count > 0 then
  for i := 0 to CmdLine.Count - 1 do
    OpenFile(CmdLine[i]);
end;

procedure TLDDPMain.editorStatusChange(Sender: TObject; Changes: TSynStatusChanges);
begin
  if Sender = editor then
    UpdateUI;
end;

procedure TLDDPMain.editorReplaceText(Sender: TObject; const ASearch,
  AReplace: string; Line, Column: Integer; var ReplaceAction: TSynReplaceAction);
// Ask before each replacement when the user wants to confirm them
begin
  if ASearch = AReplace then
    ReplaceAction := raSkip
  else if ssoPrompt in SearchOptions then
    case MessageDlg('Replace this occurance?' + #13#10 + #13#10 +
                    'Line ' + IntToStr(Line) + ', column ' + IntToStr(Column),
                    mtConfirmation, [mbYes, mbYesToAll, mbNo, mbCancel], 0) of
      mrYes: ReplaceAction := raReplace;
      mrYesToAll: ReplaceAction := raReplaceAll;
      mrNo: ReplaceAction := raSkip;
      else ReplaceAction := raCancel;
    end
  else
    ReplaceAction := raReplaceAll;
end;

procedure TLDDPMain.UpdateUI;
// Bring the actions, the status bar and the tab caption up to date
var
  i: Integer;
  DLine: TDATType;
  Doc: PEditorDoc;
  TabCaption: string;
  ActiveEditor: TLDDPEditor;

  function LineText(Index: Integer): string;
  begin
    if (Index >= 0) and (Index < ActiveEditor.Lines.Count) then
      Result := ActiveEditor.Lines[Index]
    else
      Result := '';
  end;

begin
  ActiveEditor := editor;
  if Closing or UpdatingUI or not Assigned(ActiveEditor) then
    Exit;

  UpdatingUI := True;
  try
    // Set undo and redo state
    acUndo.Enabled := ActiveEditor.CanUndo;
    acRedo.Enabled := ActiveEditor.CanRedo;

    // Update panel values
    StatusBar.Panels[1].Text := IntToStr(ActiveEditor.CaretY) + ':' + IntToStr(ActiveEditor.CaretX);

    // Enable inline function based on line or selection
    acInline.Enabled := False;
    if not ActiveEditor.SelAvail then
    begin
      DLine := StrToDAT(LineText(ActiveEditor.CaretY - 1));
      acInline.Enabled := DLine.LineType = ltSubpart;
      DLine.Free;
    end
    else
      for i := ActiveEditor.BlockBegin.Y - 1 to ActiveEditor.BlockEnd.Y - 1 do
      begin
        DLine := StrToDAT(LineText(i));
        try
          if DLine.LineType = ltSubpart then
          begin
            acInline.Enabled := True;
            Break;
          end;
        finally
          DLine.Free;
        end;
      end;

    // Check plugin type and enable as appropriate
    for i := 0 to PluginActionList.ActionCount - 1 do
    begin
      case (PluginActionList.Actions[i] as TAction).Tag of
        0: (PluginActionList.Actions[i] as TAction).Enabled := true;
        1: (PluginActionList.Actions[i] as TAction).Enabled := not ActiveEditor.SelAvail;
        2: (PluginActionList.Actions[i] as TAction).Enabled := ActiveEditor.SelAvail;
      end;
    end;

    Doc := DocPointerList[DocTabBar.TabIndex];
    if ActiveEditor.Modified then
    begin
      TabCaption := ExtractFileName(Doc^.Filename) + ' *';
      StatusBar.Panels[2].Text := 'Modified';
    end
    else
    begin
      TabCaption := ExtractFileName(Doc^.Filename);
      StatusBar.Panels[2].Text := '';
    end;
    if DocTabBar.Tabs[DocTabBar.TabIndex] <> TabCaption then
      DocTabBar.Tabs[DocTabBar.TabIndex] := TabCaption;
  finally
    UpdatingUI := False;
  end;
end;

procedure TLDDPMain.CheckExternalChanges;
// Offer to reload the active document if another program changed its file
var
  Doc: PEditorDoc;
  fage: TDateTime;

begin
  if Closing or not Assigned(editor) then
    Exit;

  Doc := DocPointerList[DocTabBar.TabIndex];
  if (Doc^.FileAge <> 0) and FileExists(Doc^.Filename) then
    if FileAge(Doc^.Filename, fage) and (fage <> Doc^.FileAge) then
    begin
      // Remember the new date first so the question is asked only once
      Doc^.FileAge := fage;
      OpenFile(Doc^.Filename, True);
    end;
end;

procedure TLDDPMain.FormCreate(Sender: TObject);
begin
  AllowDropFiles := True;
  Initialized := False;
  Closing := False;
  PluginActionList := TActionList.Create(Self);
  DocPointerList := TList<PEditorDoc>.Create;
  Options := TLDDPOptions.Create;
  LDrawSyn := TSynLDrawSyn.Create(Self);
  SetupIcons;
end;

procedure TLDDPMain.SetupIcons;
// Loads the icons in the sizes of the interface and sizes the toolbars for them
var
  i, menuWidth, toolbarWidth, buttonSize: Integer;
  toolbar: TToolBar;

begin
  menuWidth := ScaleToInterface(16);
  toolbarWidth := ScaleToInterface(ToolbarIconSize);
  LoadIcons(ProgramIcons, [menuWidth, toolbarWidth]);
  ProgramImages := ProgramIcons;

  buttonSize := toolbarWidth + ScaleToInterface(8);
  for i := 0 to ComponentCount - 1 do
    if Components[i] is TToolBar then
    begin
      toolbar := TToolBar(Components[i]);
      toolbar.ImagesWidth := toolbarWidth;
      toolbar.ButtonHeight := buttonSize;
      toolbar.ButtonWidth := buttonSize;
    end;
  UpdateToolbarBands;
end;

procedure TLDDPMain.UpdateToolbarBands;
// Gives every toolbar the room its buttons need
var
  i: Integer;

begin
  for i := 0 to ControlBar1.Bands.Count - 1 do
    ControlBar1.Bands[i].AutosizeWidth;
end;

procedure TLDDPMain.FormDestroy(Sender: TObject);
var
  i: Integer;

begin
  Closing := True;
  for i := DocPointerList.Count - 1 downto 0 do
    Dispose(DocPointerList[i]);
  DocPointerList.Free;
  DocPointerList := nil;
  Options.Free;
end;

procedure TLDDPMain.FormDropFiles(Sender: TObject; const FileNames: array of string);
// Open the files dropped on the window
var
  i: Integer;

begin
  for i := Low(FileNames) to High(FileNames) do
    OpenFile(FileNames[i]);
end;

procedure TLDDPMain.FormShow(Sender: TObject);
// Inits the app and shows model tree if needed
begin
  AppInitialize;
end;

Procedure TLDDPMain.AppInitialize;
// Initializes Application
var
  i: Integer;
  SplashScreen: TLDDPSplash;

begin
  if Initialized then Exit;
  
  SplashScreen := TLDDPSplash.Create(Application);
  try
    //Show splash screen
    SplashScreen.lbState.Caption:='Initializing plugins...';
    SplashScreen.Show;
    SplashScreen.Update;
    // Give the widgetset the chance to actually paint the splash screen
    Application.ProcessMessages;
    Screen.Cursor := crHourGlass;

    // Check if the App Data folder exists and create it if not
    if not DirectoryExists(IniFilePath) then
      ForceDirectories(IniFilePath);
    if FileExists(ExtractFilePath(Application.ExeName) + 'uiconfig.ini') then
      CopyFile(ExtractFilePath(Application.ExeName) + 'uiconfig.ini',
               IniFilePath + PathDelim + 'uiconfig.ini', [cffOverwriteFile]);


    //Load form parameters from INI file
    if Assigned(Options) then
      Options.Load(IniFilePath + PathDelim + 'LDDP.ini',
                   OptionsSectionToLoad(IniFilePath + PathDelim + 'LDDP.ini'));

    if not DirectoryExists(LDrawBasePath) then
    begin
      ShowMessage('Please set the LDraw base path.');
      acOptionsExecute(nil);
    end;

    MakeExternalPrograms;
    MakeColorBar;

    LoadFormValues;

    BuildMetaMenu;
    ControlBar2.Visible := False;

    // View menu settings;
    acViewFileToolbar.Checked := tbrFile.Visible;
    acViewExternalProgramToolbar.Checked := tbrExternalPrograms.Visible;
    acViewMovementToolbar.Checked := tbrMovement.Visible;
    acViewToolsToolbar.Checked := tbrTools.Visible;
    acViewEditToolbar.Checked := tbrEditing.Visible;
    acViewColorReplaceToolbar.Checked := tbrColorReplace.Visible;

    //Load Plugins
    LoadPlugins;

    UpdateToolbarBands;

    //Build the MRU list
    UpdateMRU;

    //Set the keywordlist for the syntax highlighter
    SetKeyWordList;

    // Set initial directory to that of the last opened file
    // or home directory if no file is listed
    if LastOpen1.Count > 0 then
      OpenFileDialog.InitialDir := ExtractFileDir(LastOpen1[0].Caption)
    else
      OpenFileDialog.InitialDir := PersonalFolderPath;

    //Load files listed on the command line
    if ParamCount > 0 then
      for i := 1 to ParamCount do
        OpenFile(paramstr(i))
    else
      acFileNew.Execute;
  finally
    Screen.Cursor := crDefault;
    SplashScreen.Free;
    Initialized := True;
  end;
end;


procedure TLDDPMain.MakeColorBar;
var
  CurrentItem: TStringList;
  ImageColor: TColor;
  i: Integer;

begin
  if Options.ColorBarList.Count < 16 then
    Options.SetColorListToDefault;

  CurrentItem := TStringList.Create;
  if Options.ColorBarList.Count >= 16 then
    for i := 0 to 15 do
    begin
      CurrentItem.CommaText := Options.ColorBarList[i];
      ImageColor := StrToInt(CurrentItem[2]);
      with LDDPMain.tbrColorReplace.Buttons[i] do
      begin
        ImageIndex := AddColorSwatch(LDDPMain.ProgramIcons, ImageColor);
        Hint := CurrentItem[0] + ' ' + CurrentItem[1];
        Caption := CurrentItem[0] + ' ' + CurrentItem[1];
        Tag := StrToInt(CurrentItem[1]);
      end;
  end;
  CurrentItem.Free;
end;

procedure TLDDPMain.MakeExternalPrograms;
var
  i: Integer;
  ExProgram: TStringList;
  MenuItem, MenuItem2: TMenuItem;

begin
  mnuUserDefined.Clear;
  ExternalMenuList.Items.Clear;
  for i := 0 to Options.ExternalProgramList.Count - 1 do
  begin
    ExProgram := TStringList.Create;
    ExProgram.CommaText := Options.ExternalProgramList[i];
    MenuItem := TMenuItem.Create(mnuUserDefined);
    MenuItem.Action := acUserDefined;
    MenuItem.Caption := ExProgram[0];
    MenuItem.Tag := i;
    MenuItem2 := TMenuItem.Create(ExternalMenuList);
    MenuItem2.Action := LDDPMain.acUserDefined;
    MenuItem2.Caption := ExProgram[0];
    MenuItem2.Tag := i;
    LDDPMain.mnuUserDefined.Add(MenuItem);
    LDDPMain.ExternalMenuList.Items.Add(MenuItem2);
    ExProgram.Free;
  end;
end;

procedure TLDDPMain.MetaMenuClick(Sender: TObject);
// Insert the selected meta command
begin
  editor.InsertLine(editor.CaretY - 1, '0 ' + (Sender as TMenuItem).Hint);
end;

procedure TLDDPMain.SetKeyWordList;
// Look up the official part files and hand them to the syntax highlighter
var
  Files: TStringList;

  procedure AddFiles(const Directory, Prefix: string);
  var
    sc: TSearchRec;

  begin
    if FindFirst(Directory + PathDelim + '*', faAnyFile, sc) = 0 then
    begin
      repeat
        if LowerCase(ExtractFileExt(sc.Name)) = '.dat' then
          Files.Add(Prefix + LowerCase(sc.Name));
      until FindNext(sc) <> 0;
      FindClose(sc);
    end;
  end;

begin
  Files := TStringList.Create;
  try
    if DirectoryExists(LDrawBasePath) then
    begin
      AddFiles(LDrawBasePath + PathDelim + 'parts', '');
      AddFiles(LDrawBasePath + PathDelim + 'parts' + PathDelim + 's', 's\');
      AddFiles(LDrawBasePath + PathDelim + 'p', '');
      AddFiles(LDrawBasePath + PathDelim + 'p' + PathDelim + '48', '48\');
    end;
    LDrawSyn.SetOfficialFiles(Files);
  finally
    Files.Free;
  end;

  Metas := StringReplace(ReadUIConfigValue('MetaCommands'), ',', ' ', [rfReplaceAll]);
  LDrawSyn.SetMetaCommands(Metas);
  ApplyEditorStyles(LDrawSyn, Options);
end;

procedure TLDDPMain.DocTabBarChange(Sender: TObject);
begin
  ActivateDoc(DocTabBar.TabIndex);
  CheckExternalChanges;
end;

procedure TLDDPMain.LoadPlugins;
// Load all plugins and create menu entries,
// add names to a stringlist and enumerate entries by tag
var
  sr: TSearchRec;
  i, imgix: Integer;
  PluginMenuItem: TMenuItem;
  PluginPath, PluginFile: string;
  plgBitmap: TBitMap;
  PluginInfoList: TStringList;
  PluginAction: TAction;

begin
  PluginInfoList := TStringList.Create;
  PluginPath := platformspecific.PluginPath;

  if Findfirst(PluginPath + '*' + PluginExtension, faAnyFile, sr) = 0 then
  begin
    //Free all the old plugin actions and menu items
    while PluginActionList.ActionCount > 0 do
      with (PluginActionList.Actions[PluginActionList.ActionCount - 1] as TAction) do
      begin
        if (ImageIndex > 0) and Assigned(PluginActionList.Images) then
          PluginActionList.Images.Delete(ImageIndex);
        Free;
      end;
    while PluginMenu.Count > 0 do
      PluginMenu.Items[PluginMenu.Count - 1].Free;

    //Find and add the plugins
    repeat
      PluginFile := sr.Name;
      PluginInfoList.Clear;
      PluginInfoList.Add('');

      for i := 1 to 6 do
        PluginInfoList.Add(PluginInfo(PluginFile,i));

      imgix := -1;
      if FileExists(PluginPath + ChangeFileExt(PluginFile, '.bmp')) then
      begin
        plgBitmap := TBitMap.Create;
        try
          try
            plgBitmap.LoadFromFile(PluginPath + ChangeFileExt(PluginFile, '.bmp'));
            imgix := ProgramIcons.AddMasked(plgBitmap, clFuchsia);
          except
            imgix := -1;
          end;
        finally
          plgBitmap.Free;
        end;
      end;

      PluginAction := TAction.Create(PluginActionList);
      PluginAction.Tag := StrToIntDef(PluginInfoList[6], 0);
      PluginAction.OnExecute := PluginClick;
      PluginAction.ImageIndex := imgix;
      PluginAction.Caption := PluginInfoList[1];
      PluginAction.Hint := PluginInfoList[3];
      PluginAction.Enabled := ExtractFileExt(LowerCase(sr.Name)) = PluginExtension;
      PluginAction.Name := ChangeFileExt(sr.Name,'');
      PluginAction.ActionList := PluginActionList;

      PluginMenuItem := TMenuItem.Create(PluginMenu);
      PluginMenuItem.Action := PluginAction;
      PluginMenu.Insert(PluginMenu.Count, PluginMenuItem);
    until FindNext(sr) <> 0;
    FindClose(sr);
  end;

  if PluginMenu.Count = 0 then
  begin
    PluginMenuItem := CreateMenuItem('None Found', '', PluginMenu);
    PluginMenuItem.Enabled := false;
    PluginMenu.Insert(PluginMenu.Count, PluginMenuItem);
  end;

  PluginInfoList.Free;
end;

procedure TLDDPMain.PluginClick(Sender: TObject);
// Start Plugin related to the tag of the action
var
 libname: string;
 s1, s2, s3, s4: LongWord;

begin
  if (Sender is TAction) then
  begin
    libname := (Sender as TAction).Name + PluginExtension;

    s1 := editor.SelectionStart;
    s2 := editor.SelLength;
    s3 := editor.CaretY;
    s4 := editor.CaretX;

    strChangedSelText := '';
    strChangedCompleteText := '';

    CallPlugin(libname, editor.Lines.Text, editor.SelText, s1, s2, s3, s4);

    if strChangedSelText <> '' then
      editor.SelText := strChangedSelText
    else if strChangedCompleteText <> '' then
    begin
      editor.SelectAll;
      editor.SelText := strChangedCompleteText;
    end;

    if s2 <> 0 then
    begin
      editor.SelectionStart := s1;
      editor.SelectionEnd := s1 + s2;
    end;
  end;
end;

// Polling procedures

procedure TLDDPMain.btPollingClick(Sender: TObject);
// Does nothing.. but needed so the polling button isn't deactivated
begin
 // do nothing
end;

procedure TLDDPMain.PollTimerTimer(Sender: TObject);
// if polling time triggers the actual editor window is written to its
// firm assigned temp filename
var
  st: TStringList;

begin
  if acPollEnablePolling.Checked and Assigned(editor) then
    try
      if acPollToSelectedLine.Checked then
      begin
        st := TStringList.Create;
        try
          st.Text := editor.Lines.Text;
          while st.Count > editor.CaretY do
            st.Delete(st.Count - 1);
          SaveLDrawFile(st, tempFilename(DocTabBar.TabIndex));
        finally
          st.Free;
        end;
      end
      else
        editor.SaveToFile(tempFilename(DocTabBar.TabIndex));
    except
      on E: Exception do
      begin
        acPollEnablePolling.Checked := False;
        PollTimer.Enabled := False;
        ShowMessage(E.Message);
      end;
    end;
end;

procedure TLDDPMain.UpdateMRU(NewFileName: TFileName = '');
// Update the Most Recently Used list
var
  MRUSectionList: TStringList;
  i: integer;
  mnuNewItem: TMenuItem;
  LDDPini: TMemIniFile;

begin
  LDDPini := TMemIniFile.Create(IniFilePath + PathDelim + 'LDDP.ini');
  MRUSectionList := TStringList.Create;

  LDDPini.ReadSection('LDDP MRU', MRUSectionList);
  if ((NewFileName <> '') and (MRUSectionList.Indexof(NewFileName) < 0)) then
  begin
    if MRUSectionList.Count >= 10 then
      MRUSectionList.Delete(9);
    MRUSectionList.Insert(0, NewFileName);
  end;
  while LastOpen1.Count>0 do LastOpen1.items[LastOpen1.Count-1].free;

  LDDPini.EraseSection('LDDP MRU');

  for i := 0 to MRUsectionList.Count - 1 do
  begin
    mnuNewItem := TMenuItem.Create(LastOpen1);
    mnuNewItem.caption:=MRUSectionList[i];
    mnuNewItem.OnClick := acMRUListExecute;
    LastOpen1.Insert(LastOpen1.Count, mnuNewItem);
    LDDPini.WriteString('LDDP MRU', MRUSectionList[i], '');
  end;

  if LastOpen1.Count > 0 then LastOpen1.Enabled := True;

  LDDPini.UpdateFile;
  LDDPini.Free;
  MRUSectionList.Free;
end;

procedure TLDDPMain.LoadFormValues;
// Loads form values from the LDDP.ini file
var
  LDDPini: TIniFile;
  IniSection: string;
  i: Integer;

begin
  LDDPini := TIniFile.Create(IniFilePath + PathDelim + 'LDDP.ini');

  Inisection := 'LDDP Main';

  Left := LDDPini.ReadInteger(IniSection, 'frMain_Left', Left);
  Top := LDDPini.ReadInteger(IniSection, 'frMain_Top', Top);
  Width := LDDPini.ReadInteger(IniSection, 'frMain_Width', Width);
  Height := LDDPini.ReadInteger(IniSection, 'frMain_Height', Height);

  // Load toolbar settings
  for i := 0 to ComponentCount - 1 do
    if (Components[i] is TToolbar) and (Components[i] <> FindToolbar) then
      SetToolbarVisible(Components[i] as TToolbar,
                        LDDPini.ReadBool(IniSection, Components[i].Name + '_Visible',
                                         (Components[i] as TToolbar).Visible));

  // Only check the grid action: no document is open yet, and every editor
  // takes the grid setting from the checked action when it is created
  if LDDPini.ReadBool(IniSection, 'acMoveGridFine_Checked', acMoveGridFine.Checked) then
    acMoveGridFine.Checked := True;
  if LDDPini.ReadBool(IniSection, 'acMoveGridMedium_Checked', acMoveGridMedium.Checked) then
    acMoveGridMedium.Checked := True;
  if LDDPini.ReadBool(IniSection, 'acMoveGridCoarse_Checked', acMoveGridCoarse.Checked) then
    acMoveGridCoarse.Checked := True;
  if LDDPini.ReadBool(IniSection, 'acMoveGridCustom_Checked', acMoveGridCustom.Checked) then
    acMoveGridCustom.Checked := True;
  if LDDPini.ReadBool(IniSection, 'acPollEnablePolling_Checked', acPollEnablePolling.Checked) then
    acPollEnablePolling.Execute;
  if LDDPini.ReadBool(IniSection, 'acPollToSelectedLine_Checked', acPollToSelectedLine.Checked) then
    acPollToSelectedLine.Execute;
  if LDDPini.ReadBool(IniSection, 'acPoll1Second_Checked', acPoll1Second.Checked) then
    acPoll1Second.Execute;
  if LDDPini.ReadBool(IniSection, 'acPoll2Seconds_Checked', acPoll2Seconds.Checked) then
    acPoll2Seconds.Execute;
  if LDDPini.ReadBool(IniSection, 'acPoll5Seconds_Checked', acPoll5Seconds.Checked) then
    acPoll5Seconds.Execute;
  if LDDPini.ReadBool(IniSection, 'acPollCustom_Checked', acPollCustom.Checked) then
    acPollCustom.Execute;
  if LDDPini.ReadBool(IniSection, 'acPollOnDemand_Checked', acPollOnDemand.Checked) then
    acPollOnDemand.Execute;

  LDDPReplaceDlg.ReplaceHistory := LDDPini.ReadString(IniSection, 'SearchReplaceDlg_ReplaceTextHistory', LDDPReplaceDlg.ReplaceHistory);
  LDDPReplaceDlg.SearchHistory := LDDPini.ReadString(IniSection, 'SearchReplaceDlg_SearchTextHistory', LDDPReplaceDlg.SearchHistory);
  FindComboBox.Items.CommaText := LDDPini.ReadString(IniSection, 'FindComboBox_CommaText', FindComboBox.Items.CommaText);

  LDDPini.Free;
end;

procedure TLDDPMain.BuildMetaMenu;
// Construct the meta command menu from the ini file
var
  MetaMenuIni: TInifile;
  ParentMenuItem, ParentMenuItem2, ChildMenuItem: TMenuItem;
  MetaSections, CurrentSection: TStringList;
  SectionName: string;
  i,j: Integer;

begin
  MetaSections := TStringList.Create;
  MetaSections.Sorted := true;
  CurrentSection := TStringList.Create;
  MetaMenuIni := TInifile.Create(IniFilePath + PathDelim + 'uiconfig.ini');

  MetaMenuIni.ReadSection('Meta Menu Items', MetaSections);

  if MetaSections.Count > 0 then
    for i := 0 to MetaSections.Count - 1 do
    begin
      SectionName := MetaMenuIni.ReadString('Meta Menu Items', MetaSections[i], '');
      if MetaMenuIni.SectionExists(SectionName) then
      begin
        MetaMenuIni.ReadSection(SectionName,CurrentSection);
        if CurrentSection.Count > 0 then
        begin
          ParentMenuItem := CreateMenuItem(SectionName, '', LDDPMain.mnuMeta);
          ParentMenuItem2 := CreateMenuItem(SectionName, '', LDDPMain.mnuMeta2);
          LDDPMain.mnuMeta.Add(ParentMenuItem);
          LDDPMain.mnuMeta2.Add(ParentMenuItem2);
          for j := 0 to CurrentSection.Count - 1 do
          begin
            ChildMenuItem := CreateMenuItem(CurrentSection[j],MetaMenuIni.ReadString(SectionName,CurrentSection[j],''),ParentMenuItem);
            ChildMenuItem.OnClick := LDDPMain.MetaMenuClick;
            ParentMenuItem.Add(ChildMenuItem);
            ChildMenuItem := CreateMenuItem(CurrentSection[j],MetaMenuIni.ReadString(SectionName,CurrentSection[j],''),ParentMenuItem);
            ChildMenuItem.OnClick := LDDPMain.MetaMenuClick;
            ParentMenuItem2.Add(ChildMenuItem);
          end;
        end;
      end;
    end
  else
    LDDPMain.mnuMeta.Enabled := False;

  CurrentSection.Free;
  MetaSections.Free;
  MetaMenuIni.Free;
end;

procedure TLDDPMain.SaveFormValues;
// Saves form values to the LDDP.ini file
var
  LDDPini: TMemIniFile;
  IniSection: string;
  i: Integer;

begin
  Options.Save(IniFilePath + PathDelim + 'LDDP.ini', OptionsSection);
  LDDPini := TMemIniFile.Create(IniFilePath + PathDelim + 'LDDP.ini');

  // Save Main position, size, and toolbar visibility
  Inisection := 'LDDP Main';
  LDDPini.EraseSection(IniSection);

  LDDPini.WriteString(IniSection, 'InstallDir', ExtractFilePath(Application.ExeName));
  LDDPini.WriteInteger(IniSection, 'frMain_Left', Left);
  LDDPini.WriteInteger(IniSection, 'frMain_Top', Top);
  LDDPini.WriteInteger(IniSection, 'frMain_Width', Width);
  LDDPini.WriteInteger(IniSection, 'frMain_Height', Height);

  // Save toolbar settings
  for i := 0 to ComponentCount - 1 do
    if (Components[i] is TToolbar) and (Components[i] <> FindToolbar) then
      LDDPini.WriteBool(IniSection, Components[i].Name + '_Visible',
                        (Components[i] as TToolbar).Visible);

  LDDPini.WriteBool(IniSection, 'acMoveGridFine_Checked', acMoveGridFine.Checked);
  LDDPini.WriteBool(IniSection, 'acMoveGridMedium_Checked', acMoveGridMedium.Checked);
  LDDPini.WriteBool(IniSection, 'acMoveGridCoarse_Checked', acMoveGridCoarse.Checked);
  LDDPini.WriteBool(IniSection, 'acMoveGridCustom_Checked', acMoveGridCustom.Checked);

  LDDPini.WriteBool(IniSection, 'acPollEnablePolling_Checked', acPollEnablePolling.Checked);
  LDDPini.WriteBool(IniSection, 'acPollToSelectedLine_Checked', acPollToSelectedLine.Checked);
  LDDPini.WriteBool(IniSection, 'acPoll1Second_Checked', acPoll1Second.Checked);
  LDDPini.WriteBool(IniSection, 'acPoll2Seconds_Checked', acPoll2Seconds.Checked);
  LDDPini.WriteBool(IniSection, 'acPoll5Seconds_Checked', acPoll5Seconds.Checked);
  LDDPini.WriteBool(IniSection, 'acPollCustom_Checked', acPollCustom.Checked);
  LDDPini.WriteBool(IniSection, 'acPollOnDemand_Checked', acPollOnDemand.Checked);
  LDDPini.WriteString(IniSection, 'FindComboBox_CommaText', FindComboBox.Items.CommaText);

  LDDPini.WriteString(IniSection, 'SearchReplaceDlg_ReplaceTextHistory', LDDPReplaceDlg.ReplaceHistory);
  LDDPini.WriteString(IniSection, 'SearchReplaceDlg_SearchTextHistory', LDDPReplaceDlg.SearchHistory);

  LDDPini.UpdateFile;
  LDDPini.Free;
end;

function TLDDPMain.tempFileName(index: Integer): string;
// Returns the name of the temporary file that belongs to a document
begin
  if (index < DocPointerList.Count) and (index >= 0) then
  begin
    if DocPointerList[index]^.Filename = sUntitled then
      Result := WinTempDir + 'Untitled' + IntToStr(index) + '.lddptmp'
    else
      Result := ExtractFilePath(DocPointerList[index]^.Filename) +
                ChangeFileExt(ExtractFileName(DocPointerList[index]^.Filename), '.lddptmp');
  end
  else
    Result := '';
end;

function TLDDPMain.ParseExternalPath(const ExternalPath: string): string;
var
  ShortFileName, LongFileName: string;
    // %0 will be replaced by the path and filename of the exported file LDDP has generated,
    // %1 is replaced by the path only,
    // %2 will be replaced by the file-name only (without extension),
    // %3 is used a place holder for the path and the filename without extension.
    // %4, %5, %6, %7 are the same as %0 to %3 except they use the short form for paths and file-names that means the 8.3 notation of MS-DOS.
begin
  LongFileName := tempFilename(DocTabBar.TabIndex);
  ShortFileName := GetShortFileName(LongFileName);
  Result := StringReplace(ExternalPath,'%0',LongFileName,[rfReplaceAll]);
  Result := StringReplace(Result,'%1',ExtractFilePath(LongFileName),[rfReplaceAll]);
  Result := StringReplace(Result,'%2',ChangeFileExt(ExtractFileName(LongFileName),''),[rfReplaceAll]);
  Result := StringReplace(Result,'%3',ChangeFileExt(LongFileName,''),[rfReplaceAll]);
  Result := StringReplace(Result,'%4',ShortFileName,[rfReplaceAll]);
  Result := StringReplace(Result,'%5',ExtractFilePath(ShortFileName),[rfReplaceAll]);
  Result := StringReplace(Result,'%6',ChangeFileExt(ExtractFileName(ShortFileName),''),[rfReplaceAll]);
  Result := StringReplace(Result,'%7',ChangeFileExt(ShortFileName,''),[rfReplaceAll]);
end;

procedure TLDDPMain.FormActivate(Sender: TObject);
begin
  UpdateUI;
  CheckExternalChanges;
end;

procedure TLDDPMain.FormClose(Sender: TObject; var Action: TCloseAction);
var
  i: Integer;

begin
  for i := DocPointerList.Count - 1 downto 0 do
  begin
    SelectDoc(i);
    if editor.Modified then
      case CloseTabQuery(DocPointerList[i]^.Filename) of
        mrYes: SaveFile(i);
        mrCancel:
        begin
          SelectDoc(i);
          Action := caNone;
          Exit;
        end;
      end;
    if FileExists(tempFilename(i)) then
      DeleteFile(tempFilename(i));
  end;
  SaveFormValues;
  PollTimer.Enabled := False;
  Closing := True;
end;

procedure TLDDPMain.tbUserDefinedClick(Sender: TObject);
begin
// Empty. Required for Button to be enabled
end;

initialization
  {Some locales use "," as the decimal separator
   This changes the decimal separtor to "." as required by the LDraw spec
   without changing the master settings. }
  Application.UpdateFormatSettings := False;
  FormatSettings.DecimalSeparator := '.';
  FormatSettings.ThousandSeparator:=',';

finalization
// Nothing

end.
