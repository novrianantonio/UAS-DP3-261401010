program satu;
uses crt;

var i, h, n : integer;

begin
    clrscr;
    repeat
        write('Masukkan N : '); readln(n);
        if (n<1) or (n>100) then writeln('N harus diantara (1<=N<=100)');
    until (n>=1) and (n<=100);
    
    write('Deret Bilangan : ');

    i:=0;
    h:=0;
    while i<n do 
    begin
        i:=i+1;
        if (i mod 4 = 0) or (i mod 2 <> 0) then continue;
        write(i, ' '); 
        h:=h+i;
    end;
    writeln;
    writeln('Total : ', h); 
end.