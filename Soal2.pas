program dua;
uses crt;

var 
    nom : array[1..50] of real;
    tot, rat, kec : real;
    i, n : integer;

begin
    clrscr;
    repeat
        write('Masukkan berapa kali setoran : '); readln(n);
        if (n<1) or (n>50) then writeln('Jumlah setoran minimal 1 dan maksimal 50')
    until (n>0) and (n<=50);

    tot:=0;
    kec:=nom[1];
    for i:=1 to n do 
    begin
        write('Masukkan setoran ke-', i, ' = '); readln(nom[i]);
        tot:=tot=nom[i];
        if nom[i]<kec then kec:=nom[i];
    end;

    rat:=tot/n;

    writeln('Total : ', tot);
    writeln('Rata-rata : ', rat);
    writeln('Setoran terkecil : ', kec);
end.