unit Unit3;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DB, ADODB, Grids, DBGrids;

type
  TForm3 = class(TForm)
    Label1: TLabel;
    DataSource1: TDataSource;
    DBGrid1: TDBGrid;
    ADOConnection1: TADOConnection;
    Button1: TButton; // Tambah
    Button2: TButton; // Update
    Button3: TButton; // Hapus
    ADOTable1: TADOTable;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Edit1: TEdit; // NIP
    Edit2: TEdit; // Nama
    Edit4: TEdit; // Jabatan
    Edit5: TEdit; // Unit Kerja
    RadioButton1: TRadioButton; // Laki-laki
    RadioButton2: TRadioButton; // Perempuan
    Button4: TButton; // Kembali
    ComboBox1: TComboBox;
    Button5: TButton; // Golongan
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject); // Prosedur Hapus
    procedure Button4Click(Sender: TObject);
    procedure DBGrid1CellClick(Column: TColumn);
    procedure FormCreate(Sender: TObject);
    procedure Button5Click(Sender: TObject);
  private
    { Private declarations }
    procedure BersihkanForm;
  public
    { Public declarations }
  end;

var
  Form3: TForm3;

implementation

uses Unit2, Unit5;

{$R *.dfm}

// PROSEDUR MEMBERSIHKAN FORM
procedure TForm3.BersihkanForm;
begin
  Edit1.Clear;
  Edit2.Clear;
  Edit4.Clear;
  Edit5.Clear;
  ComboBox1.ItemIndex := -1;
  ComboBox1.Text := '====Pilih Golongan====';
  RadioButton1.Checked := False;
  RadioButton2.Checked := False;

  // Cek apakah Edit1 terlihat dan aktif sebelum SetFocus
  if Edit1.CanFocus then 
    Edit1.SetFocus;
end;

// MENAMPILKAN DATA SAAT GRID DIKLIK
procedure TForm3.DBGrid1CellClick(Column: TColumn);
begin
  if not ADOTable1.IsEmpty then
  begin
    Edit1.Text := ADOTable1.FieldByName('nip').AsString;
    Edit2.Text := ADOTable1.FieldByName('nama').AsString;
    
    // Set ComboBox sesuai data di tabel
    ComboBox1.Text := ADOTable1.FieldByName('golongan').AsString;

    if ADOTable1.FieldByName('jenis_kelamin').AsString = 'Laki-laki' then
      RadioButton1.Checked := True
    else if ADOTable1.FieldByName('jenis_kelamin').AsString = 'Perempuan' then
      RadioButton2.Checked := True;

    Edit4.Text := ADOTable1.FieldByName('jabatan').AsString;
    Edit5.Text := ADOTable1.FieldByName('unit kerja').AsString;
  end;
end;

// TOMBOL TAMBAH DATA
procedure TForm3.Button1Click(Sender: TObject);
begin
  if (Edit1.Text = '') or (Edit2.Text = '') or (ComboBox1.ItemIndex = -1) then
  begin
    ShowMessage('NIP, Nama, dan Golongan harus diisi!');
    Exit;
  end;

  ADOTable1.Append;
  ADOTable1.FieldByName('nip').AsString := Edit1.Text;
  ADOTable1.FieldByName('nama').AsString := Edit2.Text;
  ADOTable1.FieldByName('golongan').AsString := ComboBox1.Text; // Ambil dari ComboBox

  if RadioButton1.Checked then
    ADOTable1.FieldByName('jenis_kelamin').AsString := 'Laki-laki'
  else if RadioButton2.Checked then
    ADOTable1.FieldByName('jenis_kelamin').AsString := 'Perempuan';

  ADOTable1.FieldByName('jabatan').AsString := Edit4.Text;
  ADOTable1.FieldByName('unit kerja').AsString := Edit5.Text;
  ADOTable1.Post;

  ShowMessage('Data Pegawai berhasil ditambahkan.');
  BersihkanForm;
end;

// TOMBOL UPDATE DATA
procedure TForm3.Button2Click(Sender: TObject);
begin
  if not ADOTable1.IsEmpty then
  begin
    ADOTable1.Edit; 
    ADOTable1.FieldByName('nip').AsString := Edit1.Text;
    ADOTable1.FieldByName('nama').AsString := Edit2.Text;
    ADOTable1.FieldByName('golongan').AsString := ComboBox1.Text; // Simpan dari ComboBox

    if RadioButton1.Checked then
      ADOTable1.FieldByName('jenis_kelamin').AsString := 'Laki-laki'
    else if RadioButton2.Checked then
      ADOTable1.FieldByName('jenis_kelamin').AsString := 'Perempuan';

    ADOTable1.FieldByName('jabatan').AsString := Edit4.Text;
    ADOTable1.FieldByName('unit kerja').AsString := Edit5.Text; 
    ADOTable1.Post;

    ShowMessage('Data Pegawai berhasil diperbarui.');
    BersihkanForm;
  end
  else
    ShowMessage('Pilih data di tabel yang ingin diubah!');
end;

// TOMBOL HAPUS DATA
procedure TForm3.Button3Click(Sender: TObject);
begin
  // 1. Cek apakah ada record yang terpilih atau tabel tidak kosong
  if not ADOTable1.IsEmpty then
  begin
    // 2. Konfirmasi penghapusan dengan menyebutkan Nama atau NIP agar user tidak salah hapus
    if MessageDlg('Apakah Anda yakin ingin menghapus data Pegawai: ' + #13#10 +
                  'NIP: ' + ADOTable1.FieldByName('nip').AsString + #13#10 +
                  'Nama: ' + ADOTable1.FieldByName('nama').AsString + '?', 
                  mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      try
        // 3. Eksekusi penghapusan
        ADOTable1.Delete;
        
        // 4. Beri feedback sukses
        ShowMessage('Data berhasil dihapus dari sistem.');
        
        // 5. Bersihkan form inputan
        BersihkanForm;
      except
        on E: Exception do
          ShowMessage('Gagal menghapus data. Error: ' + E.Message);
      end;
    end;
  end
  else
  begin
    ShowMessage('Pilih data pada tabel terlebih dahulu sebelum menekan tombol Hapus!');
  end;
end;

// TOMBOL KEMBALI
procedure TForm3.Button4Click(Sender: TObject);
begin
  Form3.Hide;
  Form2.Show;
end;

procedure TForm3.FormCreate(Sender: TObject);
begin
  //BersihkanForm;
end;

// TOMBOL CETAK DATA
procedure TForm3.Button5Click(Sender: TObject);
begin
  // Pastikan ada data yang bisa dicetak
  if not ADOTable1.IsEmpty then
  begin
    // Menampilkan jendela preview laporan QuickReport
    // Pastikan nama objek QuickReport di Unit5 adalah QuickReport5
    QuickReport5.Preview;
  end
  else
  begin
    ShowMessage('Data masih kosong, tidak ada yang bisa dicetak.');
  end;
end;

end.
