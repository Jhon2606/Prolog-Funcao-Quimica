%Molecula Composta 1 (Ácido Carboxílico + Amina + Cloro)

atomo(c1,h1,hidrogenio).
atomo(c1,h2,hidrogenio).
atomo(c1,h3,hidrogenio).
atomo(c1,h4,hidrogenio).
atomo(c1,c1,carbono).
atomo(c1,c2,carbono).
atomo(c1,o1,oxigenio).
atomo(c1,o2,oxigenio).
atomo(c1,n,nitrogenio).
atomo(c1,cl,cloro).

ligacaosimples(c1,h1,c1).
ligacaosimples(c1,c1,cl).
ligacaosimples(c1,c1,n).
ligacaosimples(c1,n,h2).
ligacaosimples(c1,n,h3).
ligacaosimples(c1,c1,c2).
ligacaosimples(c1,c2,o2).
ligacaosimples(c1,o2,h4).
ligacaodupla(c1,c2,o1).

ligacaodupla(xx,a,b).
ligacaotripla(xx,a,b).
