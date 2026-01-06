object Form3: TForm3
  Left = 49
  Top = 15
  Width = 1312
  Height = 614
  Caption = 'Form3'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 352
    Top = 24
    Width = 199
    Height = 37
    Caption = 'Data Pegawai'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -32
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label2: TLabel
    Left = 72
    Top = 392
    Width = 30
    Height = 20
    Caption = 'NIP'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label3: TLabel
    Left = 72
    Top = 424
    Width = 47
    Height = 20
    Caption = 'Nama'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label4: TLabel
    Left = 16
    Top = 464
    Width = 111
    Height = 20
    Caption = 'Jenis Kelamin'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label5: TLabel
    Left = 424
    Top = 392
    Width = 79
    Height = 20
    Caption = 'Golongan'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label6: TLabel
    Left = 424
    Top = 424
    Width = 66
    Height = 20
    Caption = 'Jabatan'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label7: TLabel
    Left = 416
    Top = 464
    Width = 80
    Height = 20
    Caption = 'Unit Kerja'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object DBGrid1: TDBGrid
    Left = 16
    Top = 88
    Width = 937
    Height = 265
    DataSource = DataSource1
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnCellClick = DBGrid1CellClick
  end
  object Button1: TButton
    Left = 80
    Top = 528
    Width = 75
    Height = 25
    Caption = 'Tambah'
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 208
    Top = 528
    Width = 75
    Height = 25
    Caption = 'Update'
    TabOrder = 2
    OnClick = Button2Click
  end
  object Button3: TButton
    Left = 328
    Top = 528
    Width = 75
    Height = 25
    Caption = 'Hapus'
    TabOrder = 3
    OnClick = Button3Click
  end
  object Edit1: TEdit
    Left = 144
    Top = 392
    Width = 145
    Height = 21
    TabOrder = 4
  end
  object Edit2: TEdit
    Left = 144
    Top = 424
    Width = 145
    Height = 21
    TabOrder = 5
  end
  object Edit4: TEdit
    Left = 528
    Top = 424
    Width = 161
    Height = 21
    TabOrder = 6
  end
  object Edit5: TEdit
    Left = 528
    Top = 464
    Width = 161
    Height = 21
    TabOrder = 7
  end
  object RadioButton1: TRadioButton
    Left = 144
    Top = 464
    Width = 73
    Height = 17
    Caption = 'Laki-laki'
    TabOrder = 8
  end
  object RadioButton2: TRadioButton
    Left = 232
    Top = 464
    Width = 113
    Height = 17
    Caption = 'Perempuan'
    TabOrder = 9
  end
  object Button4: TButton
    Left = 600
    Top = 527
    Width = 75
    Height = 25
    Caption = 'Kembali'
    TabOrder = 10
    OnClick = Button4Click
  end
  object ComboBox1: TComboBox
    Left = 528
    Top = 392
    Width = 161
    Height = 21
    ItemHeight = 13
    TabOrder = 11
    Text = '====Pilih Golongan===='
    Items.Strings = (
      'Ia'
      'Ib'
      'Ic'
      'Id'
      'IIa'
      'IIb'
      'IIc'
      'IId'
      'IIIa'
      'IIIb'
      'IIIc'
      'IIId'
      'IVa'
      'IVb'
      'IVc'
      'IVd'
      'IVe')
  end
  object Button5: TButton
    Left = 464
    Top = 528
    Width = 75
    Height = 25
    Caption = 'Cetak'
    TabOrder = 12
    OnClick = Button5Click
  end
  object DataSource1: TDataSource
    DataSet = ADOTable1
    Left = 176
    Top = 26
  end
  object ADOConnection1: TADOConnection
    Connected = True
    ConnectionString = 
      'Provider=Microsoft.Jet.OLEDB.4.0;User ID=Admin;Data Source=C:\Us' +
      'ers\memei_landak\Desktop\data_pegawai_dkpp.mdb;Mode=Share Deny N' +
      'one;Persist Security Info=False;Jet OLEDB:System database="";Jet' +
      ' OLEDB:Registry Path="";Jet OLEDB:Database Password="";Jet OLEDB' +
      ':Engine Type=5;Jet OLEDB:Database Locking Mode=0;Jet OLEDB:Globa' +
      'l Partial Bulk Ops=2;Jet OLEDB:Global Bulk Transactions=1;Jet OL' +
      'EDB:New Database Password="";Jet OLEDB:Create System Database=Fa' +
      'lse;Jet OLEDB:Encrypt Database=False;Jet OLEDB:Don'#39't Copy Locale' +
      ' on Compact=False;Jet OLEDB:Compact Without Replica Repair=False' +
      ';Jet OLEDB:SFP=False'
    LoginPrompt = False
    Mode = cmShareDenyNone
    Provider = 'Microsoft.Jet.OLEDB.4.0'
    Left = 96
    Top = 26
  end
  object ADOTable1: TADOTable
    Active = True
    Connection = ADOConnection1
    CursorType = ctStatic
    TableName = 'tb_pegawai'
    Left = 136
    Top = 26
  end
end
