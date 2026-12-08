program empat;
uses crt;

type
    TNasabah = record
    NoRek, Nama : string;
    SaldoAwal, Setoran, SaldoAkhir : longint;
    end;

var 
    i, n : integer;
    nas : array[1..30] of TNasabah;

begin
    clrscr;
    write('Masukkan jumlah nasabah : '); readln(n);
    for i:=1 to n do
    begin
        clrscr;
        writeln('Nasabah ke-', i);
        write('Nama : '); readln(nas[i].Nama);
        write('NoRek : '); readln(nas[i].NoRek);
        write('saldo awal : '); readln(nas[i].SaldoAwal);
        write('Setoran : '); readln(nas[i].Setoran);
        nas[i].SaldoAkhir:=nas[i].SaldoAwal+nas[i].Setoran;
    end;

    clrscr;
    for i:=1 to n do 
    begin
        writeln('Nasabah ke-',i);
        writeln('Nama : ', nas[i].Nama);
        writeln('No Rek : ', nas[i].NoRek);
        writeln('Saldo Awal : ', nas[i].SaldoAwal);
        writeln('Setoran : ', nas[i].Setoran);
        writeln('Saldo Akhir : ', nas[i].SaldoAkhir);
        writeln;
    end;
end.