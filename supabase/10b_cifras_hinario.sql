-- Cifras importadas dos .docx (Cânticos e Hinário).
-- Rode no SQL Editor do Supabase. Pode rodar mais de uma vez.
-- Atualiza a cifra e o tom das músicas que já existem (pelo título) e cria as que não existirem.
-- tom_revisar = true marca as músicas em que o tom estimado merece conferência (confiança média/baixa).
alter table louvor.musicas add column if not exists tom_revisar boolean not null default false;
notify pgrst, 'reload schema';

-- Hinário: 011 - Trindade Santíssima  (tom D, confiança alta)
update louvor.musicas set cifra = $c$[D]Santo! [Bm]Santo! [F#m]Santo[D]! Deu[G]s onipoten[D]te!

[A]Louvam nossas [Bm]voze[A/C#]s, Teu Nome[E] com fervor[A]!

[D]Santo! [Bm]Santo! [F#m]Santo[D]! Jus[G]to e compa[D]ssivo!

[Bm]És [F#m]Deus tr[G]iúno, [D]Exce[G]lso [A]Criad[D]or!

[D]Santo! [Bm]Santo! [F#m]Santo[D]! Nós[G] os pecado[D]res!

[A]Não podemos ve[Bm]r, [A/C#]Tua Glória [E]sem temor! [A]

[D]Tu somen[Bm]te és [F#m]Santo[D]! Só [G]Tu és perf[D]eito!

[Bm]Deus[F#m] sober[G]ano, [D]Imens[G]o em [A]Teu [D]amor!

[D]Santo! [Bm]Santo! [F#m]Santo[D]! Tod[G]os os remi[D]dos!

[A]Juntos com os [Bm]anj[A/C#]os, Proclam[E]am Teu louv[A]or!

[D]Antes de[Bm] forma[F#m]r-se [D]o fir[G]mamento e [D]a terra

[Bm]Eras[F#m] e sem[G]pre és[D] E [G]hás de[A] ser[D] Senhor

[D]Santo! [Bm]Santo! [F#m]Santo[D]! Deu[G]s onipoten[D]te!

[A]Tuas obras lou[Bm]vam[A/C#] Teu Nome [E]com fervor! [A]

[D]Santo! [Bm]Santo! [F#m]Santo[D]! Jus[G]to e compa[D]ssivo!

[Bm]Deus[F#m] sober[G]ano, [D]Excel[G]so Cr[A]iado[D]r!$c$, tom = 'D', tom_revisar = false where categoria = 'Hinário' and titulo = '011 - Trindade Santíssima';
insert into louvor.musicas (titulo, artista, tom, cifra, categoria, tom_revisar) select '011 - Trindade Santíssima', '', 'D', $c$[D]Santo! [Bm]Santo! [F#m]Santo[D]! Deu[G]s onipoten[D]te!

[A]Louvam nossas [Bm]voze[A/C#]s, Teu Nome[E] com fervor[A]!

[D]Santo! [Bm]Santo! [F#m]Santo[D]! Jus[G]to e compa[D]ssivo!

[Bm]És [F#m]Deus tr[G]iúno, [D]Exce[G]lso [A]Criad[D]or!

[D]Santo! [Bm]Santo! [F#m]Santo[D]! Nós[G] os pecado[D]res!

[A]Não podemos ve[Bm]r, [A/C#]Tua Glória [E]sem temor! [A]

[D]Tu somen[Bm]te és [F#m]Santo[D]! Só [G]Tu és perf[D]eito!

[Bm]Deus[F#m] sober[G]ano, [D]Imens[G]o em [A]Teu [D]amor!

[D]Santo! [Bm]Santo! [F#m]Santo[D]! Tod[G]os os remi[D]dos!

[A]Juntos com os [Bm]anj[A/C#]os, Proclam[E]am Teu louv[A]or!

[D]Antes de[Bm] forma[F#m]r-se [D]o fir[G]mamento e [D]a terra

[Bm]Eras[F#m] e sem[G]pre és[D] E [G]hás de[A] ser[D] Senhor

[D]Santo! [Bm]Santo! [F#m]Santo[D]! Deu[G]s onipoten[D]te!

[A]Tuas obras lou[Bm]vam[A/C#] Teu Nome [E]com fervor! [A]

[D]Santo! [Bm]Santo! [F#m]Santo[D]! Jus[G]to e compa[D]ssivo!

[Bm]Deus[F#m] sober[G]ano, [D]Excel[G]so Cr[A]iado[D]r!$c$, 'Hinário', false where not exists (select 1 from louvor.musicas where categoria = 'Hinário' and titulo = '011 - Trindade Santíssima');
-- Hinário: 110-A - Crer e observar  (tom E, confiança alta)
update louvor.musicas set cifra = $c$Em Jesus con[E]fiar, [C#m]sua lei obser[B]var,       [E]

Oh! que gozo, [A]que benção, que [E]paz!           [B]

Satisfeito [E]guardar[C#m] tudo quanto [B]ordenar:   [E]

Ale[A]gria perene [Bsus]nos traz.   [E]

[B]Crer e obse[E]rvar tudo quanto[C#] ordenar!         [F#m]
O [B]fiel obedece[E] ao que Cristo manda[Bsus]r!           [E]

O inimig[E]o fala[C#m]z, a calúnia [B]mordaz     [E]

Cristo sabe des[A]prestigiar[E];       [B]

Nem tristeza[E], nem dor, [C#m]nem intriga, [B]a maior,            [E]

Pode o cre[A]nte fiel abal[Bsus]ar.        [E]

Grande prova[E] de am[C#m]or, comunhão no Senhor,[B]           [E]

Tem o crente ze[A]loso e lea[E]l!          [B]

O seu rosto [E]mirar,[C#m] seus segredos privar[B]:          [E]

É consolo [A]que não tem ig[Bsus]ual.       [E]

Resolut[E]o, Sen[C#m]hor, e com zelo e ferv[B]or,        [E]

Os Teus passos [A]queremos seguir![E]              [B]

Teus precei[E]tos guardar, O[C#m] teu nome exa[B]ltar,      [E]

Sempre a tua vonta[A]de cumprir.  [Bsus]           [E]$c$, tom = 'E', tom_revisar = false where categoria = 'Hinário' and titulo = '110-A - Crer e observar';
-- Hinário: 121 - Perfeição  (tom D, confiança alta)
update louvor.musicas set cifra = $c$[D]Mais pureza dá-me, [Ddim]mais [D]horr[Bm]or ao mal,          [A4]   [A]

[D]Mais calma em pesares, [Ddim]mais [D]alto[Bm] ideal; [E]        [G/A]

Mais fé no meu Mestre, mais[D4] con[D]sagra[G]ção,                [D]

Mais gozo em servi-lo, mais [G]grata or[D/A]ação.[G/A]          [D]

[D]Mais Prudência dá-me, ma[Ddim]is pa[D]z, [Bm]meu Senhor,         [A4]   [A]

[D]Mais firmeza em Cristo, mai[Ddim]s for[D]ça [Bm]na dor; [E]        [G/A]

Mais reto me torna, [D4]mais [D]trist[G]e ao pecar,         [D]

Mais humilde filho, mais [G]pront[D/A]o em [G/A]te amar             [D]

[D]Mais confiança dá-me, ma[Ddim]is fo[D]rça[Bm] em Jesus,          [A4]   [A]

[D]Mais do seu domínio, [Ddim]mais [D]da [Bm]sua luz; [E]       [G/A]

Mais rica esperança, [D4]mais[D] obra[G]s aqui,             [D]

Mais ânsias da Glória, mai[G]s vida [D/A]em ti.[G/A]          [D]

[G/D]Amém.[D]$c$, tom = 'D', tom_revisar = false where categoria = 'Hinário' and titulo = '121 - Perfeição';
-- Hinário: 128 - Comunhão preciosa  (tom G, confiança alta)
update louvor.musicas set cifra = $c$Precios[G]as são as horas    [C]
Na presença [D]de Jesus!       [G]
Co[D/F#]munhão delici[B/D#]osa  [Em]
Da minha alm[Asus]a com a .luz          [D]
Os cuid[Dsus]ados deste mundo      [G]
Não me podem [B7]abalar, [Em]     [B7]
Pois é ele [G]o meu[G/F] abrigo   [C/E]
[Cm/Eb]Quando[Bb/D] o tenta[Bb]dor cheg[Eb]ar.
Quando o tenta[G/D]dor che[Dsus]gar.    [G]

Ao sentir[G]-me rodeado      [C]
De cuidados te[D]rreais,      [G]
Ir[D/F#]ritado [B/D#]e aba[Em]tido,
Ou em dúvid[Asus]as fatais,     [D]
A Je[Dsus]sus eu me dirijo   [G]
Nesses tempos [B7]de afliçã[Em]o;   [B7]
As pala[G]vras que ele [G/F]fala   [C/E]
[Cm/Eb]Trazem[Bb/D] paz con[Bb]solaçã[Eb]o
Trazem paz [G/D]consola[Dsus]ção     [G]

Se confesso[G] meus temores,      [C]
Toda a minha imp[D]erfeição,          [G]
Ele [D/F#]escuta co[B/D#]m paciên[Em]cia
Essa [Asus]triste confissão.  [D]
Com ternu[Dsus]ra repreende     [G]
Meu pecado e[B7] todo o [Em]mal;     [B7]
É Jesus[G] o meu [G/F]Amigo,  [C/E]
[Cm/Eb]O    [Bb/D]melhor e [Bb]o mais [Eb]leal.
O melhor e[G/D] o mais[Dsus] leal.  [G]

Se quereis [G]saber quão doce         [C]
É a divin[D]a comunhão,     [G]
Pode[D/F#]reis mui bem [B/D#]prová-la [Em]
E te[Asus]reis compensação.     [D]
Procura[Dsus]i estar sozinhos[G]
Em conversa [B7]com Jesu[Em]s,   [B7]
Provareis [G]na vos[G/F]sa vida   [C/E]
[Cm/Eb]O     [Bb/D] poder qu[Bb]e vem da[Eb] cruz.
O poder[G/D] que vem da[Dsus] cruz.  [G]$c$, tom = 'G', tom_revisar = false where categoria = 'Hinário' and titulo = '128 - Comunhão preciosa';
-- Hinário: 131 - Vida Santificada  (tom E, confiança alta)
update louvor.musicas set cifra = $c$[E]Para seres san[E4]to,[E] temp[A/B]o hás de tomar;           [E]
[E]Com o grande Mestre, se[E4]u [E]Livro [F#4]estud[F#]ar;          [B]
[A/B]Hás de sempre amá-lo, aos[E] fiéis [A/B]valer,         [E]
[E]E as bênçãos celestes [A]de Deus re[E/B]cebe[A/B]r.        [E]

[E]Para seres pur[E4]o, [E]tempo[A/B] hás de encontrar;        [E]
[E]A sós com teu Mestre mu[E4]i [E]freqüen[F#4]te [F#]estar.        [B]
[A/B]Teu olhar bem fito nel[E]e sem[A/B]pre ter,      [E]
[E]Teus atos provando seu [A]grand[E/B]e po[A/B]der.      [E]

[E]Para seres for[E4]te,[E] temp[A/B]o hás de buscar;          [E]
[E]Ao Mestre seguindo por [E4]ond[E]e [F#4]guiar[F#];         [B]
[A/B]No gozo ou tristeza, [E]sempre [A/B]obedecer,           [E]
[E]Ao seu bom conselho com[A] fé recor[E/B]rer.[A/B]          [E]

[E]Para seres úti[E4]l, [E]tempo[A/B] hás de guardar!          [E]
[E]Ser calmo e paciente, [E4]em [E]todo [F#4]luga[F#]r.        [B]
[A/B]Ter a sua gra[E]ça, e [A/B]mostrar amor,      [E]
[E]Contente e submisso aos[A] pés [E/B]do Se[A/B]nhor,        [E]$c$, tom = 'E', tom_revisar = false where categoria = 'Hinário' and titulo = '131 - Vida Santificada';
-- Hinário: 137 - Abrigo no Temporal  (tom E, confiança alta)
update louvor.musicas set cifra = $c$Roch[E]edo forte é o Senhor,   [F#m7]     [E/G#]
Refú[E]gio na tribu---laç[B/D#]ão!  [E]   [Bsus]
Constante[E] e firme ampara--dor,       [F#m7]     [E/G#]
Ref[E/B]úgio na tribulaç[Bsus]ão!   [E]

[E/G#]Oh!    [A]Cristo é nosso abrigo no temporal,          [E]  [B/E]    [E]
Na ten[Bsus]tação, em todo mal   [E]
[E/G#]Sim, Cri[A]sto é nosso abrigo no temporal,          [E]  [B/E]    [E]
Ref[E/B]úgio na tribulaç[Bsus]ão!   [E]

É como[E] sombra no ca----lor,   [F#m7]     [E/G#]
Descans[E]o na tribu---lação![B/D#]     [E]   [Bsus]
Refaz[E] as forças, dá vi----gor:  [F#m7]     [E/G#]
Desca[E/B]nso na tribulação! [Bsus]       [E]

Pilo[E]to bom no bravo mar,   [F#m7]     [E/G#]
Firm[E]eza na tribu---laçã[B/D#]o!   [E]   [Bsus]
Ancorad[E]ouro singu-----lar, [F#m7]     [E/G#]
Fir[E/B]meza na tribulação![Bsus]      [E]

Leal[E] Amigo e Benfeitor,  [F#m7]     [E/G#]
Auxí[E]lio na tribu---laçã[B/D#]o!   [E]   [Bsus]
Fiel[E] e eterno Salva----[F#m7]dor, [E/G#]
Aux[E/B]ílio na tribulaç[Bsus]ão!   [E]$c$, tom = 'E', tom_revisar = false where categoria = 'Hinário' and titulo = '137 - Abrigo no Temporal';
-- Hinário: 144 - Segurança e Alegria  (tom C, confiança alta)
update louvor.musicas set cifra = $c$Que segurança tenh[C]o em [F/C]Jesus,         [C]
Pois nele gozo [Am]paz, vi[D]da e luz!      [G]
Com Cristo herdeiro, Deu[C]s me acei[F/C]tou                [C]
Mediante o Filho qu[F]e me salv[F/G]ou!            [C]

[G]Conto esta história, [C]cantando[F/C] assim:          [C]
Cristo, na cruz, foi[F] morto por mi[D]m!              [G]
Conto esta história, can[C]tado [F/C]assim:            [C]
Cristo, na cruz, foi[F]    [Dm]morto [G]por mim!          [C]

Inteiramente [C]me sub[F/C]meti,         [C]
Plena alegria [Am]nele[D] senti.   [G]
Anjos, descendo,[C] trazem dos[F/C] céus            [C]
Provas da graça [F]que vem [F/G]de Deus.           [C]

[G]Conto esta história, [C]cantando[F/C] assim:          [C]
Cristo, na cruz, foi[F] morto por mi[D]m!              [G]
Conto esta história, can[C]tado [F/C]assim:            [C]
Cristo, na cruz, foi[F]    [Dm]morto [G]por mim!          [C]

Firmado em Cristo, no [C]seu amor[F/C],             [C]
Estou contente [Am]em meu Salvad[D]or!            [G]
Esperançoso [C]hei de[F/C] viver        [C]
Por Jesus Cristo, [F]por seu[F/G] poder.         [C]

[G]Conto esta história, [C]cantando[F/C] assim:          [C]
Cristo, na cruz, foi[F] morto por mi[D]m!              [G]
Conto esta história, can[C]tado [F/C]assim:            [C]
Cristo, na cruz, foi[F]    [Dm]morto [G]por mim!          [C]$c$, tom = 'C', tom_revisar = false where categoria = 'Hinário' and titulo = '144 - Segurança e Alegria';
-- Hinário: 145 - Refúgio Verdadeiro  (tom G, confiança alta)
update louvor.musicas set cifra = $c$Seguro[G] estou, não tenho temor do mal!       [C]          [G]
Sim, guardado [Em]pela fé em meu [A]Jesus.               [D]
Não posso [G]duvidar desse amor leal          [C]       [G]
Ele em seu cam[C]inho sempre me condu[D]z.                   [G]
Não me deixará,[D] mas me abrigará,              [G]
Do pecado[D/A] vil me[A] vem livrar!           [D]
A su[G]a graça não me recusará,     [C]       [G]
Sim, Jesus é[C] quem me pode sustentar[D].                [G]

No poder de[G] Cristo Mestre,      [Am]       [Am/G]
Minha vida [D/F#]salva está!       [G]
Do perigo [C]que cercá-la      [G]
Ele [Em]pode[Em/D]rá livrá[C]-la!   [G/B]
Seu poder et[Am]erno sempre a [D]susterá!            [G]

Abrigo[G] eterno tenho no Salvador,        [C]     [G]
Ele escond[Em]e a minha vida em seu [A]poder;              [D]
Não posso[G] ter receio do malfeitor      [C]      [G]
Que procura, [C]pertinaz, me en[D]fraquecer.              [G]
Confiado, [D]então, nessa proteção,      [G]
Sigo a Cris[D/A]to e quero[A] ser fiel       [D]
Na min[G]ha vida cheio de gratidão,      [C]      [G]
Sim, a meu [C]Senhor e Rei Emanuel. [D]               [G]

No poder de[G] Cristo Mestre,      [Am]       [Am/G]
Minha vida [D/F#]salva está!       [G]
Do perigo [C]que cercá-la      [G]

Ele [Em]pode[Em/D]rá livrá[C]-la!   [G/B]
Seu poder et[Am]erno sempre a [D]susterá!            [G]

Perigo[G] algum me pode causar temor,       [C]         [G]
Pois meu Salvado[Em]r não me abandonará!  [A]                 [D]
Com sua pr[G]oteção e com seu amor,       [C]          [G]
Dirigin[C]do a minha vida ele es[D]tará.             [G]
Nunca o deixare[D]i, mas fiel serei,             [G]
Sempre firme, [D/A]cheio [A]de fervor!          [D]
Estan[G]do bem firmado em Jesus, meu Rei       [C]             [G]
Sigo avante,[C] confiando em [D]seu amor               [G]

No poder de[G] Cristo Mestre,      [Am]       [Am/G]
Minha vida [D/F#]salva está!       [G]
Do perigo [C]que cercá-la      [G]
Ele [Em]pode[Em/D]rá livrá[C]-la!   [G/B]
Seu poder et[Am]erno sempre a [D]susterá!            [G]$c$, tom = 'G', tom_revisar = false where categoria = 'Hinário' and titulo = '145 - Refúgio Verdadeiro';
-- Hinário: 146 - Segurança do Crente  (tom E, confiança baixa)
update louvor.musicas set cifra = $c$Oh![E] Quão preciosa e [A]rica promessa
De Jesu[B]s Cristo, cele[E]ste Rei.
Ao que conf[A]ia na sua gr[E]aça
Diz ele: “Nunca [F#]te deixarei!”     [B]

Oh! Não temas! [B4]Oh nã[B]o temas!             [E4]     [E]
Pois eu[F#] contigo sempr[B]e serei.
Oh não temas! [E]Oh não temas!     [A]
Porque eu nunca te [E/B]deixarei![Bsus]             [E]

Pa[E]ra remir-te dei o[A] meu sangue.
Vem sem dem[B]ora, pois te chamei.    [E]
Meu, para [A]sempre, tu és agora; [E]
Nunca, sim nunca te dei[F#]xarei.           [B]

Inda que [E]indigno foste escolhido[A],
Jama[B]is vacile, porque te amei.    [E]
Quem dos meus braços [A]pode arrancar-te?        [E]
Seguro sempre [F#]te guardarei!                [B]$c$, tom = 'E', tom_revisar = true where categoria = 'Hinário' and titulo = '146 - Segurança do Crente';
-- Hinário: 148 - Oração Noturna  (tom G, confiança alta)
update louvor.musicas set cifra = $c$[G]Finda-se este dia que [Am]meu [D]Pai me deu,                    [G]     [D/F#]
[Em]Sombras vespertinas cob[Am]rem já o[A/C#] céu.            [Dsus]
[G]Ó Jesus bendito, [Am]se comig[D]o [D/C]estás,      [Bm7(5b)]
[E]Eu não temo a noite, vou [Am]dormir em [C/D]paz.                    [G]      [Dsus]

[G]Com pecados hoje, eu te[Am] entr[D]isteci,                [G]     [D/F#]
[Em]Mas perdão te peço por [Am]amor [A/C#]de ti.            [Dsus]
[G]Sou pequeno e frá[Am]gil, liv[D]ra-[D/C]me do mal! [Bm7(5b)]
[E]Que em ti eu tenha prot[Am]eção fina[C/D]l.              [G]      [Dsus]

[G]Guarda o marinheiro no vi[Am]olento [D]mar,                     [G]     [D/F#]
[Em]E ao que sofre dores qu[Am]eiras co[A/C#]nfortar.         [Dsus]
[G]Ao tentado estende tua[Am] mão, Se[D]nho[D/C]r!         [Bm7(5b)]
[E]Manda ao triste, aflito, o [Am]Consolad[C/D]or.               [G]      [Dsus]

[G]Pelos pais e amigos, [Am]pela santa [D]Lei,              [G]     [D/F#]
[Em]Pelo amor divino, [Am]graças [A/C#]te darei!         [Dsus]
[G]Ó Jesus, aceita[Am] minha [D]petição,[D/C]        [Bm7(5b)]
[E]E, seguro durmo [Am]sem pertu[C/D]rbação Amém           [G]    [C/G]     [G]$c$, tom = 'G', tom_revisar = false where categoria = 'Hinário' and titulo = '148 - Oração Noturna';
-- Hinário: 154 - Segurança e Paz  (tom E, confiança alta)
update louvor.musicas set cifra = $c$[E]Pelo val[B]e escuro [E]seguirei,[B/D#] Jesu[E]s,     [B]
[E]Mas por ti segu[F#]ro, ven[B]do [E]a tu[B/F#]a luz,     [F#]    [B]
[B/D#]O meu pas[E]so incert[B]o Tu dirigirá[A]s!            [B]
[E]Ao sent[C#m]ir-te   pe[A]rto[F#m]   nu[A/B]nca perco[B] a paz!      [E]

[E]Os espin[B]hos tantos, [E]que nos vem [B/D#]sangrar,   [E]               [B]
[E]São remédio[F#]s santos par[B]a nos[E] cur[B/F#]ar.   [F#]         [B]
[B/D#]Onde exis[E]te a graça[B] que nos vem [A]dos céus,                   [B]
[E]Tudo o que [C#m]se passa[A]   [F#m] most[A/B]ra o amor de Deus[B].            [E]

[E]Não há dor qu[B]e seja sem di[E]vino [B/D#]fim;     [E]       [B]
[E]Faze, ó Deus,[F#] que a Igreja comp[B]reenda [E]assi[B/F#]m!      [F#]             [B]
[B/D#]E apesa[E]r das trevas [B]possa ver[A], Senhor,                [B]
[E]Que Tu mesmo [C#m]as levas  [A] co[F#m]m ime[A/B]nso amor.[B]             [E]

[E]Breve a noite [B]desce, noi[E]te de Em[B/D#]aús!       [E]       [B]
[E]E meu ser ca[F#]rece de[B] te[E] ver[B/F#], Jesus[F#]!        [B]
[B/D#]Companheiro[E] amigo, que[B] ao meu lado [A]vens,                       [B]
[E]Sim est[C#m]ás comi[A]go,[F#m] semp[A/B]re me sus[B]tém. Amém    [E]      [A/E]     [E]$c$, tom = 'E', tom_revisar = false where categoria = 'Hinário' and titulo = '154 - Segurança e Paz';
-- Hinário: 155 - Castelo Forte  (tom C, confiança alta)
update louvor.musicas set cifra = $c$[C]Castelo forte[G] é nosso [D]Deus,     [G]

Espad[F]a e bom esc[C]udo!      [G]   [C]

[C]Com seu poder defen[G]de os se[D]us            [G]

Em todo[F] transe[C] agudo.    [G]   [C]

Com fúria [G]per—t[D4]i—naz [D]      [G]

Persegu[C]e Sataná[F]s     [Am]

Com ân[Am]imo [D]cruel!    [G]

Mui forte[F] é o Deus [Dm]fiel,   [E]

Igual[F] não há na [C]terra. [G]   [C]

[C]A força do homem [G]na--da faz,[D]          [G]

Sozin[F]ho está per[C]dido!   [G]   [C]

[C]Mas nosso Deus soco[G]rro traz  [D]         [G]

Em seu [F]Filho esco[C]lhido.    [G]   [C]

Sabei[G]s quem é? Je--[D4]sus,  [D]    [G]

O que [C]venceu na[F] cruz,      [Am]

Senhor[Am] dos altos [D]céus,     [G]

E send[F]o o própri[Dm]o Deus,    [E]

Triun[F]fa na [C]batalha[G].  [C]

[C]Se nos quise[G]ssem de—vo—rar  [D]              [G]

Demôn[F]ios não con[C]tados,      [G]   [C]

[C]Não nos iriam[G] derrota[D]r     [G]

Nem ver-nos[F] assustado[C]s.     [G]   [C]

O pr[G]íncip[D4]e do [D]mal,   [G]

Com seu pl[C]ano infernal, [F]      [Am]

Já con[Am]denado[D] está!   [G]

Vencido[F] cai—r[Dm]á    [E]

Por uma[F] só pala[C]vra. [G]   [C]

[C]De Deus o verbo [G]fi—ca—rá [D]             [G]

Sabem[F]os com cert[C]eza,     [G]   [C]

[C]E nada nos [G]assusta[D]rá      [G]

Com Cristo[F] por defes[C]a!    [G]   [C]

Se te[G]mos de pe[D4]rder[D]    [G]

Família[C].,bens, [F]prazer,  [Am]

Se tu[Am]do se [D]acabar  [G]

E a mor[F]te enfim [Dm]chegar,     [E]

Com ele [F]reinar[C]emos!  [G]   [C]$c$, tom = 'C', tom_revisar = false where categoria = 'Hinário' and titulo = '155 - Castelo Forte';
-- Hinário: 018 - Deus dos Antigos  (tom D, confiança baixa)
update louvor.musicas set cifra = $c$[D]Deus [Bm]dos [A/C#]  an-[D]-ti--[G]-gos, [A4]cuja [A]forte [D]mão
[D]Re[Bm]ge e susté[F#m]m os [E4]astros na [E]amplidão!    [A]
[A]Ó Soberano,[F] excelso Cria[E4]dor,   [E]     [A]
[D]Com gra[G]tidão[F#m]    [Bm]     cant[Em]amos teu [A]louvor!  [D]

[D]Desde[Bm] o [A/C#]pas--[D]sa----[G]do [A4]foste no[A]ssa luz[D],
[D]Sol qu[Bm]e até [F#m]hoje [E4]com fulgor [E]reluz!   [A]
[A]Sê nosso Esteio, [F]Guia e [E4]Proteção,  [E]     [A]
[D]Tua[G] Pa[F#m]la--[Bm]------vra[Em], lei[A] e dir[D]eção.

[D]Da [Bm]gue[A/C#]rra  [D] atroz[G], [A4]do crime e ass[A]olação[D],
[D]Dos [Bm]tempos maus[F#m] de um mundo em [E4]confusão,      [E]        [A]
[A]Seja o teu braço o[F] nosso [E4]defensor,  [E]       [A]
[D]Pois co[G]nfia-[F#m]----[Bm]----mos [Em]sempre em ti Senh[A]or!     [D]

[D]Teu [Bm]pov[A/C#]o, ó   [D]Deus, [G]as[A4]siste em seu[A] labor,[D]
[D]No[Bm] teste[F#m]munho do[E4] teu gra[E]nde amor,    [A]
[A]As nossas vidas [F]vem fort[E4]alecer   [E]      [A]
[D]Para o[G] teu [F#m]no---[Bm]----me se[Em]mpre engrandece[A]r. Amém [D]   [G/D]     [D]$c$, tom = 'D', tom_revisar = true where categoria = 'Hinário' and titulo = '018 - Deus dos Antigos';
-- Hinário: 217 - Desprendimento  (tom D, confiança alta)
update louvor.musicas set cifra = $c$Tal com[D]o estou,[Bm7] sem me esquiv[Em7]ar,      [A]    [D]
Me ent[Em7]rego a quem me[G/A] quis salvar.   [D4]         [D]
Pois padeces[D/F#]te em meu lugar,    [G]        [G#dim]
[D/A]Ó Salvad[Bm7]or, eu ve[Em7]nho a[A]  ti.[D]

Tal com[D]o estou,[Bm7] sem es   pe  [Em7] rar [A]     [D]
Das ma[Em7]nchas todas li[G/A]vre es[D4]tar,     [D]
Pureza venho[D/F#] em ti buscar,      [G]        [G#dim]
[D/A]Ó Salvad[Bm7]or, eu ve[Em7]nho a[A] ti. [D]

Tal com[D]o estou,[Bm7] sem di    re [Em7] ção,[A]    [D]
Confus[Em7]o, em grande [G/A]comoção,   [D4]         [D]
Temendo, em luta a te[D/F#]ntação;  [G]        [G#dim]
[D/A]Ó Salvad[Bm7]or, eu ve[Em7]nho a[A] ti. [D]

Tal com[D]o estou,[Bm7] na escu   ri [Em7]  dão[A]      [D]
Me est[Em7]endes tua sa[G/A]nta mã[D4]o,       [D]
E em ti encont[D/F#]ro a salvação;  [G]        [G#dim]
[D/A]Ó Salvad[Bm7]or, eu ve[Em7]nho a[A] ti. [D]

Tal com[D]o estou [Bm7]me aco    lhe [Em7]rás,[A]     [D]
Pureza[Em7] e alív[G/A]io me [D4]darás!   [D]
Tu prometest[D/F#]e e cumprirás;[G]        [G#dim]
[D/A]Ó Salvad[Bm7]or, eu ve[Em7]nho a[A] ti. [D]

Tal[D] como es[Bm7]tou, por teu  [Em7]  amo[A]r   [D]
Sa[Em7]í das [G/A]garras do [D4]opressor! [D]
E teu soment[D/F#]e sou, Senhor[G];       [G#dim]
[D/A]Ó Salvad[Bm7]or, eu ve[Em7]nho a[A] ti. [D]   [G/D]Amém.  [D]$c$, tom = 'D', tom_revisar = false where categoria = 'Hinário' and titulo = '217 - Desprendimento';
-- Hinário: 022 - Os Céus proclamam  (tom D, confiança alta)
update louvor.musicas set cifra = $c$[D]Altamente os céus proclamam[G]     [A]     [D]
[Bm7]Seu di[G]vino Cr[E]iador![A]
[D]Anunciam o firmament[G]o    [A]     [D]
[Bm7]Tua   [G]obras ó[E] Senhor!   [A]
[A]Incessantes, noi  [A/C#]te e  [D] dia,    [A]
[F#m7]Dão [Bm7]sinais do [E]teu pode[A]r,
[D/F#]Sem pala[G]vras, procla  man  do   [A/C#]      [D]
[A/G]Deus ex[D/F#]celso no[A4] sab[A]er![D]

[D]Majestoso o sol  camin[G]ha   [A]    [D]
[Bm7]Pelos [G]céus, com resple[E]ndor!          [A]
[D]Exultando, em seu percurso,[G]     [A]    [D]
[Bm7]Enche o mund[G]o de calor.[E]      [A]
[A]Todo o vasto u     [A/C#]ni  ve[D]r  [A]so
[F#m7]Canta, em co[Bm7]ro, teu[E] louvor!  [A]
[D/F#]E a    [G]nós vem doce en  si   no  [A/C#]      [D]
[A/G]Da    [D/F#]Palavra [A4]do [A]Senho[D]r.

[D]Tua Lei - quão preciosa![G]     [A]     [D]
[Bm7]Brilha mai[G]s que a clara lu[E]z;      [A]
[D]Esclarece as nossas me[G]ntes[A],    [D]
[Bm7]Guia as al[G]mas a Jes[E]us,   [A]
[A]Em tua graça me  di  ta[A/C#]ndo, [D]   [A]
[F#m7]Canta[Bm7]  rei ,[E] ó bom [A]Senhor,
[D/F#]E     [G]será na minha bo   [A/C#]  ca  [D]
[A/G]Agra [D/F#] dável o [A4]teu louv[A]or. A[D] mém[G/D].    [D]$c$, tom = 'D', tom_revisar = false where categoria = 'Hinário' and titulo = '022 - Os Céus proclamam';
-- Hinário: 230 - Adoração  (tom D, confiança média)
update louvor.musicas set cifra = $c$Oh, vind[G]e fiéis, [D]triunfantes e[G] ale[C]gres,  [D4]     [D]
Sim, vin[Em]de a Belém, já [D]movidos de am[A4]or![A]           [D]
Nasce[G/B]u vosso Rei, [Am]o [G]Messias pro[D]metido[A],         [D]

Oh, vinde[G] adoremos! Oh vinde adoremos!               [D4]     [D]
Oh, vind[Am]e ador[D/F#]emos [G]ao nosso [D4]Senh[D]or!    [G]

Olhai[G], admirados[D], a sua humil[G]dade[C],      [D4]     [D]
Os anjos[Em] o louvam com [D]grande fervo[A4]r! [A]           [D]
Pois [G/B]veio conos[Am]co [G]habitar, [D]encarna[A]do,       [D]

Oh, vinde[G] adoremos! Oh vinde adoremos!               [D4]     [D]
Oh, vind[Am]e ador[D/F#]emos [G]ao nosso [D4]Senh[D]or!    [G]

Por nós,[G] das alturas[D] celestes [G]baixa[C]ndo,   [D4]     [D]
Em forma[Em] de servo se[D] fez ,por [A4]amor![A]         [D]
E em [G/B]glórias a vid[Am]a [G]nos dá, sem[D]pitern[A]a,        [D]

Oh, vinde[G] adoremos! Oh vinde adoremos!               [D4]     [D]
Oh, vind[Am]e ador[D/F#]emos [G]ao nosso [D4]Senh[D]or!    [G]

Nos céus[G] adorai-o, [D]vós anjos, em [G]coro[C],      [D4]     [D]
E todos [Em]na terra[D] lhe rendam [A4]lou[A]vor!       [D]
A Deu[G/B]s honra e glória[Am] co[G]ntentes [D]ren[A]damos,    [D]

Oh, vinde[G] adoremos! Oh vinde adoremos!               [D4]     [D]
Oh, vind[Am]e ador[D/F#]emos [G]ao nosso [D4]Senh[D]or!    [G]$c$, tom = 'D', tom_revisar = true where categoria = 'Hinário' and titulo = '230 - Adoração';
-- Hinário: 232 - Pequena vila de Belém  (tom E, confiança alta)
update louvor.musicas set cifra = $c$Pequen[E]a vila de Belém,[A]
Repou[Bsus]sa em teu dormir,        [E]
Enquanto os astros lá [C#]no céu[F#m]
[Bsus]Estão a refulgir.[E]
Porém, nas tuas trevas    [G#]
Resple[C#m]nde eterna luz,   [G#]
Inco[E]mparável, [A]divinal:
Nasceu o[B4] bom Je[B]sus!   [E]

Da virg[E]em mãe nasceu Jesus!    [A]
Vós anj[Bsus]os proclamai      [E]
As boas-novas lá dos céu[C#]s,   [F#m]
E a [Bsus]Deus louvores dai!       [E]
Estrelas matutinas,   [G#]
Em hin[C#m]os de louvor,    [G#]
Aos anjo[E]s e homens proclamai     [A]
De Deus [B4]o eterno [B]amor.     [E]

O dom [E]glorioso, divina[A]l
Nenhu[Bsus]m estrondo faz,        [E]
Assim, aos homens, o[C#] Senhor  [F#m]
Conce[Bsus]de graça e paz.      [E]
Sereno e sem alarde       [G#]
Vem ele[C#m] ao mundo assim,     [G#]
Trazend[E]o aos homens Redenção,        [A]
Amor[B4] e paz [B]sem fim.    [E]
Oh! Vem [E]morar nos corações,       [A]
Divi[Bsus]no Rei , Jesus,   [E]
E faze-os entreve[C#]r no[F#m] céu
Vi[Bsus]sões da tua luz.  [E]
Ali proclamam anjos       [G#]
De Deu[C#m]s o amor fiel!    [G#]
Oh! Vem, [E]Senhor, aqui reinar, [A]
Etern[B4]o Emanu[B]el. Amé[E]m.  [A/E]     [E]$c$, tom = 'E', tom_revisar = false where categoria = 'Hinário' and titulo = '232 - Pequena vila de Belém';
-- Hinário: 239 - Nasce Jesus  (tom C, confiança média)
update louvor.musicas set cifra = $c$[C]Nasce Jesus! Fonte de luz

[C]Descem os anjos can[G]tando.

[G]Nasce Jesus! É nossa luz

[G]Que as trevas vem dissip[C]ando!

[C]Nasce Jesus! Nasce Jesus!

Eis a mensagem ce[F]leste!

Raia a luz [C]da Salvação, [D4]triunf[D]ante ve[G]m!

[G]Salve, ó Cristo! [D]Firma teu justo [G]império!

[G]Gratos louvore[D]s homens e anjos dêem! [G]

[C]Nasce Jesus! Nasce Jesus!

Glória a [F]Deus nas alturas!

[F]Paz na terra, graça e [C]amor

[Dm]A quantos Deus [G]quer bem!           [C]

[C]Deus nos amou! Deus nos mandou

[C]Cristo, seu Filho [G]amado!

[G]Deus nos amou! Deus se encarnou!

[G]Vede o menino deitado!   [C]

[C]Deus nos amou! Deus nos amou!

Digam-no todos os pov[F]os!

Gozam paz e[C] salvação tod[D4]os os [D]que crê[G]em.

[G]Reino bendito[D]! Reino de amor divino!  [G]

[G]Gratos louvor[D]es homens e anjos dêem!  [G]

[C]Nasce Jesus! Nasce Jesus!

Glória a [F]Deus nas alturas!

[F]Paz na terra, graça e [C]amor

[Dm]A quantos Deus [G]quer bem!           [C]$c$, tom = 'C', tom_revisar = true where categoria = 'Hinário' and titulo = '239 - Nasce Jesus';
-- Hinário: 240 - Louvor Angelical  (tom E, confiança alta)
update louvor.musicas set cifra = $c$[E]Eis dos anjos a harmonia!         [B]
[E/G#]Cantam gló[A]ria ao Rei Je[B]sus.     [E]
[E]Paz aos homens que alegria!       [B]
Paz com Deus [F#]em plena luz.             [B]
[B]Ouçam povos, exultantes[E],           [B]
[B]Ergam Salmos triunfante[E]s,          [B]
[A]Aclamando seu Senhor[C#].      [F#m]
[B/D#]Nasce Cris[E]to, o Rede[B]ntor!     [E]

[A]Exultai, ó ter[C#]ra e cé[F#m]us,
[B/D#]Dando glór[E]ia ao Homem-De[B]us!       [E]

[E]Cristo eternamente honrado,       [B]
[E/G#]Do seu tro[A]no se au[B]sentou!  [E]
[E]E entre os homens, encarnado,     [B]
Deus conosco [F#]se mostrou.               [B]
[B]Quão bondosa Divindade![E]            [B]
[B]Quão gloriosa Humanidad[E]e!          [B]
[A]Salve Cristo, Emanue[C#]l!     [F#m]
[B/D#]Luz do mun[E]do, Deus [B]fiel!      [E]

[A]Exultai, ó ter[C#]ra e cé[F#m]us,
[B/D#]Dando glór[E]ia ao Homem-De[B]us!       [E]

[E]Cante o povo resgatado:           [B]
[E/G#]Glória ao Pr[A]íncipe da[B] Paz!    [E]
[E]Deus em Cristo, revelado,         [B]
Vida e luz ao[F#] mundo traz!           [B]
[B]Nasce a fim de renascer[E]mos!        [B]
[B]Vive para reviv[E]ermos!      [B]
[A]Rei, profeta, interc[C#]essor, [F#m]
[B/D#]Louvem tod[E]os ao Senh[B]or!       [E]

[A]Exultai, ó ter[C#]ra e cé[F#m]us,
[B/D#]Dando glór[E]ia ao Homem-De[B]us!       [E]$c$, tom = 'E', tom_revisar = false where categoria = 'Hinário' and titulo = '240 - Louvor Angelical';
-- Hinário: 269 - Pureza no sangue  (tom D, confiança alta)
update louvor.musicas set cifra = $c$[D]Seja bendito o Cordeiro
Que na cruz po[A]r nós padeceu[D];          [A]
[D]Seja bendito o seu sangue          [Bm]
Que por nós, pe[Em]cadores, ve[A]rteu.           [D]
[G]Eis que no sangue lavados,       [D]
[G]E tendo puro [E]o coração,      [A]  [A7]
[D]Os pecadores remidos       [Bm]
Por Jesus [Em]têm com Deus comun[A]hão.        [D]

[D]Alvo mais que a neve,      [A]
[Em]Al--v[A]o mais que a neve!   [D]
[D]Sim, nesse sangue [D5+]lavado,      [G]
Mais [D/A]alvo que a neve eu [A]estou            [D]

[D]Quão espinhosa coroa
Que Jesus [A]por nós suport[D]ou!        [A]
[D]Oh, quão profundas as chagas          [Bm]
Que nos provam [Em]o quanto ele amo[A]u!              [D]
[G]Eis nessas chagas pureza         [D]
[G]Para o maior [E]pecador,   [A]  [A7]
[D]A quem mais alvo que a neve           [Bm]
O teu sangu[Em]e transforma, Sen[A]hor!     [D]

[D]Alvo mais que a neve,      [A]
[Em]Al--v[A]o mais que a neve!   [D]
[D]Sim, nesse sangue [D5+]lavado,      [G]
Mais [D/A]alvo que a neve eu [A]estou            [D]
[D]Se as faltas nós confessarmos
E segui[A]rmos na tua [D]luz,        [A]
[D]Tu não somente perdoas;         [Bm]
Puri[Em]ficas também, [A]ó Jesus! [D]
[G]Lavas de todo pecado             [D]
[G]Que maravilha[E]s de amor!      [A]  [A7]
[D]Pois que mais alvo que a neve          [Bm]
O teu sangue no[Em]s torna , [A]Senhor!          [D]

[D]Alvo mais que a neve,      [A]
[Em]Al--v[A]o mais que a neve!   [D]
[D]Sim, nesse sangue [D5+]lavado,      [G]
Mais [D/A]alvo que a neve eu [A]estou            [D]$c$, tom = 'D', tom_revisar = false where categoria = 'Hinário' and titulo = '269 - Pureza no sangue';
-- Hinário: 270 - Desafio  (tom A, confiança alta)
update louvor.musicas set cifra = $c$Morri[A] na cruz por ti,       [D]
Foi pa[A/E]ra te [E]livra[A]r.      [E]
Meu sang[A]ue ali verti       [D]
E [A/E]posso te[E] salvar. [A]

Morri[E], morri na [E7]cruz por [A]ti,
Que fazes[E] tu por [E7]mim?       [A]
Morri, [E]morri na[E/D] cruz [A/C#]por ti,     [A]
Que fazes[E] tu por mim?         [A]

Vivi[A] assim por ti,    [D]
Sofren[A/E]do a intensa [E]dor!    [A]        [E]
E tud[A]o fiz aqui    [D]
Por se[A/E]r teu Salv[E]ador.    [A]

Morri[E], morri na [E7]cruz por [A]ti,
Que fazes[E] tu por [E7]mim?       [A]
Morri, [E]morri na[E/D] cruz [A/C#]por ti,     [A]
Que fazes[E] tu por mim?         [A]

Sofri[A] na cruz por ti      [D]
A fi[A/E]m de te [E]salvar.[A]        [E]
A vid[A]a consegui      [D]
E [A/E]agora ta[E] vou dar.[A]

Morri[E], morri na [E7]cruz por [A]ti,
Que fazes[E] tu por [E7]mim?       [A]
Morri, [E]morri na[E/D] cruz [A/C#]por ti,     [A]
Que fazes[E] tu por mim?         [A]

Eu tr[A]ouxe a salvação ,      [D]
Dos alt[A/E]os céu[E]s favor.   [A]        [E]
É [A]livre o meu perdão,     [D]
É [A/E]grande o meu [E]amor.     [A]

Morri[E], morri na [E7]cruz por [A]ti,
Que fazes[E] tu por [E7]mim?       [A]
Morri, [E]morri na[E/D] cruz [A/C#]por ti,     [A]
Que fazes[E] tu por mim?         [A]$c$, tom = 'A', tom_revisar = false where categoria = 'Hinário' and titulo = '270 - Desafio';
-- Hinário: 272 - Aleluia ao Cristo Redivivo  (tom C, confiança alta)
update louvor.musicas set cifra = $c$[C]Cristo já ressusci[F]tou! A--[C]-lel[C]ui[Dm]a! [G]  [C]
[F]Sobre a morte triunfo[Dm]u! A--[G]-le[C]lu[Dm]ia![G]   [C]
[G]Tudo [G/B]consumado [C]está! A---lelui[G]a![Am]   [D]  [G]
[G/F]Salv[C/E]ação de gra[F]ça dá! A-[C]-lel[C]ui[F]a![G]   [C]

[C]Cristo sobre a cruz sofre[F]u! A---le[C]luia[C]! [Dm]   [G]  [C]
[F]E por nós ali mo[Dm]rreu! A-[G]--le[C]lu[Dm]ia![G]   [C]
[G]Mas ag[G/B]ora viv[C]o está! A---le[G]lu[Am]ia![D]  [G]
[G/F]Para[C/E] sempre vi[F]verá! [C]A--l[C]el[F]ui[G]a! [C]

[C]Gratos hinos hoje ergu[F]ei! A---lel[C]uia![C]  [Dm]   [G]  [C]
[F]A Jesus, o grand[Dm]e Rei! A-[G]--lel[C]ui[Dm]a! [G]   [C]
[G]Ressurgi[G/B]u, é ve[C]ncedor! A---lel[G]ui[Am]a! [D]  [G]
[G/F]Toda [C/E]glória ao Re[F]dentor! A--[C]lelu[C]ia[F]! [G]   [C]$c$, tom = 'C', tom_revisar = false where categoria = 'Hinário' and titulo = '272 - Aleluia ao Cristo Redivivo';
-- Hinário: 282 - A Grande Comissão  (tom F, confiança baixa)
update louvor.musicas set cifra = $c$[F]Disse Jesus: “Ide por todo o mundo,
E pregai o eterno dom [G7]      [C]
[Gm]Da salvação que, com amor profundo,
Dá o Deus gracioso e [C]bom!”      [C/E]     [F]
[A7]Tendo na cruz a afirmação do amor,[Dm]           [A7]
[Dm]Proclamai o dom do Redentor!         [A7]
[F]Oh! Conquistai    [C]
Almas perdidas,[Dm] buscai       [A7]
O pecador [Bb]enfermo, quase moribu[F]ndo!           [C]     [F]

[F]Vamos, irmãos, levar
Essa luz ao mundo inte[Bb]iro!      [C]
[C7]Vamos, irmãos, contar
Que esse dom é verdadeiro!          [F]
[A7]Vamos, irmãos, pregar
Mui confiados [Dm]no Cordeiro       [A7]
[Bb]Que na cruz, já fez
A nossa Rede[Bb/C]nção!  [F]

[F]Todos marchemos nesse grande intento
De pregar a salvação!  [G7]      [C]
[Gm]Sem recuar, sempre mostrando alento.
Sim, cumpramos a missão     [C]    [C/E]     [F]
[A7]Que o Salvador, Cristo Jesus, nos de[Dm]u!         [A7]
[Dm]Ele está também no posto seu.        [A7]
[F]Diz-nos o Rei:    [C]
“Sempre convosco est[Dm]arei!”        [A7]

Vamos, irmãos, be[Bb]m firmes neste pensamento![F]               [C]     [F]

[F]Vamos, irmãos, levar
Essa luz ao mundo inte[Bb]iro!      [C]
[C7]Vamos, irmãos, contar
Que esse dom é verdadeiro!          [F]
[A7]Vamos, irmãos, pregar
Mui confiados [Dm]no Cordeiro       [A7]
[Bb]Que na cruz, já fez
A nossa Rede[Bb/C]nção!  [F]

[F]Firmes , levemos a mensagem santa
Do Evangelho de Jesus!      [G7]     [C]
[Gm]Esta mensagem divinal, que encanta,
Espargindo graça e [C]luz!    [C/E]     [F]
[A7]Cheia de bênçãos do glorioso Deus,[Dm]           [A7]
[Dm]Que conhece os escolhidos seus,          [A7]
[F]Cheia de amor,    [C]
Vem revelar o [Dm]favor   [A7]
Da compaixão de [Bb]Deus e dá-nos graça tan[F]ta.               [C]     [F]

[F]Vamos, irmãos, levar
Essa luz ao mundo inte[Bb]iro!      [C]
[C7]Vamos, irmãos, contar
Que esse dom é verdadeiro!          [F]
[A7]Vamos, irmãos, pregar
Mui confiados [Dm]no Cordeiro       [A7]
[Bb]Que na cruz, já fez
A nossa Rede[Bb/C]nção!  [F]$c$, tom = 'F', tom_revisar = true where categoria = 'Hinário' and titulo = '282 - A Grande Comissão';
-- Hinário: 287 - Igreja alerta  (tom A, confiança baixa)
update louvor.musicas set cifra = $c$É te[A]mpo! É Tempo, o Mestre está chamando já!

Marchar, [E]marchar, confiando em seu amor!

Partir[A], partir, a salvação a proclamar,

Cumprindo [D]a ordem santa do bom [D#dim]Salvador!           [E4]   [E]  [A]

Marchar, [A]sim avante!

Marchar, [E]sim, erguendo o seu pendão real,

ava[A]nte!
Sim, avante! Unidos sem[E/B]pre, firmes           [B]

avançai![E]

[E7]“Glória! Glória!” Eis que canta a            [A]
multidão!

[E7]Consagrando todo o vosso coração[A],

[F#m]A Jesus obedecei, seu quer[C#]er executai,

[D]Entoai louvo[D#dim]res altos! Avançai! [E4]   [E]  [A]

“Queremo[A]s luz” - É o grito das nações pagãs

Que vem [E]atravessando o imenso mar.

Oh, vamos [A]já levar-lhes novas de amor,

Sem esq[D]uecer também aqui de [D#dim]semear.          [E4]   [E]  [A]

Desper[A]ta, Igreja! E vem o teu dever cumprir.

A tod[E]os faze a Cristo conhecer!

A tua [A]mão estende, com paciente amor,

Ajud[D]a-os, em Jesus, a [D#dim]vida receber.   [E4]   [E]  [A]

Igr[A]eja, alerta! O dia prometido vem,

No qual[E] Jesus, o Salvador, virá!

Por tod[A]a parte, o vitorioso Redentor
Ete[D]rna glória e honra e [D#dim]louvor terá. [E4]   [E]  [A]$c$, tom = 'A', tom_revisar = true where categoria = 'Hinário' and titulo = '287 - Igreja alerta';
-- Hinário: 288 - A Mensagem real  (tom D, confiança alta)
update louvor.musicas set cifra = $c$Sou forasteiro aqu[D]i, em terra estranha [Em]estou,
Celeste Pátri[A4]a, sim, é para [A]onde vou. [D]               [G/A]
Embaixador por[D] Deus, do Reino lá dos céus,          [G]              [G#dim]
Venho em serviço do [D/A]meu Re[A4]i!  [A]      [D]

É a mensagem [A]que me deu,              [D]
Provinda lá dos[G] altos cé[E/G#]us:      [A4]   [A]
Que vos reconcilie[D]is
Com o Senhor,[G] Rei meu!               [G#dim]
Reconciliai[D/A]-vos já com[A4] Deu[A]s!    [D]

Por Deus mandado está,[D] que o homem pecador!    [Em]
Arrependido já[A4] se [A]chegue ao Salvador!       [D]               [G/A]
Pois quem o receber, [D]no Reino vai viver.         [G]              [G#dim]
Venho em serviço do [D/A]meu Re[A4]i!  [A]      [D]

É a mensagem [A]que me deu,              [D]
Provinda lá dos[G] altos cé[E/G#]us:      [A4]   [A]
Que vos reconcilie[D]is
Com o Senhor,[G] Rei meu!               [G#dim]
Reconciliai[D/A]-vos já com[A4] Deu[A]s!    [D]

Mais belo que um rosal, o[D] lar celeste tem     [Em]
A bênção imortal, o [A4]gozo [A]eterno, além. [D]               [G/A]
No céu tem galardão qu[D]em frui a redenção.            [G]              [G#dim]
Venho em serviço do [D/A]meu Re[A4]i!  [A]      [D]

É a mensagem [A]que me deu,              [D]
Provinda lá dos[G] altos cé[E/G#]us:      [A4]   [A]
Que vos reconcilie[D]is
Com o Senhor,[G] Rei meu!               [G#dim]
Reconciliai[D/A]-vos já com[A4] Deu[A]s!    [D]$c$, tom = 'D', tom_revisar = false where categoria = 'Hinário' and titulo = '288 - A Mensagem real';
-- Hinário: 289 - Quem irá  (tom G, confiança alta)
update louvor.musicas set cifra = $c$[G]Eis[C/G] os mil[G]hões que, em trevas tão medonhas,          [D]

[Am]Jazem perdid[D]os, sem o [G]Salvador[A]!       [D]

[G]Oh![C/G] Quem irá[G] as novas proclamando           [D]

[C]Que Deus, em Cristo, sal[G]va o pecador?        [D]      [G]

[G]“Todo poder o Pai[C] me deu,

[A]Na terra como lá [D]no céu!

Ide ao mundo anunciar o [G]Evangelho,   [D]             [G]

[C]E eis-me convosco [G]sempre!”  [D]       [G]

[G]Por[C/G]tas abe[G]rtas, eis por todo o mundo     [D]

[Am]Servos de De[D]us, avante[G] sempre [A]andai!  [D]

[G]Cre[C/G]ntes em [G]Cristo, uni as vossas forças:        [D]

[C]Da escravidão [G]os povos libertai.   [D]      [G]

[G]Ó [C/G]Deus! Ap[G]ressa o glorioso dia        [D]

[Am]Em que os remidos[D] todos se [G]unirão, [A]        [D]

[G]E em [C/G]coro san[G]to, excelso, jubiloso,      [D]

[C]Eternament[G]e glória a ti darão! [D]      [G]$c$, tom = 'G', tom_revisar = false where categoria = 'Hinário' and titulo = '289 - Quem irá';
-- Hinário: 299 - Renovação  (tom Em, confiança alta)
update louvor.musicas set cifra = $c$[Em]Forta[B]lece[C] a[B] tua Ig[Em]reja,

[G]Ó [D]bend[G]it[Em]o  [Am]  [B]Sal[Em]vador!

[Em]Dá-lhe [B]tu--a[C] [B]plena gr[Em]aça,

[G]Oh, [D]ren[G]ov[Em]a  [Am] se[B]u [Em]vigor.

[G]Vivi[D]fica, [Em]vivi[B]fica

[C]Nossas [D/F#]almas, ó Se[G]nhor!   [B]

[Em]Viv[B]ifi-[C]-ca,[B] vi-[Em]-vifica

[G]Noss[D]as al[G]ma[Em]s, [Am]ó  [B] Se[Em]nhor[Am]! Am[Em]ém.$c$, tom = 'Em', tom_revisar = false where categoria = 'Hinário' and titulo = '299 - Renovação';
-- Hinário: 307 - A Santa Peleja  (tom D, confiança alta)
update louvor.musicas set cifra = $c$[D]Erga-se o estandarte[D/F#],       [D]
[G/A]Tremulando à luz!     [D]
Seu brasão: coroa        [A/E]
[E7]Circundando a cruz!         [A]
[G/A]Na cruzada invicta,   [D]
[D/F#]Quem quer hoje entrar,        [G]
[G]E o evangelho santo
Ir [E/G#]anuncia[G/A]r?

[D]Erga-se o estandarte,     [Em7]
[A/C#]Tremulando à luz!     [D]
Seu brasão co[Em7]roa     [D/F#]
[G]Circundan[G/A]do a cruz.      [D]

[D]Luta contra as treva[D/F#]s,      [D]
[G/A]Luta contra o mal!    [D]
Eis-nos à peleja    [A/E]
[E7]Santa, divinal!   [A]
[G/A]Dar combate ao erro,          [D]
[D/F#]À superstição,[G]
[G]E salvar os homens
Da degra[E/G#]dação. [G/A]

[D]Erga-se o estandarte,     [Em7]
[A/C#]Tremulando à luz!     [D]
Seu brasão co[Em7]roa     [D/F#]
[G]Circundan[G/A]do a cruz.      [D]

[D]Vinde ao bom combate[D/F#]        [D]
[G/A]Sem esmorecer!        [D]
De valor eterno         [A/E]
[E7]Glória haveis de ter.       [A]
[G/A]A quem quer segui-lo,        [D]
[D/F#]Eis que diz Jesus:   [G]
[G]“Negue-se a si mesmo,
Tome a sua [E/G#]cruz.”  [G/A]

[D]Erga-se o estandarte,     [Em7]
[A/C#]Tremulando à luz!     [D]
Seu brasão co[Em7]roa     [D/F#]
[G]Circundan[G/A]do a cruz.      [D]

[D]Salvador confi[D/F#]o    [D]
[G/A]Em teu grande amor!           [D]
Entro na batalha     [A/E]
[E7]Com vibrante ardor.         [A]
[G/A]Dá que em teu serviço         [D]
[D/F#]Saiba a cruz tomar      [G]
[G]E teu santo nome
Hoje e sempre [E/G#]honrar    [G/A]

[D]Erga-se o estandarte,     [Em7]
[A/C#]Tremulando à luz!     [D]
Seu brasão co[Em7]roa     [D/F#]
[G]Circundan[G/A]do a cruz.      [D]$c$, tom = 'D', tom_revisar = false where categoria = 'Hinário' and titulo = '307 - A Santa Peleja';
-- Hinário: 312 - Há trabalho certo  (tom E, confiança alta)
update louvor.musicas set cifra = $c$[E]Há trabalho certo para [B]ti cris[C#m]tão           [A]
Que demanda toda tua devoção[E].        [F#]            [B]
[E]Vem, alegremente, a Cri[B]sto obede[C#m]cer,          [A]
Pois só tu, ó crente, o pod[E]erá fazer!          [B]           [E]

[E]Por Jesus é Trabalhar![A]           [E]
[B]Prontamente, fielmente, [E]trabalhar!           [F#]      [B]
[E]Em servi-lo, que praze[A]r!         [E]
[A]E só tu[C#], ó cren[F#m]te, o poderá fazer!  [B]          [E]

[E]Para cada crente o mest[B]re prep[C#m]arou          [A]
Um trabalho certo, quando o [E]resgatou.[F#]                     [B]
[E]O trabalho a que Jesus [B]te cham[C#m]a aqui,       [A]
Como será feito, se não for[E] por ti?       [B]           [E]

[E]Mesmo que humilde, send[B]o para Deus[C#m],             [A]
Ele é contemplado lá do[E]s altos [F#]céus!                [B]
[E]E o esforço feito não[B] será [C#m]em vão,        [A]
Se tiver, de Cristo, pl[E]ena aprovação!       [B]           [E]

[E]Quantos há perdidos, se[B]m a salvaçã[C#m]o,            [A]
Quantos que precisam de consolaçã[E]o!       [F#]            [B]
[E]Como Cristo os ama, faze-os [B]entender[C#m],             [A]
Pois só tu, ó crente, o pod[E]erás fazer.         [B]           [E]$c$, tom = 'E', tom_revisar = false where categoria = 'Hinário' and titulo = '312 - Há trabalho certo';
-- Hinário: 313 - Prontidão  (tom A, confiança alta)
update louvor.musicas set cifra = $c$Quem[A] de Cristo ao lado agora quer andar?
Quem[D] a sua vida quer lh[A]e dedica[B]r?                   [E]
Tudo abandonando, a Jesus [A]seguir,[F#m]     [D]         [C#]
[A]Encarando as lutas que lh[D]e possa[E4]m vir?        [E]              [A]

Quem [E]de Cristo ao lado sempre quer andar?    [B]                            [E]
Quem quer ajudá-lo outros a chamar?          [B]                  [E]
Pe[A]la tua graça, pelo teu amor,
[D]Eis-nos ao teu lado, so[A/E]mos teu,[E4] Senhor!    [E]             [A]

Não [A]ambicionado honras ou poder,
Eis-[D]nos todos firmes pa[A]ra comba[B]ter.                 [E]
Quem o amor de Cristo vem a contem[A]plar,  [F#m]         [D]         [C#]
[A]Há de, resoluto, [D]ao seu [E4]lado estar.  [E]            [A]

Quem [E]de Cristo ao lado sempre quer andar?    [B]                            [E]
Quem quer ajudá-lo outros a chamar?          [B]                  [E]
Pe[A]la tua graça, pelo teu amor,
[D]Eis-nos ao teu lado, so[A/E]mos teu,[E4] Senhor!    [E]             [A]

Nã[A]o com ouro ou prata foi, Senhor Jesus,
Que [D]nos redimiste, mas [A]por tua cr[B]uz.                  [E]
Sim, com o teu sangue, sangue [A]remidor,  [F#m]          [D]        [C#]
[A]Tu nos resgataste de [D]uma vez, [E4]Senhor!      [E]            [A]

Quem [E]de Cristo ao lado sempre quer andar?    [B]                            [E]
Quem quer ajudá-lo outros a chamar?          [B]                  [E]
Pe[A]la tua graça, pelo teu amor,
[D]Eis-nos ao teu lado, so[A/E]mos teu,[E4] Senhor!    [E]             [A]

[A]A peleja sempre dura nos será;
[D]Inimigo forte[A] nos com[B]baterá;              [E]
Mas Onipotente é o [A]Rei dos [F#m]reis![D]          [C#]
[A]A vitória é certa [D]para os[E4] seus fiéis! [E]            [A]$c$, tom = 'A', tom_revisar = false where categoria = 'Hinário' and titulo = '313 - Prontidão';
-- Hinário: 315 - Serviço do Crente  (tom D, confiança baixa)
update louvor.musicas set cifra = $c$Vamos nós trab[D]alhar, somos servos [A/C#]de Deus[Bm],

E o mestre se[Em]guir no caminho dos céus[D]!             [G/A]

Com o seu [D]bom conselho o vigor renova[A/C#]r,   [Bm]

Dili[A]gentes fazendo o [E]que ele ordenar[E/G#].          [A]

No labor, [D]sem cessar,  [A]
A servir[Em]   [A/C#]        a Jesu[D]s.   [G/A]
Com amor e [D]fé e co[D/F#]m o-ra-ção,    [G]   [G#dim]
Até [D/A]que volte o bom Se[G/A]nhor!        [D]

Vamos nós trab[D]alhar e os famintos [A/C#]fartar,[Bm]

Para a fonte [Em]os sedentos depressa levar[D]!              [A]

Só na cruz do [D]Senhor nossa glória [A/C#]será,  [Bm]

Pois Je[A]sus salvação por [E]seu sangue nos dá!                [A]

Vamos nós trab[D]alhar, ajudados [A/C#]por De[Bm]us,

Que a coroa [Em]de glória nos dá lá nos céus[D].              [A]

A mansão dos [D]fiéis sempiterna [A/C#]será,  [Bm]

Pois Jes[A]us salvação in[E]efável nos dá!              [A]$c$, tom = 'D', tom_revisar = true where categoria = 'Hinário' and titulo = '315 - Serviço do Crente';
-- Hinário: 316 - Os intentos de Deus  (tom Em, confiança alta)
update louvor.musicas set cifra = $c$[Em]Os seus intentos cumpre [D]Deus        [Em]
No decorrer do[D]s anos.  [Em]
[Em]Ele executa o seu [D]querer       [Em]
De acordo com seu[D]s planos.     [G]     [Em]
[B]Eia! Aproxima-se o final![C]        [B]
Bem perto[C] o dia vem[Am],  [B]
Quando a glória de Deus        [Em]
Há de o mundo inundar,         [Bm]
Como as águas [Em]cobrem o[B4] mar.   [B]     [Em]

[Em]Desde o longínquo norte ao su[D]l,          [Em]
Em todos os recan[D]tos,     [Em]
[Em]Sai a mensagem do Senhor[D]          [Em]
Da boca dos seu[D]s santos.  [G]     [Em]
[B]Povos, nações, vinde! Atendei! [C]        [B]
O seu[C] apelo [Am]ouvi, [B]
Para a glória de Deus       [Em]
Vir o mundo inundar,        [Bm]
Como as águas [Em]cobrem o[B4] mar.     [B]  [Em]

[Em]Com a bandeira de Jesus[D]       [Em]
Avante, caminh[D]emos.    [Em]
[Em]Seu Evangelho, a salvação[D],      [Em]
Ao mundo anunciemos.[D]     [G]     [Em]
[B]Contra o pecado e todo o mal [C]        [B]
Lutemos [C]com vi[Am]gor,   [B]

Para a glória de Deus       [Em]
Vir o mundo inundar,        [Bm]
Como as águas [Em]cobrem o[B4] mar.     [B]  [Em]

[Em]Nosso trabalho vão ser[D]á       [Em]
Se Deus não for prese[D]nte.     [Em]
[Em]Só ele o esforço aqui bend[D]iz       [Em]
E é quem nutre a semen[D]te.     [G]     [Em]
[B]Eia! Aproxima-se o final![C]        [B]
Bem perto[C] o dia vem[Am],  [B]
Quando a glória de Deus        [Em]
Há de o mundo inundar,         [Bm]
Como as águas [Em]cobrem o[B4] mar.   [B]     [Em]$c$, tom = 'Em', tom_revisar = false where categoria = 'Hinário' and titulo = '316 - Os intentos de Deus';
-- Hinário: 318 - Ceifeiros do Senhor  (tom G, confiança alta)
update louvor.musicas set cifra = $c$[G]Ceifeiros da Seara santa,    Quão poucos, fracos sois!           [C]   [G]      [D]

[Am]Mas forte é Cristo, vosso Mestre     Avante, [D]avante po[A4]is!      [A]           [D]

Os que[G] esperam no Senhor renovar-se-[C]ão!         [G/B]        [D]

[Am]Crescerão em vigor; subirão até às[A7] alturas!            [D]

Correrão[G] e sem fadiga andarão sem se cansar!            [G/B]         [C]

Correr[Am]ão e sem fadiga[D] andarão sem se cans[A]ar!                 [D]

Voa[G/B]rão e nas altu----r[C]as, como[Am] águias se[D]rão![C/D]        [G]

[G]Cansados, tristes, sem alento,     Deixai-vos de chorar!            [C]   [G]      [D]

Se On[Am]ipotente é vosso Mestre,     Por [D]que desanimar?   [A4]       [A]           [D]

Os que[G] esperam no Senhor renovar-se-[C]ão!         [G/B]        [D]

[Am]Crescerão em vigor; subirão até às[A7] alturas!            [D]

Correrão[G] e sem fadiga andarão sem se cansar!            [G/B]         [C]

Correr[Am]ão e sem fadiga[D] andarão sem se cans[A]ar!                 [D]

Voa[G/B]rão e nas altu----r[C]as, como[Am] águias se[D]rão![C/D]        [G]

[G]Jesus está convosco sempre,    Assim nos prometeu.               [C]   [G]      [D]

Corag[Am]em, pois, irmãos avante,     Eis qu[D]e ele já venceu! [A4]      [A]           [D]

Os que[G] esperam no Senhor renovar-se-[C]ão!         [G/B]        [D]

[Am]Crescerão em vigor; subirão até às[A7] alturas!            [D]

Correrão[G] e sem fadiga andarão sem se cansar!            [G/B]         [C]

Correr[Am]ão e sem fadiga[D] andarão sem se cans[A]ar!                 [D]

Voa[G/B]rão e nas altu----r[C]as, como[Am] águias se[D]rão![C/D]        [G]$c$, tom = 'G', tom_revisar = false where categoria = 'Hinário' and titulo = '318 - Ceifeiros do Senhor';
-- Hinário: 032 - O Deus fiel  (tom D, confiança alta)
update louvor.musicas set cifra = $c$[D]Tu és [D5+]fi-----[G]el, Senhor, [A7]meu Pai celeste[D4],  [D]

[G]Teus filhos sabe[D/F#]m que não falhará[E4]s!      [E]  [A]

[A/G]Nunca mudaste[D/F#], Tu nunca faltaste,       [G]

[G#dim]Tal como eras [D/A]Tu sempre será[G/A]s.             [D]

[A]Tu és fiel[D4] Senhor![D] Tu és [B]fiel Se[Em]nhor!

[A]Dia após dia, com [D]bênçãos sem [E4]fim,       [E]      [A]

[A/G]Tua mercê[D/F#] nos sustenta e nos guarda;         [G]

[G#dim]Tu és fiel,[D/A] Senhor, fiel [G/A]assim.      [D]

[D]Flores e[D5+]    [G]frutos, mon[A7]tanhas e mares,[D4]   [D]

[G]Sol, luz, estrel[D/F#]as brilhando[E4] no céu,[E]     [A]

[A/G]Tudo crias[D/F#]te na terra e nos ares,    [G]

[G#dim]Para louvar-te[D/A], Senhor, que [G/A]és fiel.           [D]

[D]Pleno pe[D5+]rdão[G] tu dás! Que[A7] segurança!    [D4]   [D]

[G]Cada moment[D/F#]o me guias, Senho[E4]r,      [E]     [A]

[A/G]E no porv[D/F#]ir , ó! Que doce esperança      [G]

[G#dim]Desfrutarei do[D/A] teu rico favo[G/A]r.        [D]$c$, tom = 'D', tom_revisar = false where categoria = 'Hinário' and titulo = '032 - O Deus fiel';
-- Hinário: 320 - Brilha no viver  (tom C, confiança alta)
update louvor.musicas set cifra = $c$Não somente [C]ao se fazer trabalho sin---gu---lar     [Em]    [Ebm]    [Dm]

É mister [G]agir com muito ardor;         [C]

Mas as coisas [C]mais humildes a executar            [F]

[C]Deves fazê-l[F]as com fe[F/G]rvor.      [C]

[C]Brilha no meio do teu viver[Dm],

[G]Brilha no meio do teu viver! [C]

[C]Pois talvez algum aflito [F]possas socorrer;

[C]Brilha no meio do[F] teu vive[F/G]r!         [C]

Oh! Talvez alg[C]uma vida possas con---for---tar    [Em]    [Ebm]      [Dm]

Com palavras[G] brandas de amor.            [C]

Ou, talvez, [C]algumas almas tristes alcançar            [F]

[C]Com a mensagem do [F]Senhor.  [F/G]         [C]

Por maior que[C] venha ser o teu esfor---ço a---qui, [Em]    [Ebm]        [Dm]

Por mais firme a[G] tua devoção,           [C]

Quantas almas [C]inda jazem ao redor de ti,           [F]

[C]Na mais total esc[F]uridã[F/G]o.      [C]$c$, tom = 'C', tom_revisar = false where categoria = 'Hinário' and titulo = '320 - Brilha no viver';
-- Hinário: 326 - Homens Presbiterianos  (tom E, confiança alta)
update louvor.musicas set cifra = $c$Homens presbite[E]rianos do Br[B]asil               [E]   [A/E]    [E]

Testemunha[C#m]s de Jesus,[F#m] o Salvador!        [B]

Levantemo-[E]nos, com fé e mui vigor, [E7]             [A]

Com mensagem[F#m] varonil!   [B]      [E]

O Senhor no[E]s manda a to[F#m]dos proc[B]lamar

O valor [E]do sangue [Fdim]que por nós verteu [F#m]         [B]

Lá na cruz [E]onde, bondoso, [E/D]padeceu             [A/C#]

Para a gl[F#m]ória nos[B] levar[E]!

Sim, lutemos [A]por Cristo Jesus,           [G#]     [C#m]

Aponta[F#m]ndo aos descrentes [B]ateus      [E]

O caminho repleto de luz,              [A]

Ó varões [F#m]santos, filhos [B]de Deus.      [E]

Homens presbite[E]rianos do Br[B]asil               [E]   [A/E]    [E]

Na oração [C#m]teremos peren[F#m]al poder!        [B]

E farem[E]os sempre a Bíblia resple[E7]nder         [A]

Nesta Pátr[F#m]ia senhor[B]il!   [E]

Com Jesus, [E]o nosso [F#m]grande e [B]bom país

Viverá em[E] paz, e, [Fdim]olhando o seu porvir[F#m],        [B]

Terá bênção[E] copiosa a [E/D]espargir,         [A/C#]

E o Brasi[F#m]l será [B]feliz! [E]

Homens presbite[E]rianos do Br[B]asil               [E]   [A/E]    [E]

Que integr[C#m]amos vasta Confed[F#m]eração,          [B]

Com valor [E]e piedosa vocação[E7]             [A]

Trabalhe[F#m]mos, um por [B]mil,      [E]

Na grandios[E]a obra [F#m]de Jesu[B]s, Senhor,

Poderosa,[E] forte, [Fdim]bela e triunfa[F#m]l,     [B]

Arvorand[E]o, com amor, pend[E/D]ão real,            [A/C#]

Exaltando[F#m]    seu [B]labor![E]$c$, tom = 'E', tom_revisar = false where categoria = 'Hinário' and titulo = '326 - Homens Presbiterianos';
-- Hinário: 352 - Leitura bendita  (tom C, confiança média)
update louvor.musicas set cifra = $c$[C]Enquanto, ó Salvador, teu Livro ler, [G]
De [C]auxílio necessito para ver  [D4]   [D]   [G]
[G7]Da mera letra[C], além, a   [G/B]ti, [Am]Senhor,  [G]
[C/E]E meditar[F] no teu excelso amor[G4].  [G]    [C]

[C]À beira-mar, Jesus, partiste [G]o pão,
[C]Alimentando a imensa multidão.       [D4]   [D]   [G]
[G7]Da vida o pão [C]és Tu ; po--des[G/B] ass[Am]im   [G]
[C/E]Satisfaze[F]r, Senhor, também  a mim[G4]. Amé[G]m.  [C]    [F/C]     [C]$c$, tom = 'C', tom_revisar = true where categoria = 'Hinário' and titulo = '352 - Leitura bendita';
insert into louvor.musicas (titulo, artista, tom, cifra, categoria, tom_revisar) select '352 - Leitura bendita', '', 'C', $c$[C]Enquanto, ó Salvador, teu Livro ler, [G]
De [C]auxílio necessito para ver  [D4]   [D]   [G]
[G7]Da mera letra[C], além, a   [G/B]ti, [Am]Senhor,  [G]
[C/E]E meditar[F] no teu excelso amor[G4].  [G]    [C]

[C]À beira-mar, Jesus, partiste [G]o pão,
[C]Alimentando a imensa multidão.       [D4]   [D]   [G]
[G7]Da vida o pão [C]és Tu ; po--des[G/B] ass[Am]im   [G]
[C/E]Satisfaze[F]r, Senhor, também  a mim[G4]. Amé[G]m.  [C]    [F/C]     [C]$c$, 'Hinário', true where not exists (select 1 from louvor.musicas where categoria = 'Hinário' and titulo = '352 - Leitura bendita');
-- Hinário: 373 - Ano Novo  (tom G, confiança alta)
update louvor.musicas set cifra = $c$[G]Rompe a aurora! Vai-se embora

[D/F#]Mais um ano [G]e outro vem!     [D]

[G]Não temamos: Prossigamos,

[G/B]Caminhan[C]do em todo o [D]bem.       [G]

[G]Ano findo nunca mais veremos!

[D]Ano novo hoje recebemos!     [G]

[C]Vê,[D/C] vê o[G/B] belo[G] dom que

[D]Deus nos dá.   [G]

[G]Raia o dia! Que alegria!

[D/F#]Novo [G]ano eis a sur[D]gir!

[G]Bem guiados e amparados,

[G/B]Cristo [C]vai nos co[D]nduzir.   [G]

[G]Os talentos, nos momentos

[D/F#]Deste [G]ano a co[D]meçar,

[G]Consagremos e usemos

[G/B]Para [C]Deus glori[D]ficar.[G]$c$, tom = 'G', tom_revisar = false where categoria = 'Hinário' and titulo = '373 - Ano Novo';
insert into louvor.musicas (titulo, artista, tom, cifra, categoria, tom_revisar) select '373 - Ano Novo', '', 'G', $c$[G]Rompe a aurora! Vai-se embora

[D/F#]Mais um ano [G]e outro vem!     [D]

[G]Não temamos: Prossigamos,

[G/B]Caminhan[C]do em todo o [D]bem.       [G]

[G]Ano findo nunca mais veremos!

[D]Ano novo hoje recebemos!     [G]

[C]Vê,[D/C] vê o[G/B] belo[G] dom que

[D]Deus nos dá.   [G]

[G]Raia o dia! Que alegria!

[D/F#]Novo [G]ano eis a sur[D]gir!

[G]Bem guiados e amparados,

[G/B]Cristo [C]vai nos co[D]nduzir.   [G]

[G]Os talentos, nos momentos

[D/F#]Deste [G]ano a co[D]meçar,

[G]Consagremos e usemos

[G/B]Para [C]Deus glori[D]ficar.[G]$c$, 'Hinário', false where not exists (select 1 from louvor.musicas where categoria = 'Hinário' and titulo = '373 - Ano Novo');
-- Hinário: 049 - Sempre vencendo  (tom A, confiança alta)
update louvor.musicas set cifra = $c$Sempre [A]vencendo, mui vitorioso,
Cristo Jesus, o[D] Sen[E]hor!     [A]
É Soberano, Ch[A]efe bendito,
Em tudo ele é ve[B4]ncedor!  [B]     [E]
Ei-lo supremo,[D] guian[C#/F]do,   [F#m]
Com[E/G#] seu imens[A]o poder!
[A/G]Todos ava[D/F#]nte, pois, crent[A/E]es,
Todos lutar e [D/E]vencer.    [A]

Não é dos fortes a[A] vitória,     [E]
Nem dos que correm mel[E7]hor.             [A]
[A/C#]Mas dos fié[D]is e sincero[A/E]s
Que seguem junto ao Se[D/E]nhor              [A]

Sempre [A]vencendo, mui vitorioso,
Cristo Jesus, o[D] Sen[E]hor!     [A]
Eis suas hoste[A]s inumeráveis,
Seu grande império e fu[B4]lgor;    [B]     [E]
Em seu governo de[D]monstr[C#/F]a     [F#m]
Cuidad[E/G#]o e amor sem ig[A]ual;
[A/G]Sempre nos ama[D/F#] e protege  [A/E]
Com seu poder [D/E]eternal    [A]

Não é dos fortes a[A] vitória,     [E]
Nem dos que correm mel[E7]hor.             [A]
[A/C#]Mas dos fié[D]is e sinceros   [A]
Que seguem junto ao Sen[D]hor  [E]          [A]

Sempre [A]vencendo, mui vitorioso,
Cristo Jesus, o[D] Sen[E]hor!     [A]
Reis e vassalo[A]s, servos e chefes
Querem também seu [B4]favor.      [B]     [E]
Senhor, desejo e [D]te imp[C#/F]loro  [F#m]
Que[E/G#] me permi[A]tas lutar
[A/G]Sempre ao teu[D/F#] lado, invencível[A/E],
Até meus dias [D/E]findar!     [A]

Não é dos fortes a[A] vitória,     [E]
Nem dos que correm mel[E7]hor.             [A]
[A/C#]Mas dos fié[D]is e sinceros   [A]
Que seguem junto ao Sen[D]hor  [E]          [A]$c$, tom = 'A', tom_revisar = false where categoria = 'Hinário' and titulo = '049 - Sempre vencendo';
-- Hinário: 061 - Ações de graça  (tom A, confiança alta)
update louvor.musicas set cifra = $c$Graças dou po[A]r esta vida,  [Bm7]Pelo bem que revel[E]ou            [A]

Graç[D]as dou pelo futuro  [E]E por tudo que [A]passou.

Pelas bênç[D]ãos derramadas,  Pelo [A]amor pela aflição,                    [E]

Pelas  graças[A/C#] reveladas, Gra[D]ças dou pelo perd[A/E]ão.    [E]         [A]

Graças pelo [A]azul celeste E [Bm7]por nuvens que há [E]também,                   [A]

Pela[D]s rosas do caminho  [E]E os espinhos qu[A]e elas têm.

Pelas noit[D]es desta vida,  Pela[A] estrela que brilhou,                [E]

Pela prece[A/C#] respondida [D]E a esperança que[A/E] falhou.[E]         [A]

Pela cruz e o[A] sofrimento, E,[Bm7] afinal, ressurre[E]ição,         [A]

Pelo[D] amor, que é sem med[E]ida,  Pela paz [A]no coração;

Pela lágr[D]ima vertida E o[A] consolo que é sem par,                    [E]

Pelo dom [A/C#]da eterna vida, Sem[D]pre graças hei de dar.[A/E]       [E]         [A]$c$, tom = 'A', tom_revisar = false where categoria = 'Hinário' and titulo = '061 - Ações de graça';
-- Hinário: 067 - Coração Quebrantado  (tom E, confiança alta)
update louvor.musicas set cifra = $c$[E]Sonda-m[A]e, ó[Am] Deus, [E]pois vês meu [B]coração!       [C#m]     [C#m/B]

[A]Pr[Am]ova-me, ó Pai[E], te [C#m]    [F#] peço em oração. [B]  [B5+]

[E]De [A]to--d[Am]o o ma[E]l liber[B]ta-me, Senhor, [C#m]     [C#m/B]

[A]A-[Am]-té da [E]transgressã[C#]o que ocul[F#m]----ta fo[B]r.[E]

[E]Vem me [A]la--[Am]---var [E]dos vis peca[B]dos meus,      [C#m]     [C#m/B]

[A]Co[Am]nforme pro[E]---me[C#m]---tes[F#]te, meu bom Deus,           [B]  [B5+]

[E]Faz[A]e-me [Am]ar--de[E]r e con[B]sumir de amor,     [C#m]     [C#m/B]

[A]Pois [Am]quero [E]te magni[C#]fica[F#m]r,     [B]Senhor[E].

[E]To--do[A] meu[Am]   ser[E] não conside[B]ro meu;      [C#m]     [C#m/B]

[A]Qu[Am]ero gast[E]á-l[C#m]o     [F#]   no serviço teu[B]. [B5+]

[E]Minha[A]s pai[Am]---xõe[E]s Tu podes do[B]minar,         [C#m]     [C#m/B]

[A]Pois[Am] Tu, Senho[E]r, vie[C#]ste em mim [F#m]morar. [B]  [E]

[E]Lá do [A]al---[Am]to   céu[E] o aviv[B]amento vem,    [C#m]     [C#m/B]

[A]E [Am]que com[E]e----[C#m]ce    [F#]em mim seguindo além.       [B]  [B5+]

[E]O [A]teu [Am]po----[E]der, as bên[B]çãos, teu favor    [C#m]     [C#m/B]

[A]Conc[Am]ede aos que [E]são teus, ó[C#] Pai de [F#m]amor.    [B]  [E]

[A/E]Amém[E]$c$, tom = 'E', tom_revisar = false where categoria = 'Hinário' and titulo = '067 - Coração Quebrantado';
-- Hinário: 071 - Perdão  (tom Em, confiança alta)
update louvor.musicas set cifra = $c$[Em]       Sim, sofrimento te[D] causei, ó Deus!   [C]         [B]
[Em]       E ao meu exemplo o[D] fraco tropeçou,         [C]         [B]
[Em]       E eu não andei nos [D]bons caminhos[C] teus:                   [Am]
       Perdão,[B] Senhor!      [C]

[Em]       Sim, vão e fútil [D]foi o meu falar,[C]       [B]
[Em]       E amor ao meu irmã[D]o não demonstrei;        [C]              [B]
[Em]       Ao sofredor[D] eu não quis [C]ajudar:           [Am]
       Perdão,[B] Senhor!      [C]

[Em]       Sim, negligente[D] foi o meu viver,  [C]         [B]
[Em]       Sem me dispor a pe[D]lejar por ti,   [C]          [B]
[Em]       E firme em teu trab[D]alho eu [C]não quis ser:                   [Am]
       Perdão,[B] Senhor!      [C]

[Em]       Escuta, ó Deus, [D]a minha oração         [C]       [B]
[Em]       E vem livrar[D]-me do pecado vil.    [C]         [B]
[Em]       Renova este[D] pobre [C]coração!          [Am]
       Amém, [B]Senhor!        [E]$c$, tom = 'Em', tom_revisar = false where categoria = 'Hinário' and titulo = '071 - Perdão';
-- Hinário: 086 - Espírito do Eterno Deus  (tom D, confiança alta)
update louvor.musicas set cifra = $c$Espír[D]ito do Eter---n[Em7]o    [D/F#]Deus,      [G]
[A4]O---p[A]era em nós.    [D]
Espír[D]ito do Eter---n[Em7]o    [D/F#]Deus,      [G]
[A4]O---p[A]era em nós.    [D]

Quebranta[G]-nos, consola-nos,       [D]       [Bm7]
Transforma[E/G#]-nos, transborda-nos!     [A]
Espír[D]ito do Eter---n[Em7]o    [D/F#]Deus,      [G]
[A4]O---p[A]era em nós. Amé[D]m   [G/D]     [D]$c$, tom = 'D', tom_revisar = false where categoria = 'Hinário' and titulo = '086 - Espírito do Eterno Deus';
-- Hinário: 088 - Amor Perene  (tom A, confiança alta)
update louvor.musicas set cifra = $c$Amavas[A]-me, Sen[D]hor,   [A/C#]ainda [Bm]cintilan[E]te       [A]
Não irr[A]ompera a[D] luz ao [A/C#]mando [B/D#]Criador!      [E]
E nem[A/C#] o ardente sol, ro[D]mpendo[Bm7] no levante,        [E4]   [E]
Troux[A/C#]era à terra e ao mar a fo[D]rça fe[Bm7]cundante,       [E4]   [E]
Meu Deus, [A]que amor!       [D]
Meu Deus, [E4]que eterno amor[E]!           [A]

Amavas[A]-me, Sen[D]hor, tam[A/C#]bém quando, [Bm]imolado,       [E]      [A]
Por mim[A] sofreu [D]na cruz [A/C#]o meigo Sa[B/D#]lvador,         [E]
O [A/C#]Santo de Israel, o [D]teu [Bm7]Cordeiro amado,     [E4]   [E]
Levan[A/C#]do sobre si a [D]culpa[Bm7] do pecado.     [E4]   [E]
Meu Deus, [A]que amor!       [D]
Meu Deus, [E4]que antigo amor[E]!           [A]

Amavas[A]-me, Sen[D]hor, qua[A/C#]ndo atingiu me[Bm]u peito[E]           [A]
O Espír[A]ito [D]de luz,[A/C#] o meu[B/D#] Consolador.  [E]
E co[A/C#]m tesouros mil, de[D] teu fa[Bm7]vor perfeito,     [E4]   [E]
Trouxe [A/C#]à minha alma a fé em que ho[D]je me dele[Bm7]ito.            [E4]   [E]
Meu Deus, [A]que amor!       [D]
Meu Deus, [E4]que antigo amor[E]!           [A]

E semp[A]re me am[D]arás, po[A/C#]rque jama[Bm]is infern[E]o        [A]
Ou mund[A]o poderã[D]o ao [A/C#]teu que[B/D#]rer se opor,       [E]
Ao te[A/C#]u decreto, ó Deus, [D]ao teu dec[Bm7]reto eterno,      [E4]   [E]
Ao te[A/C#]u amor, ó Pai, ao[D] teu amo[Bm7]r superno.     [E4]   [E]
Meu Deus, [A]que amor!       [D]
És sempre e[E4] todo am[E]or! Amém.       [D/A]     [A]$c$, tom = 'A', tom_revisar = false where categoria = 'Hinário' and titulo = '088 - Amor Perene';
