program tiga;
uses crt;

var s : longint;
var b : real;
var n : string; 

function hitungBunga(saldo:longint):real;
begin
    if saldo>=1000000 then
    begin
        hitungBunga:=saldo*5/100;
    end
    else
    begin
        hitungBunga:=saldo*2/100;
    end;
end;

procedure TampilSaldoAkhir(nama:string;saldo:longint;bunga:real);
begin
    writeln('Nama : ', nama);
    writeln('Saldo Akhir : ', (saldo+bunga):0:0);
end;

begin
    clrscr;
    write('Masukkan nama : '); readln(n);
    write('Masukkan saldo : '); readln(s);

    b:=hitungBunga(s);

    TampilSaldoAkhir(n,s,b);
end.