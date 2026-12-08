program lima;
uses crt;

var
    saldo, setor, tarik : longint;
    pilih : integer;

begin
    saldo:=500000;
    repeat
        clrscr;
        writeln('1. Cek saldo');
        writeln('2. setor tunai');
        writeln('3. tarik tunai');
        writeln('4. Cek saldo');
        write('Masukkan pilihanmu : '); readln(pilih);

        case pilih of
        1:
        begin
            writeln('Sisa saldo : ', saldo); readln;
        end;

        2: 
        begin 
            write('Masukkan Nominal Setoran : '); readln(setor); 
            saldo:=saldo+setor; readln;
        end;

        3:
        begin
            repeat
                write('Masukkan Nominal Tarik tunai : '); readln(tarik);
                if tarik>saldo then writeln('Saldo tidak mencikupi, Ulangi lagi!');
            until (tarik<=saldo);
            saldo:=saldo-tarik; readln;
        end;

        else
        writeln('Terimakasih'); readln;
        end;
    until(pilih=4);
end.