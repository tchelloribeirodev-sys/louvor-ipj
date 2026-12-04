-- Cifras importadas dos .docx (Cânticos e Hinário).
-- Rode no SQL Editor do Supabase. Pode rodar mais de uma vez.
-- Atualiza a cifra e o tom das músicas que já existem (pelo título) e cria as que não existirem.
-- tom_revisar = true marca as músicas em que o tom estimado merece conferência (confiança média/baixa).
alter table louvor.musicas add column if not exists tom_revisar boolean not null default false;
notify pgrst, 'reload schema';

-- Cânticos: A alegria  (tom G, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica forte]
[Intro]
[G]   [G7]   [C]   [Cm/Eb]   [G]  [Em]    [Am]  [D]   [G]  [C]   [G]

[G]A Alegria está no Coração,
de quem [C]já conhece a Jesus.          [G]
[G]A Verdadeira Paz só [Em]tem aquele
que já[A7] conhece a JESUS.        [D]

[G]O Sentimento mais Precioso,  [G7]
que vêm [C]de nosso Senhor...     [Cm/Eb]
É o Amor  [G]que[Em] só tem quem[Am] já conhece a JESUS.  [D]               [G]         [C]   [G]   [D]

[Somente teclado]
[G]A Alegria está no Coração,
de quem [C]já conhece a Jesus.          [G]

[Todos os instrumentos]
[G]A Verdadeira Paz só [Em]tem aquele
que já[A7] conhece a JESUS.        [D]

[G]O Sentimento mais Precioso,  [G7]
que vêm [C]de nosso Senhor...     [Cm/Eb]
É o Amor  [G]que [Em]só tem quem [Am]já conhece a JESUS.   [D]               [G]         [C]   [G]   [D]

[G]Aleluia
[C]Aleluia [G]
[G]Alelui[Em]a
[A7]Alelui[D]a

[G]O Sentimento mais Precioso,  [G7]
que vêm [C]de nosso Senhor...     [Cm/Eb]
É o Amor  [G]que [Em]só tem quem [Am]já conhece a JESUS.   [D]               [G]         [C]   [G]   [D]

Posso[G] Pisar numa Tropa e Saltar as [G7]Muralhas
Alelu[C]ia, Aleluia![G]

Posso Pisar nu[G]ma Tropa e Saltar as Muralhas  [G7]
Alel[C]uia, Alelu[G]ia!

[G]Cristo é a Rocha da minha Salv[G7]ação,
com Ele [C]não há mais Condenação. [Cm]
Posso Pisar num[G]a Tropa e Sal[Em]tar as Muralha[Am]s           [D]
Alelu[C]ia, Alelui[G]a!

[G]Aleluia
[C]Aleluia [G]
[G]Alelui[Em]a
[A7]Alelui[D]a

[G]O Sentimento mais Precioso,  [G7]
que vêm [C]de nosso Senhor...     [Cm/Eb]
É o Amor  [G]que [Em]só tem quem [Am]já conhece a JESUS.   [D]               [G]         [C]   [G]   [D]

É o Amor  [G]que [Em]só tem quem [Am]já conhece a JESUS.   [D]               [G]         [C]   [G]   [D]

É o Amor  [G]que [Em]só tem quem [Am]já conhece a JESUS.   [D]               [G]         [C]   [G]$c$, tom = 'G', tom_revisar = false where categoria = 'Cânticos' and titulo = 'A alegria';
-- Cânticos: A Luz do Teu Rosto  (tom G, confiança alta)
update louvor.musicas set cifra = $c$[Intro]
[G]   [C/G]   [G]   [C/G]   [G]   [C/G]   [G]  [D/F#]     [C/E]

A luz [G]do teu rosto resplan[C/G]deceu sobre mim           [G]      [C/G]

[Em9]         Tua graça como um rio transb[C9]ordou             [G]

[D]         Fui atra[C9]ído pelo teu imenso amor            [D]

[Em9]        Teu preci[D/F#]oso sangue me puri[C9]ficou        [D]

Enchest[G]e minha vida, meu coração de [C/G]alegria            [G]       [C/G]

[Em9]       Tua presença é real dent[C9]ro de mim            [G]

[D]       Tua palavr[C9]a ilumina o meu caminho            [D]

[Em9]      Sou gu[D/F#]iado pelo teu[C9] espirito   [D]

E eu vou,[G] a cada dia te [D/F#]buscar        [Em7]

Se estou andando vo[C9]u correr             [Em7]

Se eu correr [D/F#]quero voar     [C9]

E eu vou,[G] a cada dia me ac[D/F#]hegar          [Em7]

Pra te encontrar ama[C9]do meu           [Em7]

Nas asas do espírito eu [D/F#]vou...       [C9]

cada vez mais [D]alto...

Interlúdio
  [Em7]   [C9]  [Em7]   [D/F#]   [Em9]    [C9]   [D9] [G/B]    [C9]

Enchest[G]e minha vida, meu coração de [C/G]alegria            [G]       [C/G]

[Em9]       Tua presença é real dent[C9]ro de mim            [G]

[D]       Tua palavr[C9]a ilumina o meu caminho            [D]

[Em9]      Sou gu[D/F#]iado pelo teu[C9] espirito   [D]

E eu vou,[G] a cada dia te [D/F#]buscar        [Em7]

Se estou andando vo[C9]u correr             [Em7]

Se eu correr [D/F#]quero voar     [C9]

E eu vou,[G] a cada dia me ac[D/F#]hegar          [Em7]

Pra te encontrar ama[C9]do meu           [Em7]

Nas asas do espírito eu [D/F#]vou...       [C9]

cada vez mais alto...       [D]

  Em7  | D/F# | C9 | Em7 | Em7 G/B |  C9  |  C9  D | Em |  Em  C |  D  (Modulação)

E eu vou,[A] a cada dia te [E/G#]buscar        [F#m7]

Se estou andando vo[D9]u correr             [F#m7]

Se eu correr [E/G#]quero voar     [D9]

E eu vou,[A] a cada dia me ac[E/G#]hegar          [F#m7]

Pra te encontrar ama[D9]do meu           [F#m7]

Nas asas do espírito eu [E/G#]vou…

    [G] [G7+]   [G] [G7+]   [G] [G7+]   [G] [G7+]    [G]  [A]$c$, tom = 'G', tom_revisar = false where categoria = 'Cânticos' and titulo = 'A Luz do Teu Rosto';
-- Cânticos: Abra os olhos do meu coração  (tom E, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica forte]
[Intro (2x)]
[E]   [B4/D#]   [C#m7]   [A9]   [E]   [B]

[E]Abra os olhos do meu coração
[B4/D#]Abra os olhos do meu coração
Quero Te [C#m7]ver,      [A9] quero Te ver[E] Senhor

[E]Abra os olhos do meu coração
[B4/D#]Abra os olhos do meu coração
Quero Te [C#m7]ver,      [A9] quero Te ver[E] Senhor

Exalta[B9]do e bem alto, [C#m]brilhando [A9]a luz da tua glória           [B4]
Derram[B]e teu amor e poder,      [C#m7]
pois Tu [F#m7]és Santo[G#m7],      Sa[A9]n   to, [B4]     Santo

[E]Santo, Santo, Santo, Santo, Santo[B4/D#], Santo
[C#m7]Santo, Santo, Sant[A9]o, quero Te ver         [E]

[E]Santo, Santo, Santo, Santo, Santo[B4/D#], Santo
[C#m7]Santo, Santo, Sant[A9]o, quero Te ver         [E]          [B]
[→ Intro]

[E]Abra os olhos do meu coração
[B4/D#]Abra os olhos do meu coração
Quero Te [C#m7]ver,      [A9] quero Te ver[E] Senhor

[E]Abra os olhos do meu coração
[B4/D#]Abra os olhos do meu coração
Quero Te [C#m7]ver,      [A9] quero Te ver[E] Senhor
Exalta[B9]do e bem alto, [C#m]brilhando [A9]a luz da tua glória           [B4]
Derram[B]e teu amor e poder,      [C#m7]
pois Tu [F#m7]és Santo[G#m7],      Sa[A9]n   to, [B4]     Santo

Exalta[B9]do e bem alto, [C#m]brilhando [A9]a luz da tua glória           [B4]
Derram[B]e teu amor e poder,      [C#m7]
pois Tu [F#m7]és Santo[G#m7],      Sa[A9]n   to, [B4]     Santo

[E]Santo, Santo, Santo, Santo, Santo[B4/D#], Santo
[C#m7]Santo, Santo, Sant[A9]o, quero Te ver         [E]

[E]Santo, Santo, Santo, Santo, Santo[B4/D#], Santo
[C#m7]Santo, Santo, Sant[A9]o, quero Te ver         [E]          [B]
[→ Intro]

Quero Te ver, quer[E]o Te ver           [B4/D#]
Eu quero Te tocar, eu [C#m7]quero Te abraçar               [A9]
Quero te ver  [F#m7]      [B4]

Quero Te ver, quer[E]o Te ver           [B4/D#]
Eu quero Te tocar, eu [C#m7]quero Te abraçar               [A9]
Quero te ver  [F#m7]      [B4]

Quero [E]te ver$c$, tom = 'E', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Abra os olhos do meu coração';
-- Cânticos: Aclame ao Senhor  (tom A, confiança alta)
update louvor.musicas set cifra = $c$[Somente teclado]
[Intro]
[A]     [D]     [A]     [D]

[A9]Meu Jesus,    Sal[E]vador Outro igual [F#m7]não há  [E]            [D]
Todos os dias  [A/C#]quero [D]louvar     [A/E]
As ma[D/F#]ravilhas de te[G]u [D/F#]amor  [Esus]       [E]

[Todos os instrumentos – dinâmica baixa]
[A9]Consolo, abri[E]go Força [F#m7]e refúgio é[E] o Senhor          [D]
Com todo o meu ser         [A/C#]
Com tudo[D] o que sou       [A/E]
[D/F#]Sempre te ado - [G]ra - [D/F#]  rei[Esus]       [E]

Acl[A9]ame ao Senhor to[F#m7]da a Terra e ca[D]ntemos         [Esus]       [E]
Pode[A9]r, majestade e[F#m7] louvores [D]ao Rei       [Esus]       [E]
Montan[F#m7]has se prost[F#m7/E]rem e rujam[D7+] os mares
Ao [E]som de teu[D/F#] nome  [E/G#]

Al[A9]egre te lo[F#m7]uvo por teu[D]s grandes feitos    [Esus]       [E]
Firma[A9]do estarei, [F#m7]sempre te amare[D]i       [Esus]       [E]
[F#m7]Incompar[F#m7/E]áveis são tuas[D7+] promessas[D/E] prá mim            [A9]       [D]

[Todos os instrumentos – dinâmica forte]
[A9]Meu Jesus,    Sal[E]vador Outro igual [F#m7]não há  [E]            [D]
Todos os dias  [A/C#]quero [D]louvar     [A/E]
As ma[D/F#]ravilhas de te[G]u [D/F#]amor  [Esus]       [E]

[A9]Consolo, abri[E]go Força [F#m7]e refúgio é[E] o Senhor          [D]
Com todo o meu ser         [A/C#]
Com tudo[D] o que sou       [A/E]
[D/F#]Sempre te ado - [G]ra - [D/F#]  rei[Esus]       [E]

[A9]Aclame ao Senhor[F#m7] toda a Terra e[D] cantemos      [Esus]       [E]
Pode[A9]r, majestade e[F#m7] louvores [D]ao Rei       [Esus]       [E]
Montan[F#m7]has se prost[F#m7/E]rem e rujam[D7+] os mares
Ao [E]som de teu[D/F#] nome  [E/G#]

Al[A9]egre te lo[F#m7]uvo por teu[D]s grandes feitos    [Esus]       [E]
Firma[A9]do estarei, [F#m7]sempre te amare[D]i       [Esus]       [E]
[F#m7]Incompar[F#m7/E]áveis são tuas[D7+] promessas

[A9]Aclame ao Senhor[F#m7] toda a Terra e[D] cantemos      [Esus]       [E]
Pode[A9]r, majestade e[F#m7] louvores [D]ao Rei       [Esus]       [E]
Montan[F#m7]has se prost[F#m7/E]rem e rujam[D7+] os mares
Ao [E]som de teu[D/F#] nome  [E/G#]

Al[A9]egre te lo[F#m7]uvo por teu[D]s grandes feitos    [Esus]       [E]
Firma[A9]do estarei, [F#m7]sempre te amare[D]i       [Esus]       [E]
[F#m7]Incompar[F#m7/E]áveis são tuas[D7+] promessas
[F#m7]Incompar[F#m7/E]áveis são tuas[D7+] promessas
[F#m7]Incompar[F#m7/E]áveis são tuas[D7+] promessas[D/E] prá mim            [D/A]        [A]$c$, tom = 'A', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Aclame ao Senhor';
-- Cânticos: Adorador  (tom G, confiança alta)
update louvor.musicas set cifra = $c$[Somente teclado e violão]
[Introdução]
[C]      [G/B]   [Am7]  [D7/F#]     [Em] [G/D]     [C]    [G/B]    [Am7]  [D7/F#]      [G]      [G]

[G]Declarar o meu am[G7+]or  a Ti       [G7]      [C/G]     [Cm6/G]
[G]Chamar-te “MEU SEN[B9b7]HOR!”   [Em]
Ser feli[E7/G#]z por Te adorar  [Am]
[Am/G]Meu vi [D7/F#] ver, ser[D/C] um com o Pai[G/B]             [C]
Adorador, [G/B]que canta um
[Am7]Grande[F#dim]          [Em] amo[G/D]r         [C]
Adorador, [G/B]que canta um    gran  - de     [Am7]amor    [D7/F#]           [G]

[Todos os instrumentos – dinâmica suave]
De[G]clarar o meu amor[G7+]  a Ti         [G7]      [C/G]     [Cm6/G]
[G]Chamar-te “MEU SEN[B9b7]HOR!”   [Em]
Ser feli[E7/G#]z por Te adorar  [Am]
[Am/G]Meu vi [D7/F#] ver, ser[D/C] um com o Pai[G/B]             [C]
Adorador, [G/B]que canta um
[Am7]Grande[F#dim]          [Em] amo[G/D]r         [C]
Adorador, [G/B]que canta um    gran  - de     [Am7]amor    [D7/F#]           [G]

[Todos os instrumentos – dinâmica forte]
[C]Ao mundo, com [D]vozes de louvor   [Esus]      [E/G#]
[Am7]Vou [D/F#]falar, Jesus Te a [Gsus]       [G/B] mo!
[C]Pra sempre, com [D]os anjos cantarei     [Esus]      [E/G#]
[Am7]Bendito,  [Dsus]Cristo,
[C/E]Rei dos reis            [Bm/D]       [Am7]      [Dsus]     [Eb]    [D]

[Todos os instrumentos – dinâmica suave]
[G]Hoje a busca não exis[G7+]te mais      [G7]     [C/G]     [Cm6/G]
[G]O motivo do Lo[B9b7]u  vor ache[Em]i
Fel[E7/G#]iz por Te adorar [Am]
[Am/G]Meu vi[D7/F#]ver, ser[D/C]  um com o [G/B]Pai     [C]
Adorado[G/B]r, que canta um
[Am7]Gran[F#dim]  - de       [Em] amo[G/D]r        [C]
Adorado[G/B]r, que canta um  gran  - de    [Am7]amor   [D7/F#]          [G]

[Todos os instrumentos – dinâmica forte]
[C]Ao mundo, com vo[D]zes de Lou vor   [Esus]       [E/G#]
[Am7]Vou [D/F#]falar, Jesus Te amo![Gsus]       [G/B]
[C]Pra sempre, com [D]os anjos cantarei      [Esus]      [E/G#]
[Am7]Bendito,  [Dsus]Cristo[D],     [C/G]Rei dos reis[G]

[C]Ao mundo, com [D]vozes de Lou vor  [Esus]       [E/G#]
[Am7]Vou fal[D/F#]ar, Jesus Te amo!  [Gsus]       [G/B]
[C]Pra sempre, com [D]os anjos cantarei      [Esus]      [E/G#]
[Am7]Bendito,  [Dsus]Cristo[D],     [C/G]Rei dos reis[G]

[C]Adorador, [G/B]que canta um
[Am7]Grande[F#dim]          [Em] amo[G/D]r         [C]
Adorador, [G/B]que canta um    gran  - de     [Am7]amor    [D7/F#]           [G]$c$, tom = 'G', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Adorador';
-- Cânticos: Agradeço (Baruk)  (tom A, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos - dinâmica média]
[Intro]
[A] [Bm] [A/C#] [D]
        [A] [Bm] [A/C#] [D] [G6]

[A]  [Bm] O [A/C#]que fazer
Por todo o[D] bem que já nos foi dado
E a gr[A/C#]aça que nos tem alcançado?
[Bm]     Bem sei, [D/E]não mereci

[A]O [Bm]que[A/C#] escolher
Viver [D]ou reclamar insistente?
O ho[A/C#]je é um novo presente
Vou reconhecer         [B7]
Tão gra[D/E]nde am[F#m]or  [E/G#]     [A]  [D]
Seu grande favo[F#m]r   [E/G#]     [A]  [D]

[A]Agradeço pela vida       [Em]
Pelo Sol que a cada novo [G]dia brilha         [Bm]   [A]
[A]Pela mesa, o partir do pão[Em]
A[G] comunhão, Eu agr[Bm7]adeço, agradeço [A]
[→ Intro]

[A]  [Bm] O [A/C#]que fazer
Por todo o[D] bem que já nos foi dado
E a gr[A/C#]aça que nos tem alcançado?
[Bm]     Bem sei, [D/E]não mereci

[A]O [Bm]que[A/C#] escolher
Viver [D]ou reclamar insistente?
O ho[A/C#]je é um novo presente

Vou reconhecer         [B7]
Tão gra[D/E]nde am[F#m]or  [E/G#]     [A]  [D]
Seu grande favo[F#m]r   [E/G#]     [A]  [D]
[A]Agradeço pela vida       [Em]
Pelo Sol que a cada novo [G]dia brilha         [Bm]   [A]
[A]Pela mesa, o partir do pão[Em]
A[G] comunhão, Eu agr[Bm7]adeço           [A]

[D]   Pelo dia tão [A/C#]lindo que o Senhor fez                [B7]       [E]
Eu agradeço    [D]
Pelo céu estrelado[A/C#] que nos traz paz                  [B7]      [E]
Eu agradeço    [D]
Pela mão que se estende pra [A/C#]fazer o bem                     [B7]        [E]
Eu agradeço    [D]
E por todo o bem [A/C#]que o Senhor faz                     [B7]
[D/E]Só ele faz

[Somente violão]
[A]Agradeço pela vida       [Em]
Pelo Sol que a cada novo [G]dia brilha         [Bm]   [A]
[A]Pela mesa, o partir do pão[Em]
A[G] comunhão, Eu agr[Bm7]adeço           [A]

[Todos os instrumentos - dinâmica forte]
[A]Agradeço pela vida       [Em]
Pelo Sol que a cada novo [G]dia brilha         [Bm]   [A]
[A]Pela mesa, o partir do pão[Em]
A[G] comunhão, Eu agr[Bm7]adeço, agradeço [A]                [A]$c$, tom = 'A', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Agradeço (Baruk)';
-- Cânticos: Ajuntamento  (tom C, confiança média)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica forte]
[Intro (2x)]
[Am(3)] [G]   [F(3)] [C/E]   [Dm]    [F/G]

[Todos os instrumentos – dinâmica média]
[C]Vem e sopra sobre nó[C/E]s teu sopro,         [F]
[Dm]Reunidos ne[Dm/C]sse ajuntamento,[F/G]     [G]     [G/B]
[C]Honra e santifica [C/E]este momento,         [G/F]      [F]
[Dm]Com a tua igreja que é teu povo.        [F/G]           [G7]

[C]Faz teu rio de paz co[C/E]rrer no meio,       [F]         [C/E]
[Dm]Destes que por fé [Dm/C]vem bendizer-te,  [F/G]     [G]     [G/B]
[C]E a uma voz [C/E]oferecer-te,[G/F]       [F]      [C/E]
[Dm]Seus louvores, súplic[Dm/C]as e anseios.  [F/G]     [G7]

[Todos os instrumentos – dinâmica forte]
[F]Tu és o Senhor [F/G]de toda glória,        [F/C]    [C]     [C/E]
[F]Hoje, sempre e como fost[F/G]e outro ra.       [F/C]     [C]     [C/E]
[F]No correr da história [G/F]revelando seu[E/G#] amor,     [Am]
[Ab]Deus, Bendito, Rei e Salvador!          [G7]
[F]Deus, Bendito, Rei e Salv[G4(7)]ador! [G7]
[→ Intro]

[Todos os instrumentos – dinâmica média]
[C]Vem e sopra sobre nó[C/E]s teu sopro,         [F]
[Dm]Reunidos ne[Dm/C]sse ajuntamento,[F/G]     [G]     [G/B]
[C]Honra e santifica [C/E]este momento,         [G/F]      [F]
[Dm]Com a tua igreja que é teu povo.        [F/G]           [G7]

[C]Faz teu rio de paz co[C/E]rrer no meio,       [F]         [C/E]
[Dm]Destes que por fé [Dm/C]vem bendizer-te,  [F/G]     [G]     [G/B]
[C]E a uma voz [C/E]oferecer-te,[G/F]       [F]      [C/E]
[Dm]Seus louvores, súplic[Dm/C]as e anseios.  [F/G]     [G7]

[Todos os instrumentos – dinâmica forte]
[F]Tu és o Senhor [F/G]de toda glória,       [F/C]    [C]     [C/E]
[F]Hoje, sempre e como fost[F/G]e outro ra.       [F/C]     [C]     [C/E]
[F]No correr da história [G/F]revelando seu[E/G#] amor,     [Am]
[Ab]Deus, Bendito, Rei e Salvador!          [G7]
[F]Deus, Bendito, Rei e Salv[G4(7)]ador! [G7]        [C]

[Somente teclado]
[F]Tu és o Senhor [F/G]de toda glória,        [F/C]    [C]     [C/E]
[F]Hoje, sempre e como fost[F/G]e outro ra.       [F/C]     [C]     [C/E]

[Todos os instrumentos – dinâmica forte]
[F]No correr da história [G/F]revelando seu[E/G#] amor,     [Am]
[Ab]Deus, Bendito, Rei e Salvador!          [G7]
[F]Deus, Bendito, Rei e Salv[G4(7)]ador! [G7]
[→ Intro]$c$, tom = 'C', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Ajuntamento';
-- Cânticos: Alegria transbordante  (tom F, confiança alta)
update louvor.musicas set cifra = $c$[Toda a banda]
[Intro]
[F]     [F]     [C/F]  [Bb/F]     [Bb/F]

[F]    Eu transbordo de alegria    [C/F]    [Bb/F]pois Je[F]sus me respondeu             [C/F]         [Bb/F]
Seu nome[Gm] me trouxe salvação         [C4]     [C9]
Seu puro[Gm] amor me envolveu       [C4]     [C9]
[F]   Apagou o meu pecado[C/F]        [Bb/F]e me [F]trouxe para a luz             [C/F]         [Bb/F]
Com graç[Gm]a e misericórdia me res[C4]gato[C9]u e me [Bb/D]salvou           [C4]      [C9]

Minha alma [F]glorifica a Deu[D#/F]s meu ser [Bb]se alegra nele   [F]   [D#/F]            [Bb]
Pois el[Gm]e dá força ao fraco e fa[C4]z gr[C9]andes[Gm] coisas por mim         [C4]           [C9]
Cantarei, lo[F]uva[D#/F]rei pra sempr[Bb]e
Ele é gr[Gm]ande e santo é [C]seu nome                 [F]    [C/F]     [Bb/F]

[F]Erguerei minha cabeça   [C/F]      [Bb/F]       [F]
Mesmo em meio à provações             [C/F]     [Bb/F]
Gm                                C4  C9  Bb/D                       C4     C9 Mesmo que eu não o ve-ja,   sei que Jesus comigo está

Minha alma [F]glorifica a Deu[D#/F]s meu ser [Bb]se alegra nele   [F]   [D#/F]            [Bb]
Pois el[Gm]e dá força ao fraco e fa[C4]z gr[C9]andes[Gm] coisas por mim         [C4]           [C9]
Cantarei, lo[F]uva[D#/F]rei pra sempr[Bb]e
Ele é gr[Gm]ande e santo é [C]seu nome                 [F]    [C/F]     [Bb/F]
[Interlúdio]
   [Bb]     [Bb]     [C]     [C]    [Gm]     [Dm7]    [C4]     [C]
[Teclado e cordas suave, e bateria marcando no bumbo]
Gm                                C4  C9  Bb/D                       C4     C9 Mesmo que eu não o ve-ja,   sei que Jesus comigo está

Minha alma [F]glorifica a Deu[D#/F]s meu ser [Bb]se alegra nele   [F]   [D#/F]            [Bb]
Pois el[Gm]e dá força ao fraco     [C4]    [C9]

[Todos os instrumentos crescendo]
[Gm]faz grandes coisas por [C4]mim         [C9]

[D#/F]Cantarei, lou[Bb]varei pra sempre
Ele é gr[Gm]ande, grande    [C]
Ele é gr[Gm]ande, grande    [C]
Ele é gr[Gm]ande e santo é [C]seu nome
[→ Final]

[Final]
   [F]     [F]     [C/F]  [Bb/F]     [Bb/F]      [F]     [F]     [C/F]  [Bb/F]     [Bb/F]    [F]$c$, tom = 'F', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Alegria transbordante';
-- Cânticos: Aleluia, Hosana  (tom E, confiança alta)
update louvor.musicas set cifra = $c$[INTRO]
[E] [B/E]  [A/E]  [B/E]

[E]Glória, majestade, honra, força[B/E] e poder
Sejam dados[A/E] a jesus, soberano rei dos re[D7(13)]is
Na cru[E]z venceu a morte
 e o pecado[B/E] destruiu
Com seu sangue [A/E]nos comprou
Nossa dívida [D(13)]pagou

[E]Glória, majestade, honra, força[B/E] e poder
Sejam dados[A/E] a jesus, soberano rei dos re[D7(13)]is
Na cru[E]z venceu a morte
 e o pecado[B/E] destruiu
Com seu sangue [A/E]nos comprou
Nossa dívida [D(13)]pagou

Alelui[G#m7]a, ho[C#m7]sana, glórias ao[G#m7]        co[C#m7]rdeiro
Nos te adora[D]mos[A/C#] e a ti cele  bra[F#m]mos   [A/B]
[B/A]Com açõ[G#m7]es de graças [C#m7]honras e ale     [G#m7] gria [A7+]
Pois convém lo[F#m]uvarte oh [A/B]Senhor         [A]            [E/G#]
Pois convém [F#m]louvarte oh [A/B]senhor           [E]           [B/E]     [A/E]

[E]Glória, majestade, honra, força[B/E] e poder
Sejam dados[A/E] a jesus, soberano rei dos re[D7(13)]is
Na cru[E]z venceu a morte
 e o pecado[B/E] destruiu
Com seu sangue [A/E]nos comprou

Nossa dívida [D(13)]pagou

Alelui[G#m7]a, ho[C#m7]sana, glórias ao[G#m7]        co[C#m7]rdeiro
Nos te adora[D]mos[A/C#] e a ti cele  bra[F#m]mos   [A/B]
[B/A]Com açõ[G#m7]es de graças [C#m7]honras e ale     [G#m7] gria [A7+]
Pois convém lo[F#m]uvarte oh [A/B]Senhor         [A]            [E/G#]
Pois convém [F#m]louvarte oh [A/B]senhor           [E]

[C#m7]Das trevas tr[B/D#]ouxe-nos pra [E]tua luz    [F#/A#]
[F#m]Para conti[G#m7]go re[C#m]inar
[F#m]Livre [G#m7]acesso nós temo[C#m]s ao pai     [F#/A#]
Por teu sangu[F#m]e oh jesus     [A/B]         [Bb/C]

[Am]  [Dm]  [Am]  [Dm]  [Eb]  [Bb/D]  [Gm]  [Bb/C]
[Am]  [Dm]  [Am]  [Dm]          [Gm]    [F/A]  [Bb/C]

Alelu[Am]ia, hosa[Dm]na, glórias ao cor[Am]deiro [Dm]

Nos te ado [Eb]  ramo[Bb/D]s e a ti cele    [Gm] bramo[Bb/C]s
[C/Bb]Com açõ[Am]es de graç[Dm]as honras e ale  gria  [Am]     [Dm]
Pois convém louvar[Gm]te         [Bb/C]
Alelu[Am]ia, hosa[Dm]na, glórias ao cor[Am]deiro  [Dm]
Nos te ador[Eb]amos e[Bb/D] a ti celebram[Gm]os   [Bb/C]
[C/Bb]Com açõ[Am]es de graç[Dm]as honras e ale  gria  [Am]   [Dm]
Pois convém [Gm]louvarte [Bb/C]oh senhor         [Gm]         [F/A]
Pois convém lou[Bb]varte oh [Bb/C]senhor        [Gm]          [F/A]
Pois convém [Bb]louvarte oh [Bb/C]senhor       [Gm]          [F/A]
Pois convém lo[Bb]uvarte oh [Bb/C]senhor               [Bb]    [Bb/C]      [F]$c$, tom = 'E', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Aleluia, Hosana';
-- Cânticos: Alfa e Ômega (Não há outro como Tu)  (tom A, confiança baixa)
update louvor.musicas set cifra = $c$[Somente teclado e violão]
[Intro]
[A]   [A11+]  [A]  [A6]
              [E/G#]  [E7M/G#]  [E/G#]  [E9/G#]

Não há [A]outr[A11+]o    [A]como[A6]
[E/G#]Tu    [E7+/G#]        [E/G#]      [E9/G#]
Sob[A]era[A11+]no    [A]e
[A6]Fiel[E/G#]      [E7+/G#]        [E/G#]

[E9/G#]Não há [A]outro   [A11+] como [A]    [C#m] Tu
Reina [A]sobr[A11+]e a   [A]terr[A6]a e [B4]céu  [B]

És o[E9] Alfa e Ômega Início e fim
És o [B6/D#]ar que eu respiro Tudo pra mim
Tu [A5]  és Jesus, Tu és Je[F#m]sus      [B]
[→ Intro]

[Todos os instrumentos – dinâmica suave]
Não há [A]outr[A11+]o    [A]como[A6]
[E/G#]Tu    [E7+/G#]        [E/G#]      [E9/G#]
Sob[A]era[A11+]no    [A]e
[A6]Fiel[E/G#]      [E7+/G#]        [E/G#]
[E9/G#]Não há [A]outro   [A11+] como [A]    [C#m] Tu
Reina [A]sobr[A11+]e a   [A]terr[A6]a e [B4]céu  [B]

[Todos os instrumentos – dinâmica forte]
És o[E9] Alfa e Ômega
Início e fim
És o [B6/D#]ar que eu respiro
Tudo pra mim
Tu [A5]  és Jesus, Tu és [F#m]Jesus     [B]
És o [C#m]Alfa e Ômega Início e fim
És o [B6/D#]ar que eu respiro Tudo pra mim
Tu [A5]  és Jesus, Tu és[F#m] Jesus    [B]

 [A]   [A11+]  [A]  [A6]
  [E/G#]  [E7+/G#]  [E/G#]  [E9/G#]
 [A]   [A11+]  [A]  [A6]      [B4]   [B]

[Somente teclado e violão]
[E9]Alfa e Ômega início e fim
[F#m7]Tudo pra mim [A9]tudo pra mim
[E9]Alfa e Ômega início e fim
[F#m7]Tudo pra mim [A9]tudo pra mim

[Instrumentos crescendo]
[E9]Alfa e Ômega início e fim
[F#m7]Tudo pra mim [A9]tudo pra mim
[E9]Alfa e Ômega início e fim
[F#m7]Tudo pra mim [A9]tudo pra mim

[Todos os instrumentos – dinâmica forte]
És o[E9] Alfa e Ômega Início e fim
És o [B6/D#]ar que eu respiro Tudo pra mim
Tu [A5]  és Jesus, [F#m]Tu és Jes[B]us

És o [C#m]Alfa e Ômega Início e fim
És o [B6/D#]ar que eu respiro Tudo pra mim
Tu [A5]  és Jesus, Tu és[F#m] Jesus    [B]
[→ Intro]$c$, tom = 'A', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Alfa e Ômega (Não há outro como Tu)';
-- Cânticos: Alfa e Ômega  (tom A, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica forte]
[Intro]
[A]   [C#7]   [F#m7]    [Em7]   [A]
             [D7+] [E/D]     [C#m7]   [F#m7]
           [Bm7]    [E]    [A] [D/A]   [G/A]

[A]Tu que estas assentado      no tr[Bm7]o----n[E]o      [D/A]      [A]
Sempre reinando  [Bm7]sobera--no        [B7]      [E]      [G/A]
Anjos cantando,    [Bm7]   home[E]ns louvan--do          [D/A]       [A]
Deus reunido co[Bm7]m o seu po--vo          [B7]    [E]

   Oh, oh  Al fa,[A]  Ômega,  [C#7]
   [F#m7]Cristo[Em7], Fil[A]ho
   Oh, oh, vem,     [D7+]    [E/D]oh, oh vem, [C#m7]          [F#m7]
   Oh, oh, vem,[Bm7] Senhor Jesus [E]           [A]

   [G/A]Oh, oh  Alf[A]a,  Ômega,[C#7]
   [F#m7]Cristo[Em7], Fil[A]ho
   Oh, oh, vem,     [D7+]    [E/D]oh, oh vem, [C#m7]          [F#m7]
   Oh, oh, vem,[Bm7] Senhor Jesus [E]           [A]    [D/A]       [G/A]

[Somente violão e teclado – pratos marcando]
[A]Ansioso espero  [Bm7] a su[E]a vol--ta   [D/A]    [A]
O grande dia em [Bm7]que tu virás     [B7]       [E]

[Todos os instrumentos – dinâmica forte]
[A]Então subiremos,  [Bm7]    contig[E]o estare  mos      [D/A]     [A]
Para se[Bm7]mpre, alelu   [B7]ia   [A/E]    [E]

   Maranata,  [A]Cristo    [C#7]
   [F#m7]Filho, [Em7]   Mes[A]tre

   Oh, oh, vem,    [D7+]     [E/D]oh, oh vem  [C#m7]             [F#m]
   Oh, oh, vem,[Bm7] Senhor Je[E]sus       [A]

   Maranata,  [A]Cristo    [C#7]
   [F#m7]Filho, [Em7]   Mes[A]tre
   Oh, oh, vem,    [D7+]     [E/D]oh, oh vem  [C#m7]             [F#m]
   Oh, oh, vem,[Bm7] Senhor Je[E]sus       [A]$c$, tom = 'A', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Alfa e Ômega';
-- Cânticos: Aliança do Senhor  (tom C, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos - dinâmica média]
[Intro (2x)]
[C]     [Am]    [Dm7]    [G]

[C]Como é precioso irmão,[Am] estar bem junto[Dm7] à ti.                   [F/G]
E ju[C]ntos lado a lado, anda[Am]rmos com[Dm7] Jesus.                [G]
[E/G#]E expressar[Am]mos o amor que [Em]um dia ele nos deu,  [F]     [G]            [C]
[G/B]Pelo [Am]sangue no calvário sua[D] vida troux[Dm7]e a nó[F/G]s !          [C]

[G/B]Ali [Am] ança no [Em]Senhor eu tenho [F]com você,    [G]         [C]
[G/B]Não [Am]existem mais barreiras[D7/F#] em meu ser...       [G]
[E/G#]Eu sou[Am] livre pra te amar e [Em]pra te aceitar,    [F]           [D/F#]
E pra te [C/G]pedir, perdoa-me ,[F/G]   irmão !         [Gm7]    [C7]

Eu sou um com [F]você, no amor [E/G#]do nosso Pai  [Am]                [D/F#]
Somos um no [C/G]amor de Jes[F/G]us,          [Gm7]     [C7]
Eu sou um com [F]você, no amor [E/G#]do nosso Pai  [Am]                [D/F#]
Somos um no [C/G]amor de Jes[F/G]us           [C]

[Somente vozes]
[G/B]Ali [Am] ança no [Em]Senhor eu tenho [F]com você,    [G]         [C]
[G/B]Não [Am]existem mais barreiras[D7/F#] em meu ser…         [G]

[Instrumentos crescendo]
[E/G#]Eu sou[Am] livre pra te amar e [Em]pra te aceitar,    [F]           [D/F#]

[Todos os instrumentos - dinâmica forte]
E pra te [C/G]pedir, perdoa-me ,[F/G]   irmão !         [Gm7]    [C7]

Eu sou um com [F]você, no amor [E/G#]do nosso Pai  [Am]                [D/F#]
Somos um no [C/G]amor de Jes[F/G]us,          [Gm7]     [C7]

Eu sou um com [F]você, no amor [E/G#]do nosso Pai  [Am]                [D/F#]
Somos um no [C/G]amor de Jes[F/G]us           [C]
Somos um no [C/G]amor de Jes[F/G]us           [C]
Somos um no [C/G]amor de Jes[F/G]us           [C]$c$, tom = 'C', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Aliança do Senhor';
-- Cânticos: Alto Preço  (tom Em, confiança média)
update louvor.musicas set cifra = $c$[Todos os instrumentos - dinâmica suave]
[Intro]
[Em] [Esus]

Eu se[Em]i que foi pago um alto preço  [Bm]

[C]Para que contigo eu fosse um meu irm[Em]ão                        [Esus]

[Em]Quando Jesus derramou sua vida[Bm]

[C]Ele pensava em ti, [D]Ele pensava em mim,     [Ebdim]

Pensava em nós [Em]             [Esus]

Eu se[Em]i que foi pago um alto preço  [Bm]

[C]Para que contigo eu fosse um meu irm[Em]ão                        [Esus]

[Em]Quando Jesus derramou sua vida[Bm]

[C]Ele pensava em ti, [D]Ele pensava em mim,     [Ebdim]

Pensava em nós [Em]

[Todos os instrumentos - dinâmica forte]
E no[C]s via[Dsus] redimidos por seu sangu[G]e

Lutan[C]do o bom combate do Senh[Dsus]or                   [G]

Lado a[C] lado trabalhando, sua Igrej[A/C#]a edificando

E rompend[G/D]o as barreiras [Em]pelo amor.          [F7+]         [Dsus]

E [G]na força do Es[D/F#]pírito Santo nó[Em]s proclamamos aqui   [G/B]

Que pagar[C]emos o preço de se[G/B]rmos

Um só coraçã[A/C#]o no Senhor            [Dsus]

E por mais [G]que as trevas militem[D/F#]

E nos tente[Em]m separar    [G/B]

Com nossos [C]olhos em Crist[G/B]o,

[Am]Unidos [Dsus]iremos anda[G]r           [C/E]     [D/F#]

[Somente teclado e violão]
E [G]na força do Es[D/F#]pírito Santo nó[Em]s proclamamos aqui   [G/B]

Que pagar[C]emos o preço de se[G/B]rmos

[Todos os instrumentos - crescendo]
Um só coraçã[A/C#]o no Senhor            [Dsus]

E por mais [G]que as trevas militem[D/F#]

E nos tente[Em]m separar    [G/B]

Com nossos [C]olhos em Crist[G/B]o,

[Am]Unidos [Dsus]iremos anda[G]r          [D/F#]           [Em]

[Am]Unidos [Dsus]iremos anda[G]r          [D/F#]           [Em]

[Am]Unidos [Dsus]iremos anda[Em]r      [Esus]       [Em]$c$, tom = 'Em', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Alto Preço';
-- Cânticos: Amado  (tom A, confiança alta)
update louvor.musicas set cifra = $c$[Somente teclado e violão – bateria marcando]
[Intro (2x)]
[A]    [E/A]    [D]   [D]

[A]  Tão incomparável [E/A]és, Senhor         [D]

[A]  E tão insondável [E/A]Teu amor          [D]

[Bm7]Ao Teu enco[A/C#]ntro eu vou [D7+]

[Bm7]Pra te entre[A/C#]gar meu Louv[D7+]or       [E]

Amado[A], Senhor meu, [E/A]
In[D7+]comparável És,
Pra se[A9/F#]mpre Te adora[A9/E]rei   [D9]

[Todos os instrumentos – dinâmica suave]
[A]    A minh'alma engrad[E/A]ece a Ti          [D]
[A]   Meu espírito se ale[E/A]gra em Ti         [D]

[Bm7]Ao Teu enco[A/C#]ntro eu vou [D7+]

[Bm7]Pra te entre[A/C#]gar meu Louv[D7+]or       [E]

Amado[A], Senhor meu, [E/A]
In[D7+]comparável És,
Pra se[A9/F#]mpre Te adora[A9/E]rei   [D9]

Amado[A], Senhor meu, [E/A]
In[D7+]comparável És,
Pra se[A9/F#]mpre Te adora[A9/E]rei   [D9]

Intro

[Somente teclado e vozes]
[Bm7]Ao Teu enco[A/C#]ntro eu vou [D7+]

[Instrumentos crescendo]
[Bm7]Pra te entre[A/C#]gar meu Louv[D7+]or       [E]

[Todos os instrumentos – dinâmica forte]
Amado[A], Senhor meu, [E/A]
In[D7+]comparável És,
Pra se[A9/F#]mpre Te adora[A9/E]rei   [D9]

Amado[A], Senhor meu, [E/A]
In[D7+]comparável És,
Pra se[A9/F#]mpre Te adora[A9/E]rei   [D9]$c$, tom = 'A', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Amado';
-- Cânticos: Amigo de Deus  (tom D, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica suave]
[Intro (2x)]
[D]     [A/D]    [G/D]    [G/D]

Não existe [D]nada [A/D]melhor    [G/D]
Do que ser amigo[D] de De[A/D]us         [G/D]
Caminhar[Bm] seguro [A]na luz      [E/G#]
Desfrutar[G/B] do seu [A/C#] amor    [D]

[Todos os instrumentos – dinâmica média]
Ter a paz[Em] no coraç[D]ão  [A/C#]
Viver sem[Em]pre em comunhão[D]          [A/C#]
E [D/F#]  assim[G]  perceber [A/G]  a grandeza do   [D]poder[D/F#]         [G]
De Jesus [D/A]meu bom pasto[A]r             [D]   [G/A]

[Todos os instrumentos – dinâmica forte]
Não existe [D]nada [A/D]melhor    [G/D]
Do que ser amigo[D] de De[A/D]us         [G/D]
Caminhar[Bm] seguro [A]na luz      [E/G#]
Desfrutar[G/B] do seu [A/C#] amor    [D]

Ter a paz[Em] no coraç[D]ão  [A/C#]
Viver sem[Em]pre em comunhão[D]          [A/C#]
E [D/F#]  assim[G]  perceber [A/G]  a grandeza do   [D]poder[D/F#]         [G]
De Jesus [D/A]meu bom pasto[A]r             [D]     [Bsus]

Ter a paz[Em] no coraç[D]ão  [A/C#]
Viver sem[Em]pre em comunhão[D]          [A/C#]
E [D/F#]  assim[G]  perceber [A/G]  a grandeza do   [D]poder[D/F#]         [G]
De Jesus [D/A]meu bom pasto[A]r             [G]     [D/F#]      [Em]    [D]$c$, tom = 'D', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Amigo de Deus';
-- Cânticos: Ao orarmos  (tom D, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica suave]
[Intro]
[D]   [Em]   [A/C#]   [D]
            [Bm]  [Bm/A]    [E/G#]
           [G/A]    [D]  [G/A]

[D]Ao orarmos Senhor,     [Em/D]
vem [A/C#]encher-nos com Teu amor,      [D]           [A/C#]
para o mund[Bm]o agitado esq[Bm/A]uecer,        [E/G#]
cada dia[G/A] Tua vida viv[D]er.  [G/A]

[Todos os instrumentos – dinâmica média]
[D]Ao orarmos Senhor,     [Em/D]
vem [A/C#]encher-nos com Teu amor,      [D]           [A/C#]
para o mund[Bm]o agitado esq[Bm/A]uecer,        [E/G#]
cada dia[G/A] Tua vida viv[D]er.  [C/D]

[Todos os instrumentos – dinâmica forte]
Nossas vidas [G]vem, pois, trans[A/G]formar,           [F#m]      [Bm]
refrigé[E/G#]rio prá alma nos dar.      [G/A]
E ago[D]ra com outros irmãos,        [Em]
nos unimo[G/A]s aqui em oração            [D]     [G/A]

[Todos os instrumentos – dinâmica média]
[D]Ao orarmos Senhor,     [Em/D]
vem [A/C#]encher-nos com Teu amor,      [D]           [A/C#]
para o mund[Bm]o agitado esq[Bm/A]uecer,        [E/G#]
cada dia[G/A] Tua vida viv[D]er.  [C/D]

[Todos os instrumentos – dinâmica forte]
Nossas vidas [G]vem, pois, trans[A/G]formar,           [F#m]      [Bm]
refrigé[E/G#]rio prá alma nos dar.      [G/A]
E ago[D]ra com outros irmãos,        [Em]
nos unimo[G/A]s aqui em oração            [D]     [D/F#]

Nossas vidas [G]vem, pois, trans[A/G]formar,           [F#m]      [Bm]
refrigé[E/G#]rio prá alma nos dar.      [G/A]
E ago[D]ra com outros irmãos,        [Em]
nos unimo[G/A]s aqui em oração           [G]   [Gm]         [D]$c$, tom = 'D', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Ao orarmos';
-- Cânticos: Ao único  (tom C, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica suave]
[Intro]
[C]     [G/B]   [Am7]   [Am/G]
            [F]     [C/E]    [F]      [F/G]

Ao ún[C]ico que é digno de[G/B] receber   [Am7]               [C/G]
A ho[F]nra e a glória[C/E],
A for[F]ça e o pode[F/G]r      [G]
Ao rei[C], eterno, imo[C/Bb]rtal
[F/A]Invisíve[Fm/Ab]l, mas real
A [C/G]Ele ministram[F/G]os       o[G] louvor     [C]     [F/G]

Ao ún[C]ico que é digno de[G/B] receber   [Am7]               [C/G]
A ho[F]nra e a glória[C/E],
A for[F]ça e o pode[F/G]r      [G]
Ao rei[C], eterno, imo[C/Bb]rtal
[F/A]Invisíve[Fm/Ab]l, mas real
A [C/G]Ele ministram[F/G]os       o[G] louvor     [C]       [G/B]

[Todos os instrumentos – dinâmica forte]
Coroa[Am7]      [Em7]do est[F]ás , ó Rei Jesus    [C]
Coro[Am7]a     [Em7] do es[F]tás , ó Rei Jesus  [G4]       [G]
Adoramo[F]s o teu nome     [G/F]
Nos rendemos [E/G#]a teus pés        [Am]      [C/G]
Consagramo[Dm7]s todo nosso [F/G]ser a ti[G]       [C]    [F/G]

[Todos os instrumentos – dinâmica suave]
Ao [C]único que é digno [G/B]de receber  [Am7]               [C/G]
A ho[F]nra e a glória[C/E],
A for[F]ça e o pode[F/G]r      [G]
Ao rei[C], eterno, imo[C/Bb]rtal
[F/A]Invisíve[Fm/Ab]l, mas real
A [C/G]Ele ministram[F/G]os       o[G] louvor     [C]       [G/B]

[Todos os instrumentos – dinâmica forte]
Coroa[Am7]      [Em7]do est[F]ás , ó Rei Jesus    [C]
Coro[Am7]a     [Em7] do es[F]tás , ó Rei Jesus  [G4]       [G]
Adoramo[F]s o teu nome     [G/F]
Nos rendemos [E/G#]a teus pés        [Am]      [C/G]
Consagramo[Dm7]s todo nosso [F/G]ser a ti[G]       [C]    [G/B]

[Somente teclado]
Coroa[Am7]      [Em7]do est[F]ás , ó Rei Jesus    [C]

[Todos os instrumentos – dinâmica forte]
Coro[Am7]a     [Em7] do es[F]tás , ó Rei Jesus  [G4]       [G]
Adoramo[F]s o teu nome     [G/F]
Nos rendemos [E/G#]a teus pés        [Am]      [C/G]

[Todos os instrumentos – dinâmica suave]
Consagramo[Dm7]s todo nosso [F/G]    ser a ti[G#dim].     [Am]     [C/G]
Consagramo[Dm7]s todo nosso [F/G]    ser a ti[G#dim].     [Am]     [C/G]
Consagramo[Dm7]s todo nosso [F/G]ser a ti[G]       [C]$c$, tom = 'C', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Ao único';
-- Cânticos: Aviva-me  (tom Em, confiança alta)
update louvor.musicas set cifra = $c$[Somente teclado]
[Intro (2x)]
[Em]   [C]    [Dsus]

[G]  Eu sei que estas aqui      [Em9]
  Teu Espírit[C9]o me envolve     [Dsus]
  Eu [G]sinto o Teu poder     [Em9]
  E me entrego [C9]em Tuas mãos            [Dsus]       [D]
  Meu maior prazer      [Cm7]
  É estar contigo em todo o tempo          [Dm]
  Sent[Cm7]ir Teu Amor[Dsus]

  Consag[Em9]ro-me a Ti, Senhor       [Am]
  Te do[Bm]u meu coraç[Em]ão   [C]
  Dedi[D/F#]co min[G]ha vida [Am]a Ti
  Sozin[A/C#]ho nada sou [Dsus]
  Vem e me aviva     [G/D]
  Vem e me molda   [Em9]
  Eu preciso tanto [F#m7(5b)]   ser to[B7]cado [Em]por ti
  Senho[C]r,       [C/E]  Aviva[Dsus]-me
[→ Intro]

[Todos os instrumentos - dinâmica suave]
[G]  Eu sei que estas aqui      [Em9]
  Teu Espírit[C9]o me envolve     [Dsus]
  Eu [G]sinto o Teu poder     [Em9]
  E me entrego [C9]em Tuas mãos            [Dsus]       [D]
  Meu maior prazer      [Cm7]
  É estar contigo em todo o tempo          [Dm]
  Sent[Cm7]ir Teu Amor[Dsus]
[Todos os instrumentos - dinâmica forte]
  Consag[Em9]ro-me a Ti, Senhor       [Am]
  Te do[Bm]u meu coraç[Em]ão   [C]
  Dedi[D/F#]co min[G]ha vida [Am]a Ti
  Sozin[A/C#]ho nada sou [Dsus]
  Vem e me aviva     [G/D]
  Vem e me molda   [Em9]
  Eu preciso tanto [F#m7(5b)]   ser to[B7]cado por [Em]ti
  [C]Senhor,     [C/E]    Aviva [Dsus]

  Consag[Em9]ro-me a Ti, Senhor       [Am]
  Te do[Bm]u meu coraç[Em]ão   [C]
  Dedi[D/F#]co min[G]ha vida [Am]a Ti
  Sozin[A/C#]ho nada sou [Dsus]
  Vem e me aviva     [G/D]
  Vem e me molda   [Em9]
  Eu preciso tanto [F#m7(5b)]   ser to[B7]cado [Em]por ti
  [C]Senhor,     [C/E]     Aviva[Dsus]-me
[→ Intro]$c$, tom = 'Em', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Aviva-me';
-- Cânticos: Bem aventurado  (tom C, confiança média)
update louvor.musicas set cifra = $c$[Somente teclado e violão]
[Intro]
[G/F]   [F]   [G/F]   [F]
              [G/C]   [C]    [G/C]   [C]

Bem aventurado é o [G/F]que está                 [F]     [G/F]
[F]Firmado em tua ca__sa      [G/C]         [C]   [G/C]
[C]Aqueles que te lou__vam   [G/F]            [F]   [Dm7]
Cujo coração est[G]á no nosso Deus                    [C]

Bem aventurado é qu[G/F]em tem                   [F]     [G/F]
[F]A sede da Justiça de De[G/C]us             [C]    [G/C]
[C]Aqueles que são filhos da luz[G/F]              [F]      [Dm7]
Cuja força vem do nosso[G] Deus                   [C]

Que o teu reino venha sobre nós [F]                      [G]
Queremos tua glória sobre nó[F/A]s                [G/B]

[Todos os instrumentos – dinâmica forte]
[C]Ouve, oh Deus, nossa [G]oração, Altíss[Am]imo              [F]
[C/E]    Sara essa nação      [G]
É o clamor da[Am] igreja que te adora [F]

  [G/F]   [F]   [G/F]   [F]    [G/C]   [C]    [G/C]   [C]

[Todos os instrumentos – dinâmica média]
Bem aventurado é o[G/F] que está                [F]     [G/F]
[F]Firmado em tua ca__sa      [G/C]         [C]   [G/C]
[C]Aqueles que te lou__vam   [G/F]            [F]   [Dm7]
Cujo coração est[G]á no nosso Deus                    [C]

Que o teu reino venha sobre nós[F]                      [G]
Queremos tua glória sobre nó[F/A]s                [G/B]

[[Todos os instrumentos – dinâmica forte]
[C]Ouve, oh Deus, nossa [G]oração, Altíss[Am]imo              [F]
[C/E]    Sara essa nação      [G]
É o clamor da[Am] igreja que te adora [F]
[C]Ouve, oh Deus, nossa [G]oração, Altíss[Am]imo              [F]
[C/E]    Sara essa nação      [G]
É o clamor da[Am] igreja que te adora [F]

  [C]   [G9/B]    [Am7]    [F]

[Todos os instrumentos – dinâmica média]
[C]   Só tu és Santo,          [G/B]só tu és Santo
 [Am7]       Só tu és Santo, Senhor      [F]
[C]   Só tu és Santo,          [G/B]só tu és Santo
 [Am7]       Só tu és Santo, Senhor      [F]

[Todos os instrumentos – dinâmica forte]
[C]   Só tu és Santo,          [G/B]só tu és Santo
 [Am7]       Só tu és Santo, Senhor      [F]
[C]   Só tu és Santo,          [G/B]só tu és Santo
 [Am7]       Só tu és Santo, Senhor      [F]

[C]Ouve, oh Deus, nossa [G]oração, Altíss[Am]imo              [F]
[C/E]    Sara essa nação      [G]
É o clamor da[Am] igreja que te adora [F]
[C]Ouve, oh Deus, nossa [G]oração, Altíssi[Am]mo               [F]
[C/E]    Sara essa nação      [G]
É o clamor da[Am] igreja que te adora [F]$c$, tom = 'C', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Bem aventurado';
-- Cânticos: Bom estarmos aqui  (tom E, confiança alta)
update louvor.musicas set cifra = $c$[Intro (2x)]
[E]   [G#m]   [F#m]           [B]

[Todos os instrumentos - dinâmica forte]
[E]Bom estarmos aqui louvan[F#m]do a Deus               [G#m]      [F#m]
Podend[E]o exaltar seu[F#m7] santo nome      [G#m]          [Bm7]      [E7]

[A]Tempo para isso, [B/A]tempo [G#m]para louvarmos a Deu[C#m]s
[F#m]Num só amor,[B] num só espírito      [E]           [D/F#]        [E/G#]
Tem[A]po para isso, [B/A]tempo [G#m]para louvarmos a De[C#m]us
[F#m]Num só amor,[B] num só espírito      [E]                [Bsus]

[E]Bom estarmos aqui louvan[F#m]do a Deus               [G#m]      [F#m]
Podend[E]o exaltar seu[F#m7] santo nome      [G#m]          [Bm7]      [E7]

[A]Tempo para isso, [B/A]tempo [G#m]para louvarmos a Deu[C#m]s
[F#m]Num só amor,[B] num só espírito      [E]           [D/F#]        [E/G#]
Tem[A]po para isso, [B/A]tempo [G#m]para louvarmos a De[C#m]us
[F#m]Num só amor,[B] num só espírito      [E]                [Bsus]

[Somente teclado]
[E]Deus venha nos abençoar           [F#m]
E que esta união, nunc[B7]a falte [A]para nós                     [E]       [Bsus4]
[E]Deus venha nos abençoar            [F#m]
E que esta união, nun[B7]ca fal[A]te para nós             [E]

[Todos os instrumentos - dinâmica forte]
[E]Deus venha nos abençoar           [F#m]
E que esta união, nunc[B7]a falte [A]para nós                     [E]       [Bsus4]
[E]Deus venha nos abençoar            [F#m]
E que esta união, nun[B7]ca fal[A]te para nós             [E]$c$, tom = 'E', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Bom estarmos aqui';
-- Cânticos: Bondade de Deus  (tom G, confiança alta)
update louvor.musicas set cifra = $c$[Somente teclado e guitarra]
        [G/B]    [C]   [D]    [Em]
[→ Intro]
            [G/B]    [C]   [D]
Te amo, Deus   [G]
Tua graça nu[C]nca falha       [G]
Tod[D/F#]os os [Em7]dias
Eu estou em[C] Tuas mãos         [D6]
Desde quando me levanto               [Em7]       [C]
Até eu me deitar  [G]      [D/F#]     [Em7]
Eu cantarei da [C]bondade de Deus [D6]
[→ Intro]

[Todos os instrumentos – dinâmica suave]
Tua doce voz    [G]
Que me guia em meio [C]ao fogo                  [G]
Na escuri_d[D/F#]ão   [Em7]
Tua presença me [C]conforta           [D6]
Sei que és meu Pai         [Em7]     [C]
Que amigo és[G]    [D/F#]     [Em7]
Vivo na bon[C]_dade de Deus [D]               [G]

[C]      És fiel em todo tempo      [G]
[C]      Em todo tempo Tu és tão, tão bom       [G]              [D6]
[C]      Com todo fôlego que tenho          [Em7]
Eu cantarei da [C]bondade de De[D6]us
[→ Intro]

[Todos os instrumentos – dinâmica média]
Tua doce voz    [G]
Que me guia em meio [C]ao fogo                  [G]
Na escuri_d[D/F#]ão   [Em7]
Tua presença me [C]conforta           [D6]
Sei que és meu Pai         [Em7]     [C]
Que amigo és[G]    [D/F#]     [Em7]
Vivo na bon[C]_dade de Deus [D]               [G]

[Todos os instrumentos – dinâmica forte]
[C]      És fiel em todo tempo      [G]
[C]      Em todo tempo Tu és tão, tão bom       [G]              [D6]
[C]      Com todo fôlego que tenho          [Em7]
Eu cantarei da [C]bondade de De[D6]us
[→ Intro]

[G/B]    Tua bondade me seguirá     [C]
Me seguirá [D6]Senhor        [G]
[G/B]    Tua bondade me seguirá     [C]
Me seguirá [D6]Senhor        [G]

Eu me rendo a Ti,[G/B] te dou o meu ser[C]
Entr[D6]ego tudo a [Em7]Ti
[G/B]    Tua bondade me seguirá     [C]
Me seguirá [D6]Senhor        [G]

[Somente teclado]
[C]      És fiel em todo tempo      [G]
[C]      Em todo tempo Tu és tão, tão bom       [G]              [D6]
[C]      Com todo fôlego que tenho          [Em7]
Eu cantarei da [C]bondade de De[D6]us             [G]$c$, tom = 'G', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Bondade de Deus';
-- Cânticos: Cantai ao Senhor - Salmo 96  (tom A, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica média]
[Intro]
[A]    [D/A]    [A]   [D/A]   [A]   [D/A]    [A]   [D/A]

CANTAI AO[A] SENHOR UM CÂNTICO[D/A] NO   VO     [A]              [D/A]     [E/G#]
CANTAI[F#m] AO SENHOR  TODAS[Fm/E] AS TE[Ebdim]RRAS            [D]
CANTA[C#m]I AO SENHOR BENDIZEI [D]O SEU NO ME  [C#m]                [D]     [A/C#]
[Bm]PROCLAMAI A SUA SALVAÇÃO [D]                  [G]

[Todos os instrumentos – dinâmica suave]
ANUNCIAI ENTRE [A]AS NAÇÕES A SUA GLÓ   RIA [D/A]      [A]           [D/A]     [E/G#]
[F#m]E ENTRE TODOS OS POVOS        [F#m/E]
AS [Ebdim]SUAS MARA[D]VILHAS

[Todos os instrumentos – dinâmica média]
  [C#m]PORQUE GRANDE É O SENHOR        [D]
E MUI DIGNO [C#m]DE SER LOUVA   DO             [D]     [A/C#]
[Bm]MAIS TEMÍVEL DO QUE FALSOS [D]DEUSES                    [G]

[Todos os instrumentos – dinâmica forte]
GLÓR[A]IA E MAJESTADE ESTÃO [D/A]DIANTE DELE     [A]                  [D/A]
FOR[A]ÇA E FORMOSURA  NO SEU SA[D/A]NTUÁRIO             [G]
GL[A]ÓRIA E MAJESTADE ESTÃO[Bm] DIANTE DELE     [A/C#]                [D]
FOR[A/E]ÇA E FORMOSURA NO SEU[D/F#] SANTUÁRIO       [G]                   [A]

[Todos os instrumentos – dinâmica suave]
CANTAI AO[A] SENHOR UM CÂNTICO[D/A] NO   VO     [A]              [D/A]     [E/G#]
CANTAI[F#m] AO SENHOR  TODAS[Fm/E] AS TE[Ebdim]RRAS            [D]
CANTA[C#m]I AO SENHOR BENDIZEI [D]O SEU NO ME  [C#m]                [D]     [A/C#]
[Bm]PROCLAMAI A SUA SALVAÇÃO [D]                  [G]

[Todos os instrumentos – dinâmica média]
ANUNCIAI ENTRE [A]AS NAÇÕES A SUA GLÓ   RIA [D/A]      [A]           [D/A]     [E/G#]
[F#m]E ENTRE TODOS OS POVOS        [F#m/E]
AS [Ebdim]SUAS MARA[D]VILHAS

  [C#m]PORQUE GRANDE É O SENHOR        [D]
E MUI DIGNO [C#m]DE SER LOUVA   DO             [D]     [A/C#]
[Bm]MAIS TEMÍVEL DO QUE FALSOS [D]DEUSES                    [G]

[Somente teclado]
GLÓR[A]IA E MAJESTADE ESTÃO [D/A]DIANTE DELE     [A]                  [D/A]
FOR[A]ÇA E FORMOSURA  NO SEU SA[D/A]NTUÁRIO             [G]

[Todos os instrumentos – dinâmica forte]
GL[A]ÓRIA E MAJESTADE ESTÃO[Bm] DIANTE DELE     [A/C#]                [D]
FOR[A/E]ÇA E FORMOSURA NO SEU[D/F#] SANTUÁRIO       [G]                   [A]$c$, tom = 'A', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Cantai ao Senhor - Salmo 96';
-- Cânticos: Cantarei teu amor pra sempre  (tom E, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica forte]
[Intro (2x)]
[E]   [F#m]   [A]    [B]

[E]  Dos montes corre para o mar                            [F#m]
Teu rio de amor po[A]r mim
Eu abrirei meu coração deix[B]ando Tua cura entrar                                [E]
Me alegro por te pertencer                     [F#m]
Levantarei as minhas mã[A]os
O Teu amor me alcança e me faz[B] louvar-Te

[E]  Cantarei Teu amor pra[F#m] sempre           [A]
  Cantarei Teu amor pra sem[B]pre
[E]  Cantarei Teu amor pra[F#m] sempre           [A]
  Cantarei Teu amor pra sem[B]pre

[E]  Dos montes corre para o mar                            [F#m]
Teu rio de amor po[A]r mim
Eu abrirei meu coração deix[B]ando Tua cura entrar                                [E]
Me alegro por te pertencer                     [F#m]
Levantarei as minhas mã[A]os
O Teu amor me alcança e me faz[B] louvar-Te

[E]  Cantarei Teu amor pra[F#m] sempre           [A]
  Cantarei Teu amor pra sem[B]pre
[E]  Cantarei Teu amor pra[F#m] sempre           [A]
  Cantarei Teu amor pra sem[B]pre

[F#m7]  Meu coração exul[E/G#]ta
[A]  De alegria eu canto  [B]

[F#m7] Se o mundo conhec[E/G#]er a Ti

Ele se [A]encherá com Tua alegria         [B]

[Somente violão e teclado]
[E]  Cantarei Teu amor pra[F#m] sempre           [A]
  Cantarei Teu amor pra sem[B]pre
[E]  Cantarei Teu amor pra[F#m] sempre           [A]
  Cantarei Teu amor pra sem[B]pre

[Todos os instrumentos – dinâmica forte]
[E]  Cantarei Teu amor pra[F#m] sempre           [A]
  Cantarei Teu amor pra sem[B]pre
[E]  Cantarei Teu amor pra[F#m] sempre           [A]
  Cantarei Teu amor pra sem[B]pre

[Todos os instrumentos – dinâmica suave]
[E]  Dos montes corre para o mar                            [F#m]
Teu rio de amor po[A]r mim
Eu abrirei meu coração deix[B]ando Tua cura entrar                                [E]
Me alegro por te pertencer                     [F#m]
Levantarei as minhas mã[A]os
O Teu amor me alcança e me faz[B] louvar-Te  [E]$c$, tom = 'E', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Cantarei teu amor pra sempre';
-- Cânticos: Canção do Apocalipse  (tom G, confiança alta)
update louvor.musicas set cifra = $c$[Somente teclado]
[Intro (2x)]
[D]   [Am7]     [C9]    [G]

[D9]Digno é o Cordeiro, que fo[Am7]i morto
[C9]Santo, Santo Ele é       [G]
[D9]Um novo cântico, ao que [Am7]se assenta
[C9]Sobre o trono do céu        [G]

[Todos os instrumentos – dinâmica suave]
[D9]Digno é o Cordeiro, que fo[Am7]i morto
[C9]Santo, Santo Ele é       [G]
[D9]Um novo cântico, ao que [Am7]se assenta
[C9]Sobre o trono do céu        [G]

[Todos os instrumentos – dinâmica média]
[D9]Santo, Santo, Santo
[Am7]Deus Todo Poderoso
Que era e [C9]é e há de vir          [G]
[D9]Com a criação eu canto
[Am7]Louvores ao Rei dos reis
[C9]És tudo para mim
E eu[G] Te adorarei       [D9]     [Am7]      [C9]     [G]

[Todos os instrumentos – dinâmica suave]
[D9]Está vestido, [Am7]do arco-íris
[C9]Sons de trovão, luzes, relâmpagos     [G]

[Todos os instrumentos – dinâmica média]
[D9]Louvores, honra e glória
[Am7]Força e poder pra sempre
[C9]Ao único Rei eternamente      [G]

[Todos os instrumentos – dinâmica forte]
[D9]Santo, Santo, Santo
[Am7]Deus Todo Poderoso
[C9]Que era e é e há de vir        [G]
[D9]Com a criação eu canto
[Am7]Louvores ao Rei dos reis
[C9]És tudo para mim
E eu[G] Te adorarei       [D9]     [Am7]      [C9]     [G]

[Somente teclado]
[D9]Maravilhado, [Am7]extasiado
[C9]Eu fico ao ouvir Teu no[G]me
[D9]Maravilhado, [Am7]extasiado
[C9]Eu fico ao ouvir Teu no[G]me

[Todos os instrumentos – crescendo]
[D9]Jesus, Teu nome é força
[Am7]É fôlego de vida
[C9]Misteriosa água viva       [G]      [Am7]      [F]    [C9]     [G]

[Todos os instrumentos – dinâmica forte]
[D9]Santo, Santo, Santo
[Am7]Deus Todo Poderoso
[C9]Que era e é e há de vir         [G]
[D9]Com a criação eu canto
[Am7]Louvores ao Rei dos reis
[C9]És tudo para mim
E eu [G]Te adorarei      [D9]

[D9]Santo, Santo, Santo
[Am7]Deus Todo Poderoso
[C9]Que era e é e há de vir         [G]
[D9]Com a criação eu canto
[Am7]Louvores ao Rei dos reis
[C9]És tudo para mim
E eu [G]Te adorarei
[→ Intro]$c$, tom = 'G', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Canção do Apocalipse';
-- Cânticos: Confiarei  (tom A, confiança média)
update louvor.musicas set cifra = $c$[Somente teclado]
[Intro]
[Bm7]   [E/G#]   [A4] [A]   [Bm7]   [E/G#]   [A4] [A]

Eu não ten[Bm7]ho que anda[E/G#]r ansio---so   [A4]   [A]
Se vou ter[Bm7] o que comer ou[E/G#] vestir       [A]
Se o Senhor vest[D]e os lírios do [C#7]campo     [F#m]
O que mais [D9]não fará por mim             [E4]   [E]

[Todos os instrumentos - dinâmica suave]
Eu não ten[Bm7]ho que andar [E/G#]preocupado      [A4]   [A]
Com os cuidados e [D9]males do am[C#7]anhã    [F#m]
Pois até aqui o Sen[D]hor me [A/C#]sustentou [Bm7]       [E]   [D/F#]

[Somente teclado]
[E/G#]Confiare[A]i em ti, Senhor [E]
Minha esperança es[A]tá em Ti    [D]     [C#7]
[C#/F]Não há [F#m7]maior [B/D#]prazer do que [E]saber[D/F#]
Que meu Deus cuida[A] de mim[D/F#]         [E]

[Todos os instrumentos - dinâmica suave]
Eu não ten[Bm7]ho que anda[E/G#]r ansio---so   [A4]   [A]
Se vou ter[Bm7] o que comer ou[E/G#] vestir       [A]
Se o Senhor vest[D]e os lírios do [C#7]campo     [F#m]
O que mais [D9]não fará por mim             [E4]   [E]

Eu não ten[Bm7]ho que andar [E/G#]preocupado      [A4]   [A]
Com os cuidados e [D9]males do am[C#7]anhã    [F#m]
Pois até aqui o Sen[D]hor me [A/C#]sustentou [Bm7]       [E]   [D/F#]

[Todos os instrumentos - dinâmica forte]
[E/G#]Confiare[A]i em ti, Senhor [E]
Minha esperança es[A]tá em Ti    [D]     [C#7]
[C#/F]Não há [F#m7]maior [B/D#]prazer do que [E]saber[D/F#]
Que meu Deus cuida[A] de mim[D/F#]         [E]

[D/F#]      [G]         Meu futu[D]ro está segur[Bm7]o em Tuas mãos      [E]
[G]   Não importa [D]as circunstâncias       [E4]   [E]
[D/F#]     [G]        Permane[D]cerei firm[Bm7]ado nas promessas

Que o Senhor  me [E] fez[A/E]     [E]

[Somente teclado]
[E/G#]Confiare[A]i em ti, Senhor [E]
Minha esperança es[A]tá em Ti    [D]     [C#7]
[C#/F]Não há [F#m7]maior [B/D#]prazer do que [E]saber[D/F#]
Que meu Deus cuida[A] de mim[D/F#]         [E]

[Todos os instrumentos - dinâmica forte]
[E/G#]Confiare[A]i em ti, Senhor [E]
Minha esperança es[A]tá em Ti    [D]     [C#7]
[C#/F]Não há [F#m7]maior [B/D#]prazer do que [E]saber[D/F#]
Que meu Deus cuida[A] de mim[D/F#]         [E]

[Todos os instrumentos - dinâmica suave]
[A/C#]Confiare[D]i em ti[E]
[A/C#]Confiare[D]i em ti[E]
[A/C#]Confiare[D]i em ti[E]
[A/C#]Confiare[D]i em ti[E]$c$, tom = 'A', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Confiarei';
-- Cânticos: Consagração  (tom A, confiança alta)
update louvor.musicas set cifra = $c$[Violão, teclado e bateria marcando prato]
[Intro]
[A]   [E/G#]    [G6]   [D/F#]   [Dm/F]    [E4]    [E]

Ao Rei[A]s dos reis consagro tudo[E/G#] o que[G6] sou            [D/F#]

E de gra[Dm/F]tos louvores transborda o meu[A] coração            [E]

A min[A]ha vida eu entr[E/G#]ego nas tuas [Em/G]mãos meu Senhor                [D/F#]

[Dm/F]Prá te exalta[A]r com todo meu amor                   [E]

[Todos os instrumentos – dinâmica baixa]
[A]Eu te louvarei [E/G#]conforme a tua    [Em/G6]justiça   [D/F#]

E [Dm/F]cantarei louvor[A]es pois tu és altíss[B]imo         [E]

[Todos os instrumentos – dinâmica forte]
Celebrarei [D7+]a      ti [E]ó Deus com meu viv[F#m7]er

Cantarei [D7+]e contarei [E]as tuas obras    [A]         [G/B]

[A/C#]Pois por tu[D]as mãos foram [E/D]criados

[C#m7]Terra céu e [F#m7]mar e todo ser [D]que ne[E]les há       [F#]

 Toda a Terra[Bm] celebra [Bm/A]   a ti, [E/G#]com cântic[A]os de jú..[E/G#]..bilo [F#m7]

Pois tu és o [D]Deus cr[E]iador         [G/A]

[Todos os instrumentos – dinâmica suave]
Celebrarei [D7+]a      ti [E]ó Deus com meu viv[F#m7]er

Cantarei [D7+]e contarei [E]as tuas obras    [A]         [G/B]

[Todos os instrumentos – dinâmica forte]
Pois [A/C#]por tuas mã[D]os foram criado[E/D]s

[C#m7]Terra céu e [F#m7]mar e todo ser [D]que ne[E]les há             [F#]

 Toda a Terra[Bm] celebra [Bm/A]   a ti, [E/G#]com cântic[A]os de jú..[E/G#]..bilo [F#m7]

Pois tu és o [D]Deus criador   [E]         [A]      [E/G#]       [F#m]
Pois tu és o [D]Deus criador   [E]         [A]      [E/G#]       [F#m]

[Todos os instrumentos – dinâmica suave]
Pois tu és o [D]Deus criador   [E]

[Instrumental]
[A]   [D/A]    [A]   [D/A]   [A]   [D/A]   [A]   [E]

 A [A]honra, a glór[E/G#]ia, a forç[F#m]a e o pode[C#m]r ao Rei Jesus        [D]
E o louvor[Bm7], ao   Rei, [G]     [D/F#] Jesus[D/E]

[Somente vozes]
 A [A]honra, a glór[E/G#]ia, a forç[F#m]a e o pode[C#m]r ao Rei Jesus        [D]
E o louvor[Bm7], ao   Rei, [G]     [D/F#] Jesus[D/E]

[Todos os instrumentos – dinâmica forte]
 A [A]honra, a glór[E/G#]ia, a forç[F#m]a e o pode[C#m]r ao Rei Jesus        [D]
E o louvor[Bm7], ao   Rei, [G]     [D/F#] Jesus[D/E]

[Final]
[A]   [D/A]    [A]   [D/A]   [A]   [D/A]   [A]$c$, tom = 'A', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Consagração';
-- Cânticos: Coração Igual ao Teu  (tom F, confiança média)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica suave]
[INTRO]
[Bb2]     [F/A]         [Dm]     [Am7]     [Bb]           [Bb/D]    [Eb/G]            [F]

SE TU OLHARES [Bb]SENHOR   PRA DENTRO DE MIM                                      [F]
NADA ENCONTRARÁ [Gm7]DE BOM                      [C]
MAS UM DE[Bb]SEJO EU TENHO            [C/Bb]
DE SER [F]TRANSFO[C/E]RMADO           [Dm7]
PRECISO [Gm7]TANTO DO TEU PERDÃO     [F/A]
[Bb]DÁ-ME UM NOVO CORAÇÃO        [Csus]                        [C]

[F]DÁ-ME UM CORAÇÃO IGUAL AO TEU,         [F/A]             [Bb]
[Gm7] MEU MESTRE[C]
[F]DÁ-ME UM CORAÇÃO IGUAL AO TEU[Eb/G]       [F/A]             [Bb]
CORAÇÃO DIS[Csus]POSTO A OB[C/Bb]EDECER          [Am7]      [Dm7]
CUMPRIR [Am7]TODO O TEU QUERER                    [Dm7]
[Gm7]DÁ-ME UM CORAÇÃO IGUAL AO[Bb/C] TEU
[→ Intro]

SE TU OLHARES [Bb]SENHOR   PRA DENTRO DE MIM                                      [F]
NADA ENCONTRARÁ [Gm7]DE BOM                      [C]
MAS UM DE[Bb]SEJO EU TENHO            [C/Bb]
DE SER [F]TRANSFO[C/E]RMADO           [Dm7]
PRECISO [Gm7]TANTO DO TEU PERDÃO     [F/A]
[Bb]DÁ-ME UM NOVO CORAÇÃO        [Csus]                        [C]

[F]DÁ-ME UM CORAÇÃO IGUAL AO TEU,         [F/A]             [Bb]
[Gm7] MEU MESTRE[C]
[F]DÁ-ME UM CORAÇÃO IGUAL AO TEU[Eb/G]       [F/A]             [Bb]

CORAÇÃO DIS[Csus]POSTO A OB[C/Bb]EDECER          [Am7]      [Dm7]
CUMPRIR [Am7]TODO O TEU QUERER                    [Dm7]
[Gm7]DÁ-ME UM CORAÇÃO IGUAL AO[Bb/C] TEU                    [F]

[Todos os instrumentos – dinâmica forte]
ENSI[C/E]NA-ME A AMAR O MEU [C]IRMÃO                  [Dm7]
A OLHAR COM[C] TEUS OLHOS, PERDOAR COM TEU PERDÃO                  [F]
[Bb]ENCHE-ME COM TEU ESPÍRITO   [C/Bb]
[Am]ENDIREITA OS MEUS CAMIN[Dm7]HOS, OH DEUS                 [C]       [Bb]
DÁ-ME UM NOVO CORAÇÃ[Bb/C]O          [F]
[Bb]ENCHE-ME COM TEU ESPÍRITO   [C/Bb]
[Am]ENDIREITA OS MEUS CAMIN[Dm7]HOS, OH DEUS                 [C]       [Bb]
DÁ-ME UM NOVO CORAÇÃ[Bb/C]O           [C/D]                      [D]

[G]DÁ-ME UM CORAÇÃO IGUAL AO TEU,         [G/B]               [C]
[Am7]MEU MESTRE [D]
[G]DÁ-ME UM CORAÇÃO IGUAL AO TE[F/A]U       [G/B]             [C]
CORAÇÃO[Dsus] DISPOSTO [D/C]A OBEDECER     [Bm7]        [Em7]
CUMPRIR [Bm7]TODO O TEU QUERER                   [Em7]
[Am7]DÁ-ME UM CORAÇÃO IGUAL AO [C/D]TEU                     [G]

CORAÇÃO[Dsus] DISPOSTO [D/C]A OBEDECER     [Bm7]        [Em7]
CUMPRIR [Bm7]TODO O TEU QUERER                   [Em7]
[Am7]DÁ-ME UM CORAÇÃO IGUAL AO [C/D]TEU                     [G]$c$, tom = 'F', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Coração Igual ao Teu';
-- Cânticos: Corpo e Família  (tom A, confiança alta)
update louvor.musicas set cifra = $c$[Somente teclado]

Recebi um[A] novo coração [D/A]do Pai           [A]       [E/G#]

Coração [F#m7]regenerado, [C#m7]coração tran[D9]sformado,     [A/C#]

Coração [G]que é inspirado por [D/F#]Jesus.         [Esus]

[Todos os instrumentos - dinâmica suave]

Como fruto [A]deste novo cora[D/A]ção           [A]       [E/G#]

Eu decla[F#m7]ro a paz de Cristo,[C#m7]

Te abençôo me[D]u irmão,        [A/C#]

Precios[G]a é a nossa[D/F#] comunhão.      [Esus]

[Todos os instrumentos - dinâmica forte]
Somos corpo e[A] assim bem [D/F#]ajustados,         [E/G#]

Tota[C#7/F]lmente ligad[F#m7]os, unido[D]s, vivendo [Bm]em amor          [E]

Uma família [A]sem qualquer [D/F#]falsidade         [E/G#]

Vive[C#7]ndo a verdade,[F#m7]

Expressando a[D] glória do [Bm]Senhor.          [E4]

Uma família [A]vivendo o[D/F#] compromisso        [E/G#]

Do gr[C#7]ande amor de Cristo,    [F#m7]

Eu preciso [D]de ti que[Bm7]rido [E]irmão.    [A]

[E/G#]Preci [F#m7] oso és para mi[D]m querido [E]irmão,     [A]     [D/A]     [A]   [E]

[Todos os instrumentos - dinâmica média]

Recebi um[A] novo coração [D/A]do Pai           [A]       [E/G#]

Coração [F#m7]regenerado, [C#m7]coração tran[D9]sformado,     [A/C#]

Coração [G]que é inspirado por [D/F#]Jesus.         [Esus]

Como fruto [A]deste novo cora[D/A]ção           [A]       [E/G#]

Eu decla[F#m7]ro a paz de Cristo,[C#m7]

Te abençôo me[D]u irmão,        [A/C#]

Precios[G]a é a nossa[D/F#] comunhão.      [Esus]

[Todos os instrumentos - dinâmica forte]
Somos corpo e[A] assim bem [D/F#]ajustados,         [E/G#]

Tota[C#7/F]lmente ligad[F#m7]os, unido[D]s, vivendo [Bm]em amor          [E]

Uma família [A]sem qualquer [D/F#]falsidade         [E/G#]

Vive[C#7]ndo a verdade,[F#m7]

Expressando a[D] glória do [Bm]Senhor.          [E4]

Uma família [A]vivendo o[D/F#] compromisso        [E/G#]

Do gr[C#7]ande amor de Cristo,    [F#m7]

Eu preciso [D]de ti que[Bm7]rido [E]irmão.    [A]

[E/G#]Preci [F#m7] oso és para mi[D]m querido [E]irmão,     [A]

Eu preciso [D]de ti que[Bm7]rido [E]irmão.    [A]

[E/G#]Preci [F#m7] oso és para mi[D]m querido [E]irmão      [A]$c$, tom = 'A', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Corpo e Família';
-- Cânticos: Correrei  (tom E, confiança baixa)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica forte]
[Intro (2x)]
[F#m7(11)]  [G#m7(11)]   [A9]    [B9]
Pois [F#m7(11)]Nada vai me separ[G#m7(11)]ar do teu amor[A9]
[B9]Senhor

Pois Nad[F#m7(11)]a vai me separar[G#m7(11)] do teu amor  [A9]
[B9]Senhor

Corre[E9]rei pra te encontrar Sen[B9/D#]hor
Cantar[C#m]ei pra sempre o teu amor     [A9]
E com gr[E/G#]atidão eu louvarei [B9]ao Deus que me   [C#m7]          [B9]
[A] amou

[E9]Poderoso,    [B/D#]Deus de salvação
[C#m7]   Quero estar em sua casa
[A9]  E com gratidão,      [F#m7(11)] te adorarei    [E9]

[E9]Tua morte,   a[B/D#] vida me deu
[C#m7]   Teu amor incomparável
[A9]  Não a outro[F#m7(11)]       que eu queira mai[E9]s

Pois[F#m7(11)] nada vai me sepa[G#m7(11)]rar do teu [A9]amor Senhor   [B9]

Cor[E9]rerei pra te encontrar[B9] senhor
Canta[C#m7]rei pra sempre o [A9]teu amor
E com [E/G#]gratidão eu louvarei ao Deus[B9]          [C#m7]
Que me [B9]amou      [A9]

[E9]Tua morte,   a[B/D#] vida me deu
[C#m7]   Teu amor incomparável
[A9]  Não a outro[F#m7(11)]       que eu queira mai[E9]s

Pois[F#m7(11)] nada vai me sepa[G#m7(11)]rar do teu [A9]amor Senhor   [B9]

Cor[E9]rerei pra te encontrar[B9] senhor
Canta[C#m7]rei pra sempre o [A9]teu amor
E com [E/G#]gratidão eu louvar[B9]ei ao [C#m7]Deus que [B9]me [A9]amou
Cor[E9]rerei pra te encontrar[B9] senhor
Canta[C#m7]rei pra sempre o [A9]teu amor
E com [E/G#]gratidão eu louvar[B9]ei ao Deus que me[C#m7]              [B9]
[A9]amou
Ao Deus [C#m7]que me amo[B9]u   [A9]
Ao Deus [C#m7]que me amo[B9]u   [A9]$c$, tom = 'E', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Correrei';
-- Cânticos: Creio que tu és a cura  (tom F, confiança alta)
update louvor.musicas set cifra = $c$[Somente teclado]
Me esc[F]utas quando clamo
E aca[Bb9]lma o meu pensar[C9]         [F]
Me [F]levas [C/E]pelo  fog[Dm]o
Curan[Bb9]do todo meu ser           [C9]
Conf[Gm7]io       [F/A]em     [Bb9]Ti, co[Gm7]nfio [Bb9]   em[C9]  Ti

[F]  Creio que Tu és a cura
[Dm]  Creio que és tudo para mim           [Bb9]     [C9]     [Bb/D]      [C/E]
[F]  Creio que tu és a vida
[Dm]  Creio que não há outro igual a Ti     [C9]         [Bb9]     [C9]
Jes[Dm]us, eu pre[C/E]ciso de Ti [F]

[Todos os instrumentos - dinâmica suave]
Me esc[F]utas quando clamo
E aca[Bb9]lma o meu pensar[C9]         [F]
Me [F]levas [C/E]pelo  fog[Dm]o
Curan[Bb9]do todo meu ser           [C9]
Conf[Gm7]io       [F/A]em     [Bb9]Ti, co[Gm7]nfio [Bb9]   em[C9]  Ti

[Todos os instrumentos - dinâmica forte]
[F]  Creio que Tu és a cura
[Dm]  Creio que és tudo para mim           [Bb9]     [C9]     [Bb/D]      [C/E]
[F]  Creio que tu és a vida
[Dm]  Creio que não há outro igual a Ti     [C9]         [Bb9]     [C9]
Jes[Dm]us, eu precis[C/E]o de Ti    [Bb9]     [C9]     [Bb/D]      [C/E]

[Somente teclado e violão]
[Dm]  Nada é im[C/E]possível para[F] Ti
[Dm]  Nada é im[C/E]possível     [F]
[Dm]  Nada é im[C/E]possível para[F] Ti        [Bb9]
Tens o meu mundo em tuas [C9]mãos

[Todos os instrumentos - crescendo]
[Dm]  Nada é im[C/E]possível para[F] Ti
[Dm]  Nada é im[C/E]possível     [F]
[Dm]  Nada é im[C/E]possível para[F] Ti        [Bb9]
Tens o meu mundo em tuas [C9]mãos

[Todos os instrumentos - dinâmica forte]
[F]  Creio que Tu és a cura
[Dm]  Creio que és tudo para mim           [Bb9]     [C9]     [Bb/D]      [C/E]
[F]  Creio que tu és a vida
[Dm]  Creio que não há outro igual a Ti     [C9]         [Bb9]     [C9]
Jes[Dm]us, eu pre[C/E]ciso de Ti   [Bb9]     [C9]
  Não há [Bb/D]outro igu[C/E]al a Ti     [Bb9]     [C9]
Jes[Dm]us, eu pre[C/E]ciso de Ti    [Bb9]                 [F]$c$, tom = 'F', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Creio que tu és a cura';
-- Cânticos: Cremos  (tom G, confiança alta)
update louvor.musicas set cifra = $c$[Somente teclado]
[Intro]
[G]   [G/B]   [Em9]   [D] [G/B]   [C9]   [G/B]   [Am7]

Cremos no [G]Pai, nosso Senhor  [G/B]
Cremos em [Em9]Cristo, nosso redentor [D]               [G/B]            [C9]
Cremos no Espírito Santo, nosso cons[G/B]olador                  [Am7]

[Todos – Dinâmica leve]
Nos reunimo[G]s em comunhão     [G/B]
No partilha[Em9]r, no vinho e [D]pão              [G/B]          [C9]
Tua palavr[G/B]a nos aponta a di[Am7]reção

[Todos – Dinâmica de crescimento]
Em contínua[C9] ação       [D]            [Em9]
Tornaremos Teu nome conhecido e  [C9]
Desejado En[Em7]tre as [D]nações   [G/B]             [C]

[Todos – Dinâmica forte]
O Justo em [G]carne se fez nosso sacrifício        [G/B]              [C9]
E mesmo sen[Em]do Deus                           [D]
Não se apegou[G/B] à Sua [C9]Glória
Bebeu da ir[Em]a do Pai e pra nos tornar [D]belos   [G/B]      [C9]
Abriu mão [Em]da Sua beleza                         [D]
[G/B]Mas a morte [C9]Ele venceu

[Todos – Dinâmica leve]
Ressuscitou! (Ress[Em9]ucitou!)                 [C9]
Ressuscitou! (Ressucit[G]ou!)                 [Bm]

[Todos – Dinâmica de crescimento]
Em contínua[C9] ação       [D]            [Em9]
Tornaremos Teu nome conhecido e  [C9]
Desejado En[Em7]tre as [D]nações   [A7]             [C9]

[Todos – Dinâmica forte]
O Justo em [G]carne se fez nosso sacrifício        [G/B]              [C9]
E mesmo sen[Em]do Deus                           [D]
Não se apegou[G/B] à Sua [C9]Glória
Bebeu da ir[Em]a do Pai e pra nos tornar [D]belos   [G/B]      [C9]
Abriu mão [Em]da Sua beleza                         [D]
[G/B]Mas a morte [C9]Ele venceu

[Piano – à Capela]
O Justo em [G]carne se fez nosso sacrifício        [G/B]              [C9]
E mesmo sen[Em]do Deus                           [D]
Não se apegou[G/B] à Sua [C9]Glória
Bebeu da ir[Em]a do Pai e pra nos tornar [D]belos   [G/B]      [C9]
[Todos – Dinâmica de crescimento]
Abriu mão [Em]da Sua beleza                         [D]
[G/B]Mas a morte [C9]Ele venceu

[Todos – Dinâmica forte]
Ressuscitou e volt[Em]ará!                  [C9]
Ressuscitou e volta[G]rá!                  [Bm]
Ressuscitou e volt[Em]ará!                  [C9]
Ressuscitou e volta[G]rá!                  [Bm]$c$, tom = 'G', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Cremos';
-- Cânticos: De todas as Tribos  (tom D, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica forte]
[Intro (2x)]
[D]    [A/D]     [G/D]    [A/D]

[D]De todas as tr[A/D]ibos, po[G/D]vos e raça[A/D]s
[D]Muitos vi[A/D]rão Te louvar[G/D]
De ta[D]ntas culturas, [A/D]língua[G/D]s e nações       [A/D]
No tem[Em]po e no espaço[C], virão[G] Te adorar   [G/A]

Bendit[D]o seja sempre o [A/D]cordeiro          [G2]
[Bm]Filho de [Bm7/A]Deus, ra[G]iz de Davi  [G/A]
Bendito[D] seja o Seu santo [A/D]nome     [G2]
[Bm]Cristo Jes[Bm7/A]us     pre[G]sen[A]te aqui
[→ Intro]

[Todos os instrumentos – dinâmica suave]
Remido[D]s, comprados, gran[A/D]de multid[G/D]ão              [A/D]
[D]Muitos vi[A/D]rão Te louvar[G/D]
[D]Povo escolhi[A/D]do, Teu reino [G/D]e nação     [A/D]
No [Em]tempo e no espaço, [C]virão Te [G]adorar        [G/A]        [A11]       [A7]

[Todos os instrumentos – dinâmica forte]
Bendit[D]o seja sempre o [A/D]cordeiro          [G2]
[Bm]Filho de [Bm7/A]Deus, ra[G]iz de Davi  [G/A]
Bendito[D] seja o Seu santo [A/D]nome     [G2]
[Bm]Cristo Jes[Bm7/A]us     pre[G]sen[A]te aqui
[→ Intro]

[Todos os instrumentos – dinâmica suave]
E a nós [D]só nos cab[A/D]e tud[G/D]o dedicar   [A/D]
Ofer[D]tas suaves [A/D]ao Senhor      [G/D]
[D]Dons e tal[A/D]entos queremo[G/D]s consagrar      [A/D]
E a [Em]vida no Te[C]u altar [G]para o Teu louvor  [G/A]        [A11]       [A7]

[Somente violão]
Bendit[D]o seja sempre o [A/D]cordeiro          [G2]
[Bm]Filho de [Bm7/A]Deus, ra[G]iz de Davi  [G/A]
Bendito[D] seja o Seu santo [A/D]nome     [G2]

[Instrumentos crescendo – dinâmica forte]
[Bm]Cristo Jes[Bm7/A]us     pre[G]sen[A]te aqui [D]       [G/B]      [A/C#]

Bendit[D]o seja sempre o [A/D]cordeiro          [G2]
[Bm]Filho de [Bm7/A]Deus, ra[G]iz de Davi  [G/A]
Bendito[D] seja o Seu santo [A/D]nome     [G2]

[Bm]Cristo Jes[Bm7/A]us     pre[G]sen[A]te aqui [D]
[Bm]Cristo Jes[Bm7/A]us     pre[G]sen[A]te aqui [D]
[Bm]Cristo Jes[Bm7/A]us     pre[G]sen[A]te aqui [D]$c$, tom = 'D', tom_revisar = false where categoria = 'Cânticos' and titulo = 'De todas as Tribos';
-- Cânticos: Desde os confins da terra  (tom E, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos]
[Intro]
[E]    [B4]  [B]    [C#m7]     [A]

Desde os confins [E]da Terra

No mais profun[B4]do mar        [B]

Nas al[C#m7]turas dos céus

Louvad[A9]o És

Dentro dos cor[E]ações

Em meio a um[B4] clamor      [B]

Nasce esta[C#m7] canção      [B]

E os povo[A9]s cantam[B]

[E9]   Por[F#m] to    [E/G#]da e     [A9]   te[B11]rnidade

[E9]    [E/G#]   Tu serás[A9] ado[B11]rado

[C#m7] Gran [A9]  de[B11] Deus

[E9]   [E/G#]Exaltado [A9]nas naçõ[B11]es

[E9]     [E/G#] Senhor da [A9]criaç[B11]ão

[C#m7]Gran  [A9] de [B11]  Deus

[E/G#]Seja lou[A9]vado    [B]

[Somente teclado e violão – bateria marcando pratos]
Desde os confins [E]da Terra

No mais profun[B4]do mar        [B]

Nas al[C#m7]turas dos céus

Louvad[A9]o És

[Todos os instrumentos – dinâmica forte]
Dentro dos cor[E]ações

Em meio a um[B4] clamor      [B]

Nasce esta[C#m7] canção      [B]

E os povo[A9]s cantam[B]

[E9]   Por[F#m] to    [E/G#]da e     [A9]   te[B11]rnidade

[E9]    [E/G#]   Tu serás[A9] ado[B11]rado

[C#m7] Gran [A9]  de[B11] Deus

[E9]   [E/G#]Exaltado [A9]nas naçõ[B11]es

[E9]     [E/G#] Senhor da [A9]criaç[B11]ão

[C#m7]Gran  [A9] de [B11]  Deus

[E/G#]Seja lou[A9]vado    [B]

[Somente teclado]
Desde os confins [E]da Terra

No mais profun[B4]do mar        [B]

Nas al[C#m7]turas dos céus

Louvad[A9]o És$c$, tom = 'E', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Desde os confins da terra';
-- Cânticos: Deus de Milagres  (tom A, confiança alta)
update louvor.musicas set cifra = $c$[Somente teclado]
[INTRO]
[C#m7(13)]     [D9(13)]     [C7M(9)]
                  [D/F#]    [D]       [A4]  [A]

QUEM É ESTE QUE FAZ [A]O MAR SE ACALMAR                                  [D/A]          Bm7                                     C#m7(13)
E A TEMPESTADE OBEDECE A SUA VOZ
QUEM É ESTE QUE[F#m7] ANDA SOBRE AS ÁGUAS                           [F#m7/E]
E POR ONDE [Bm7]PASSA TUDO PODE TRANSFORMAR                            [E/G#]

QUEM É ESTE QUE [A]TODAS AS COISAS PODE VER                            [Bm7]     D2                                      E
E O CORAÇÃO DO HOMEM SONDAR                          F#m7        F#m7/E         C#m7   D
QUEM É ESTE QUE CURA AS DOEN - ÇAS
E O CORPO [Bm7]E ALMA PODE RESTAURAR                                        [E]

[Todos os instrumentos – dinâmica suave]
O SEU NOME É JES[Bm7]US O FILHO DE DEUS    [C#m7]
MORREU NA[D2] CRUZ EM MEU LUGAR                               [E]
MAS A MORTE VENC[D]EU E RESSUSCITOU                    [A/C#]
[F#m7]IGUAL AO MEU[E/G#] DEUS NÃ[D/A]O HÁ                [Bm7]     [Bm7/A]        [E/G#]

[Todos os instrumentos – dinâmica forte]
[D/E]O MEU DEUS É [A]UM DEUS DE MILAGRES                            [Asus]
NÃO HÁ LIMITES PARA O [A]SEU PODER AGIR       [C#7]                    [F#m]
REALIZA O [D]IMPOSSÍVEL             [E/D]
PARA ELE NADA [C#m7]É TÃO DIFICIL                    [F#sus]             [F#]
E O MAIOR [Bm7]MILAGRE JÁ OPEROU EM   [D/E]MIM               [Fdim]       [F#m7]
E O MAIOR [Bm7]MILAGRE QUER OPERAR  EM [D/E]TI                       [E]

[Todos os instrumentos – dinâmica suave]
    [Bm7]  [Bm7/A]    [E/G#]   [Em/G]   [D/F#]      [E]

QUEM É ESTE QUE [A]FECHA A BOCA DOS LEÕES                           [Bm7]
E NA FORNALHA ARD[D2]ENTE PODE PASSEAR                                  [E]
QUEM É ESTE QUE[F#m7] RESSUSCITA OS MORTOS                        [F#m7/E]
E UMA NOVA VID[Bm7]A FAZ O HOMEM EXPERIMENTAR                                 [E/G#]

QUEM É ESTE QUE ABRE[A] AS PORTAS DAS PRISÕES                               [Bm7]
E EM LIBERDADE FAZ SEU[D2]S SERVOS CAMINHAR                                         [E]
QUEM É ESTE QUE [F#m7]DIZ VENHO SEM DEMO[F#m7/E]RA              [C#m7]       [D]
PRA MINHA AMADA NOIVA BUSCA[Bm7]R                                   [E]

O SEU NOME É JES[Bm7]US O FILHO DE DEUS    [C#m7]
MORREU NA[D2] CRUZ EM MEU LUGAR                               [E]
MAS A MORTE VENC[D]EU E RESSUSCITOU                    [A/C#]
[F#m7]IGUAL AO MEU[E/G#] DEUS NÃ[D/A]O HÁ                [Bm7]     [Bm7/A]        [E/G#]

[Todos os instrumentos – dinâmica forte]
[D/E]O MEU DEUS É [A]UM DEUS DE MILAGRES                            [Asus]
NÃO HÁ LIMITES PARA O [A]SEU PODER AGIR       [C#7]                    [F#m]
REALIZA O [D]IMPOSSÍVEL             [E/D]
PARA ELE NADA [C#m7]É TÃO DIFICIL                    [F#sus]             [F#]
E O MAIOR MIL[Bm7]AGRE JÁ OPEROU EM   MIM[D/E]                 [Fdim]       [F#m7]
E O MAIOR [Bm7]MILAGRE QUER OPERAR  EM [D/E]TI                       [E]

       [Bm7]     [Bm7/A]        [E/G#]

[D/E]O MEU DEUS É [A]UM DEUS DE MILAGRES                            [Asus]
NÃO HÁ LIMITES PARA O [A]SEU PODER AGIR       [C#7]                    [F#m]
REALIZA O [D]IMPOSSÍVEL             [E/D]
PARA ELE NADA [C#m7]É TÃO DIFICIL                    [F#sus]             [F#]
E O MAIOR MIL[Bm7]AGRE JÁ OPEROU EM   MIM[D/E]               [Fdim]       [F#m7]
E O MAIOR MIL[Bm7]AGRE JÁ OPEROU EM   MIM[D/E]               [Fdim]       [F#m7]
E O MAIOR [Bm7]MILAGRE QUER OPERAR  EM [D/E]TI                       [E]

          [C9]          [A]$c$, tom = 'A', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Deus de Milagres';
-- Cânticos: Deus do Impossível  (tom F, confiança média)
update louvor.musicas set cifra = $c$[Intro (2x)]
[Dm7]   [Bb9]   [F/C]    [C]

[Somente teclado e violão]

Quando tudo diz [Bb9]que não
Sua voz me encoraja a prosseguir[F]
Quando tudo diz [Bb9]que não
Ou parece que o mar não vai se [F]abrir

[Todos os instrumentos - dinâmica suave]
Sei que não estou só    [Gm]
E o que dizes [Bb]sobre mim não pode se frustrar               [Dm]
Venha em meu favor      [Gm]
E cum[Bb9]pra em mim teu querer                  [C]

[Todos os instrumentos - dinâmica forte]
O Deus do impossível           [F]
Não desistiu de mim             [C]
Sua destra me sustenta e me faz pr[Gm]evalecer       [Bb]                  [C]

O Deus do impossível           [F]
Não desistiu de mim             [C]
Sua destra me sustenta e me faz pr[Gm]evalecer       [Bb]                  [C]

O Deus do impossível       [Bb]
O Deus do impossível      [Dm]

[Todos os instrumentos - dinâmica média]

Quando tudo diz [Bb9]que não
Sua voz me encoraja a prosseguir[F]
Quando tudo diz [Bb9]que não
Ou parece que o mar não vai se [F]abrir

Sei que não estou só    [Gm]
E o que dizes [Bb]sobre mim não pode se frustrar               [Dm]
Venha em meu favor      [Gm]
E cum[Bb9]pra em mim teu querer                  [C]

[Todos os instrumentos - dinâmica forte]
O Deus do impossível           [F]
Não desistiu de mim             [C]
Sua destra me sustenta e me faz pr[Gm]evalecer       [Bb]                  [C]

O Deus do impossível           [F]
Não desistiu de mim             [C]
Sua destra me sustenta e me faz pr[Gm]evalecer       [Bb]                  [C]

O Deus do impossível           [F]
Não desistiu de mim             [C]
Sua destra me sustenta e me faz pr[Gm]evalecer       [Bb]                  [C]

O Deus do impossível           [F]
Não desistiu de mim             [C]
Sua destra me sustenta e me faz pr[Gm]evalecer       [Bb]                  [C]

O Deus do imposs[Bb]ível
O Deus do imposs[Dm]ível                  [Gm]
O Deus do impossível           [F]$c$, tom = 'F', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Deus do Impossível';
-- Cânticos: Deus poderoso  (tom A, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica suave]
O nosso Deus é [A]poderoso pra [D/A]fazer           [A]           [E/G#]
Inf[F#m]initamente mais [C#m]do que tudo   [D]         [A/C#]
Do que tudo o [Bm]que pedimos,
[G]Do que tudo que pensamos          [D/F#]
Do que tudo[D] que sonhamos   [Esus]
[A]E esper[D/F#]amos

[Todos os instrumentos – dinâmica média]
O nosso Deus é [A]poderoso pra [D/A]mudar           [A]           [E/G#]
Sit[F#m]uações que nos afligem [C#m]todo dia          [D]      [A/C#]
ele faz o impo[Bm]ssível
Ressuscit[G]a até os mortos           [D/F#]
Não há nada [D]que o possa derrot[Esus]ar                [A]

[Todos os instrumentos – dinâmica forte]
Lance sua rede ao[D] mar,        [E/D]
Creia na pala[C#m]vra de Deus       [F#m]
Sinais[Bm] e maravilha[Esus]s ele hoje vai[A] fazer             [G/A]
Lance sua rede ao[D] mar,        [E/D]
Creia na pala[C#m]vra de Deus       [F#m]
[Bm]Tudo [A/C#]é possív[D]el ao[E] que crê

    [G]   [D/F#]   [Dm/F]    [E/G#]

[Todos os instrumentos – dinâmica média]
O nosso Deus é [A]poderoso pra [D/A]mudar           [A]           [E/G#]
Sit[F#m]uações que nos afligem [C#m]todo dia          [D]      [A/C#]
ele faz o impo[Bm]ssível
Ressuscit[G]a até os mortos           [D/F#]
Não há nada [D]que o possa derrot[Esus]ar                [A]

[Todos os instrumentos – dinâmica forte]
Lance sua rede ao[D] mar,        [E/D]
Creia na pala[C#m]vra de Deus       [F#m]
Sinais[Bm] e maravilha[Esus]s ele hoje vai[A] fazer             [G/A]
Lance sua rede ao[D] mar,        [E/D]
Creia na pala[C#m]vra de Deus       [F#m]
[Bm]Tudo [A/C#]é possív[D]el ao[E] que crê     [G/A]

[Somente violão e teclado]
Lance sua rede ao[D] mar,        [E/D]
Creia na pala[C#m]vra de Deus       [F#m]
Sinais[Bm] e maravilha[Esus]s ele hoje vai[A] fazer             [G/A]

[Todos os instrumentos – dinâmica forte]
Lance sua rede ao[D] mar,        [E/D]
Creia na pala[C#m]vra de Deus       [F#m]
[Bm]Tudo [A/C#]é possív[D]el ao[E] que crê    [A]    [E/G#]      [F#m]
[Bm]Tudo [A/C#]é possív[D]el ao[E] que crê    [A]    [E/G#]      [F#m]
[Bm]Tudo [A/C#]é possív[D]el ao[E] que crê    [A]$c$, tom = 'A', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Deus poderoso';
-- Cânticos: Deus, somente Deus  (tom A, confiança alta)
update louvor.musicas set cifra = $c$[Somente teclado e violão]
[A]Deus, somente [D/F#]Deus,     [E/G#]         [E/D]
Criou o mundo [A/C#]e o que nele[D] há,                [E4]     [E]
O ser que pode resp[F#m]irar,    existe[B/D#] pra mos[E]trar,   [E/D]          [A/C#]
A gl[Bm7]ória do Senhor.   [G]         [E7]

[Todos os instrumentos – dinâmica suave]
De[A]us, somente [D/F#]Deus, [E/G#]         [E/D]
Os seus mistérios [A/C#]pode re[D]velar,        [E4]     [E]
Os seus desígnios,[F#m] quem ja[F#m/E]mais um [B/D#]dia conheceu[E]  [E/D]       [A/C#]
Pois Deu[Bm7]s,   [E4]  somen[E]te é Deus. [D/A]       [A]

[Todos os instrumentos – dinâmica forte]
[A]Deus, somente [D/F#]Deus,   [E/G#]        [E/D]
Domina o [A/C#]trono [D]do unive[D#dim]r    [E4]so,   [E]
Que [E/D]a voz da criação[A/C#] se er[E/B]ga para dar   [F#/A#]        [F#]
[Bm7]Louvor    [E7]       somente a Deus.     [A]                  [D]    [D/E]     [E]

[Todos os instrumentos – dinâmica suave]
[A]Deus, somente [D/F#]Deus,     [E/G#]        [E/D]
Eternamente[A/C#] em nós há de [D]inspirar,            [E4]     [E]
A alegria [F#m]     [F#m/E] de          [B/D#]adorar, [E]desejo[E/D] de ex[A/C#]altar,
A [Bm7]Deus, [E4]some[E]nte a Deus. [D/A]       [A]      [D/E]

[Todos os instrumentos – dinâmica forte]
[A]Deus, somente [D/F#]Deus,   [E/G#]        [E/D]
Domina o [A/C#]trono [D]do unive[D#dim]r    [E4]so,   [E]
Que [E/D]a voz da criação[A/C#] se er[E/B]ga para dar   [F#/A#]        [F#]
[Bm7]Louvo[E7]r           somente a Deus.[A]                [D/F#]        [E/G#]

[A]Deus, somente [D/F#]Deus,   [E/G#]        [E/D]
Domina o [A/C#]trono [D]do unive[D#dim]r    [E4]so,   [E]
Que [E/D]a voz da criação[A/C#] se er[E/B]ga para dar   [F#/A#]        [F#]
[Bm7]Louvor           some[E7]nte a Deus.       [A]           [D/A]     [A]$c$, tom = 'A', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Deus, somente Deus';
-- Cânticos: Digno é o Senhor  (tom G, confiança média)
update louvor.musicas set cifra = $c$[Somente teclado]
[Intro]
[C]    [G/B]   [Am]  [G/B]  [C]    [D]

Graças eu te dou Pai       [C]            [G/B]
Pelo preço que pagou  [C]      [D]   [G]
Sacrifício de amo[D/E]r   [Em]
Que me co[D6]mprou ungido [C]do Sen[Am]hor      [Am/G]        [D4]

[Todos os instrumentos – dinâmica suave]
Pelos cravos em tuas mãos[C]                   [G/B]
Graças eu te dou ó meu [C]Senhor  [D]               [G]
Lavou minha mente e coração            [D/E]     [Em]
Me deu pe[D]rdão, res[C]taurou-me a comu[Am]nhão        [G/B]     [D4]

[Todos os instrumentos – dinâmica forte]
[G]Digno é o Senhor,  [D/F#]  sobre [Am]o trono [G/B]está        [C]
[D]Soberan[D/C]o, Cria[G/B]--dor[C], vou sempre te[Am] adorar[G]      [D]
El[G]evo minhas mãos, ao Cr[D/F#]isto que [Am]venceu [G/B]       [C]
Cordeir[D]o de Deus mo[D/C]rreu por [G/B]mim                [C]     [D4]
Mas ressuscitou   [Am]       [G/B]        [C]
Digno é o Senhor  [Am]       [G/B]       [D]

[Todos os instrumentos – dinâmica suave]
Pelos cravos em tuas mãos[C]                   [G/B]
Graças eu te dou ó meu [C]Senhor  [D]               [G]
Lavou minha mente e coração            [D/E]     [Em]
Me deu pe[D]rdão, res[C]taurou-me a comu[Am]nhão        [G/B]     [D4]

[Todos os instrumentos – dinâmica forte]
[G]Digno é o Senhor,  [D/F#]  sobre [Am]o trono [G/B]está        [C]
[D]Soberan[D/C]o, Cria[G/B]--dor[C], vou sempre te[Am] adorar[G]      [D]
El[G]evo minhas mãos, ao Cr[D/F#]isto que [Am]venceu [G/B]       [C]
Cordeir[D]o de Deus mo[D/C]rreu por [G/B]mim                [C]     [D4]
Mas ressuscitou   [Am]       [G/B]        [C]
Digno é o Senhor  [Am]       [G/B]       [D]

[Somente teclado]
[G]Digno é o Senhor, [D/F#]   sobre[Am] o trono [G/B]está       [C]
[D]Soberan[D/C]o, Cria[G/B]--dor[C], vou sempre te[Am] adorar[G]      [D]

[Todos os instrumentos – dinâmica forte]
El[G]evo minhas mãos, ao Cr[D/F#]isto que [Am]venceu [G/B]       [C]
Cordeir[D]o de Deus mo[D/C]rreu por [G/B]mim                [C]     [D4]
Mas ressuscitou   [Am]       [G/B]        [C]
Digno é o Senhor  [Am]       [G/B]       [C]
Mas ressuscitou   [Am]       [G/B]        [C]
Digno é o Senhor  [Am]       [G/B]       [D]$c$, tom = 'G', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Digno é o Senhor';
-- Cânticos: Doce Nome  (tom G, confiança alta)
update louvor.musicas set cifra = $c$[Somente violão e teclado – dinâmica suave]
[Intro]
[G]   [D/F#]   [Em]   [C]
             [Am]   [D/C]   [Bm]   [Em]    [Am]   [A/C#]   [D]

Só De Ouvir Tua [G]Voz, E Sentir Teu[D/F#] Amor,

Só De Pronunc[Em]iar O Teu Nome,          [C]

Os Meus Med[Am]os Se Vão     [D/C]

Minha Dor Meu So[Bm]frer,                [Em]

Pois De Paz Tu [Am]Inundas[A/C#] Meu Ser             [C/D]

[Todos os instrumentos – dinâmica suave]
Só De Ouvir Tua [G]Voz, E Sentir Teu[D/F#] Amor,

Só De Pronunc[Em]iar O Teu Nome,          [C]

Os Meus Med[Am]os Se Vão     [D/C]

Minha Dor Meu So[Bm]frer,                [Em]

Pois De Paz Tu [Am]Inundas[A/C#] Meu Ser             [C/D]

[Todos os instrumentos – dinâmica forte]
Jesus,[G]       [G/B]Que Doce Nome,         [C]              [G/B]

Que [Am]Transforma Em Alegria O Meu [D/C]Triste Coração,        [Bm]             [C/D]

Jesus,[G]      [G/B]   Só O Teu Nome,   [C]        [G/B]

 É Capaz De[Am] Dar Ao Homem Salvação[C/D]                     [G]      [D]

[Todos os instrumentos – dinâmica suave]
Só De Ouvir Tua [G]Voz, E Sentir Teu[D/F#] Amor,

Só De Pronunc[Em]iar O Teu Nome,          [C]

Os Meus Med[Am]os Se Vão     [D/C]

Minha Dor Meu So[Bm]frer,                [Em]

Pois De Paz Tu [Am]Inundas[A/C#] Meu Ser             [C/D]

[Todos os instrumentos – dinâmica forte]
Jesus,[G]       [G/B]Que Doce Nome,         [C]              [G/B]

Que [Am]Transforma Em Alegria O Meu [D/C]Triste Coração,        [Bm]             [C/D]

Jesus,[G]         [G/B]Só O Teu Nome,      [C]        [G/B]

 É Capaz De[Am] Dar Ao Homem Salvação[C/D]                        [G]      [C/E]     [D/F#]

[Somente teclado e violão]
Jesus,[G]       [G/B]Que Doce Nome,         [C]              [G/B]

Que [Am]Transforma Em Alegria O Meu [D/C]Triste Coração,        [Bm]             [C/D]

[Todos os instrumentos – dinâmica forte]
Jesus,[G]         [G/B]Só O Teu Nome,      [C]        [G/B]

 É Capaz De[Am] Dar Ao Homem Salvação[C/D]                        [G]      [D/F#]      [Em]

 É Capaz De[Am] Dar Ao Homem Salvação[C/D]                        [G]      [D/F#]      [Em]

 É Capaz De[Am] Dar Ao Homem Salvação[C/D]                        [G]$c$, tom = 'G', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Doce Nome';
-- Cânticos: Eis-me Aqui  (tom E, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica forte]
[Intro (2x)]
[E]    [B]    [A9]

[Todos os instrumentos – dinâmica suave]
Como podes, [C#m]Senhor me am[A]ar tanto assim[E]                 [B]
Nos detalhe[C#m]s do Teu amor[A] cuidas de mim [B]
[C#m]Acha em mim [A]um cora[E]ção segund[B]o o Teu            [C#m]
[A]Que declare Tua salvação   [B]

[F#m]       Procura-me      [A] e encontra-me, Senhor             [E/B]
Eu quero Te buscar Tua glória[F#] eu quero ver                     [F#m]
Teus passos vou seguir,     viver o Teu[A] amor                       [E]
Impactar onde eu estiver     [F#]              [A]

[Todos os instrumentos – dinâmica forte]
Quero entrar em [E]Tua presença
E ouvir a [B]Tua voz chamando pelo meu nome       [F#]
[A]Eis-me aqui
Sei que o meu clam[E]or invade o céu
E o Te[B]u amor me satisfaz, Senhor        [F#]
Onde quer[A] que eu vá, sei que ao meu lado está
[→ Intro]

[Todos os instrumentos – dinâmica suave]
Como podes, [C#m]Senhor me am[A]ar tanto assim[E]                 [B]
Nos detalhe[C#m]s do Teu amor[A] cuidas de mim [B]
[C#m]Acha em mim [A]um cora[E]ção segund[B]o o Teu            [C#m]
[A]Que declare Tua salvação   [B]

[F#m]       Procura-me      [A] e encontra-me, Senhor             [E/B]
Eu quero Te buscar Tua glória[F#] eu quero ver                     [F#m]
Teus passos vou seguir,     viver o Teu[A] amor                       [E]
Impactar onde eu estiver     [F#]              [A]

[Todos os instrumentos – dinâmica forte]
Quero entrar em [E]Tua presença
E ouvir a [B]Tua voz chamando pelo meu nome       [F#]
[A]Eis-me aqui
Sei que o meu clam[E]or invade o céu
E o Te[B]u amor me satisfaz, Senhor        [F#]
Onde quer[A] que eu vá, sei que ao meu lado está

    [F#m7]    [E]   [B]   [A]    [F#m7]    [E]    [B]

[Somente teclado e violão]
[F#m]       Procura-me      [A] e encontra-me, Senhor             [E/B]
Eu quero Te buscar Tua glória[F#] eu quero ver                     [F#m]
Teus passos vou seguir,     viver o Teu[A] amor                       [E]
Impactar onde eu estiver     [F#]              [A]

[Todos os instrumentos – dinâmica forte]
Quero entrar em [E]Tua presença
E ouvir a [B]Tua voz chamando pelo meu nome       [F#]
[A]Eis-me aqui
Sei que o meu clam[E]or invade o céu
E o Te[B]u amor me satisfaz, Senhor        [F#]
Onde quer[A] que eu vá, sei que ao meu lado está

[E]Quero entrar em Tua presença
E ouvir a [B]Tua voz chamando pelo meu nome       [F#]
[A]Eis-me aqui
Sei que o meu clam[E]or invade o céu
E o Te[B]u amor me satisfaz, Senhor        [F#]
Onde quer[A] que eu vá, sei que ao meu lado está

    [E]   [B]   [F#]   [A]$c$, tom = 'E', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Eis-me Aqui';
-- Cânticos: Ele vem  (tom G, confiança alta)
update louvor.musicas set cifra = $c$[Intro]
[G]  [D/F#]  [Am(9)] [C]  [G]  [C/E]  [D/F#]

[Somente violão e teclado]
Ele vem, [G]vem me buscar            [D]
Eu quero ir com [C]ele morar             [G]     [C/E]      [D/F#]
Quanto tempo ser[G]á que vai demorar?                   [D]
Oh, meu Jesus, com[Am9]o eu quero          [Em]
Te abraçar  [C]    [G]   [D/F#]

[Todos os instrumentos – dinâmica suave]
[G]Vou andar em ruas de ouro
[D]Receber um lindo tesouro
Face a face [Am9]o verei e me[Em] prostrarei          [C]
Diante do eterno [G/D]rei     [D]

[G]Santo, santo, santo, santo
[D]Para sempre eu cantarei
E [Am9]vive[Em]rei exaltando, adorando, [C]
louvando na nova Jerusa[D]lém
[→ Intro]

Ele vem, [G]vem me buscar            [D]
Eu quero ir com [C]ele morar             [G]     [C/E]      [D/F#]
Quanto tempo ser[G]á que vai demorar?                   [D]
Oh, meu Jesus, com[Am9]o eu quero          [Em]
Te abraçar  [C]    [G]   [D/F#]

[G]Vou andar em ruas de ouro
[D]Receber um lindo tesouro
Face a face o[Am9] verei e [Em]me prostrarei           [C]
Diante do eterno [G/D]rei   [D]
[G]Santo, santo, santo, santo
[D]Para sempre eu cantarei

E [Am9]vive[Em]rei exaltando, adorando, [C]
louvando na nova Jerusa[D]lém               [G]    [C/E]     [D/F#]

[Somente teclado e violão]
[G]Vou andar em ruas de ouro
[D]Receber um lindo tesouro
Face a face [Am9]o verei e [Em]me prostrarei         [C]

[Todos os instrumentos – crescendo]
Diante do eterno re[G/D]i      [D]

[C/E]Santo, santo, santo, santo            [D/F#]
Para sempre eu cantarei          [G/B]

E [Am9]vive[Em]rei exaltando, adorando, [C]
louvando na nova Jerusa[D]lém               [C]        [G]$c$, tom = 'G', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Ele vem';
-- Cânticos: Em espírito  (tom F#m, confiança baixa)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica suave]
[Intro]
[A]  [E/A]  [D/A] [E/A]

      Em Espírit[A]o, e em verdade       [E/A]

      Te ador[D/A]amos,     Te adoramos   [A]          [E/A]

      Em Espírit[A]o, e em verdade       [E/A]

      Te ador[D/A]amos,     Te adoramos   [A]          [E/A]

      Rei dos reis [F#m]     [F#m/F]        e Sen[F#m/E]hor    [F#m/Eb]

      Te entregamos[D] nosso vive[E]r          [A]         [E/G#]

      Rei dos reis[F#m]     [F#m/F]         e Se[F#m/E]nhor   [F#m/Eb]

      Te entregamos  [D]     [A/C#]  nosso[Bm]    viver       [E]

[Todos os instrumentos – dinâmica forte]
           Prá Te adorar óh [D]Rei dos reis           [E]

           Foi que eu nasci óh [D/F#]Rei Jesus       [E/G#]

          Meu prazer é[C#/F]   Te   louvar, me[F#m]u prazer é estar[F#m/E]        [D]

           Nós Átr[Esus]ios do Senhor,  [A]

           Meu prazer é[C#/F] viver na[F#m] casa [F#m/E]de Deus   [D]

           Onde flui [E]o amor   [A]       [E/A]       [D/A]     [E/A]

[Todos os instrumentos – dinâmica suave]
      Em Espírit[A]o, e em verdade       [E/A]

      Te ador[D/A]amos,     Te adoramos   [A]          [E/A]

      Em Espírit[A]o, e em verdade       [E/A]

      Te ador[D/A]amos,     Te adoramos   [A]          [E/A]

      Rei dos reis [F#m]     [F#m/F]        e Sen[F#m/E]hor    [F#m/Eb]

      Te entregamos[D] nosso vive[E]r          [A]         [E/G#]

      Rei dos reis[F#m]     [F#m/F]         e Se[F#m/E]nhor   [F#m/Eb]

      Te entregamos  [D]     [A/C#]  nosso[Bm]    viver       [E]

[Todos os instrumentos – dinâmica forte]
           Prá Te adorar óh [D]Rei dos reis           [E]

           Foi que eu nasci óh [D/F#]Rei Jesus       [E/G#]

          Meu prazer é[C#/F]   Te   louvar, me[F#m]u prazer é estar[F#m/E]        [D]

           Nós Átr[Esus]ios do Senhor,  [A]

           Meu prazer é[C#/F] viver na[F#m] casa [F#m/E]de Deus   [D]

           Onde flui [E]o amor   [A]       [A/C#]

[Somente violão – bateria marcando prato]
           Prá Te adorar óh [D]Rei dos reis           [E]

           Foi que eu nasci óh [D/F#]Rei Jesus       [E/G#]

[Todos os instrumentos – dinâmica forte]
          Meu prazer é[C#/F]   Te   louvar, me[F#m]u prazer é estar[F#m/E]        [D]

           Nós Átr[Esus]ios do Senhor,  [A]

           Meu prazer é[C#/F] viver na[F#m] casa [F#m/E]de Deus   [D]

           Onde flui [E]o amor   [A]       [E/A]       [D/A]

           Ministrand[E]o o louvo[A]r      [E/A]       [D/A]

           Ministrand[E]o o louvo[A]r$c$, tom = 'F#m', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Em espírito';
-- Cânticos: Em nome do Senhor Jesus  (tom D, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica suave]
[Intro]
[D]   [C#]   [F#m]   [Em]     [A7]    [D9]   [G/A]

Em nome [D]do Senh[C#]or Jesus  quero me[F#m] entr[B]egar                 [Em]
Pra sem[A7]pre ao meu Deus.       [D9]      [G/A]
Eu se[D9]i que ten[C#7]tações virão    [F#m7]
Mas Cris[B7]to já venceu mor[Em7]rendo [A7]em meu lugar.               [D]

[Todos os instrumentos – dinâmica forte]
Ag[G]ora por todo[A/G] meu caminho     [F#m]
Não vou[B] ficar sozinho co[Em7]nfio no Sen[A7]hor.         [D]    [D7]
Entr[G]ego a Ele[G/A] o meu futuro    [F#m]
Pois sei [B]que estou seguro       [Em]
[A7]Nas promessas do meu Deus.[D9]                 [G/A]

[Todos os instrumentos – dinâmica média]
Em nome [D]do Senh[C#]or Jesus  quero me[F#m] entr[B]egar                 [Em]
Pra sem[A7]pre ao meu Deus.       [D9]      [G/A]
Eu se[D9]i que ten[C#7]tações virão    [F#m7]
Mas Cris[B7]to já venceu mor[Em7]rendo [A7]em meu lugar.               [D]

[Todos os instrumentos – dinâmica forte]
Ag[G]ora por todo[A/G] meu caminho     [F#m]
Não vou[B] ficar sozinho co[Em7]nfio no Sen[A7]hor.         [D]    [D7]
Entr[G]ego a Ele[G/A] o meu futuro    [F#m]
Pois sei [B]que estou seguro       [Em]
[A7]Nas promessas do meu Deus.           [D9]

Ag[G]ora por todo[A/G] meu caminho     [F#m]
Não vou[B] ficar sozinho co[Em7]nfio no Sen[A7]hor.         [D]    [D7]
Entr[G]ego a Ele[G/A] o meu futuro    [F#m]
Pois sei [B]que estou seguro       [Em]
[A7]Nas promessas do meu Deus.           [G]     [Gm]     [D7+]$c$, tom = 'D', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Em nome do Senhor Jesus';
-- Cânticos: Em teus braços  (tom D, confiança baixa)
update louvor.musicas set cifra = $c$[Intro (2x)]
[G7+]   [G7+]   [D7+]   [D7+]

[G7+]    Seguro estou nos braços
Daquele que nunca me deixou                     [D7+]
[G7+]    Seu amor perfeito sempre esteve
Repousado em mim               [D7+]

E se eu passar pel[Bm]o vale
Acharei conforto em [G7+]Teu amor            [Gm6]
Pois eu sei que és aquele [F#m7]
Que me guarda, me guardas                [G7+]       [A]

Em Teus braços é meu descanso[G7+]
Em Teus braços é meu descanso[D7+]
Em Teus braços é meu descanso[G7+]
Em Teus braços é meu descanso[D7+]

[G7+]    Seguro estou nos braços
Daquele que nunca me deixou                     [D7+]
[G7+]    Seu amor perfeito sempre esteve
Repousado em mim               [D7+]

E se eu passar pel[Bm]o vale
Acharei conforto em [G7+]Teu amor            [Gm6]
Pois eu sei que és aquele [F#m7]
Que me guarda, me guardas                [G7+]       [A]

Em Teus braços é meu descanso  [G7+]
Em Teus braços é meu descanso[D7+]
Em Teus braços é meu descanso[G7+]
Em Teus braços é meu descanso[D7+]

[Interludio (2x)]
[G7+]   [G7+]   [D7+]   [D7+]

[G7+]       Recaio em Tua graça
[D7+]       Recaio de novo em Tuas mãos
[G7+]       Recaio em Tua graça
[D7+]       Recaio de novo em Tuas mãos

E se eu passar pe[Bm]lo vale
Acharei conforto em [G7+]Teu amor            [Gm6]
Pois eu sei que és aquele [F#m7]
Que me guarda, me guardas                [G7+]       [A]

Em Teus braços é meu descanso  [G7+]
Em Teus braços é meu descanso[D7+]
Em Teus braços é meu descanso[G7+]
Em Teus braços é meu descanso[D7+]
[→ Intro]$c$, tom = 'D', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Em teus braços';
-- Cânticos: Em todo o tempo  (tom Am, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica forte]

Em todo[Am9] tempo eu louvarei o Senhor
Sempre estará nos meus[G] lábios o Seu louvor
Em todo[Am9] tempo eu louvarei o senhor
Sempre estará nos meus[G] lábios o Seu louvor

Ale[F9]grar-se-á no Senhor a [G9]minh'alma              [Am9]
Ale[F9]grar-se-á no Senhor a [G9]minh'alma              [Am9]

Engrade[Am9]cei ao senhor

Engradecei-o comigo
E todos à[G] uma lhe exaltemos Seu nome

Engrade[Am9]cei ao senhor

Engradecei-o comigo
E todos à[G] uma lhe exaltemos Seu nome

Seu[F9] gloooooorio[G9]so nome           [Am9]
Seu[F9] gloooooorio[G9]so nome           [Am9]

Ale[F9]grar-se-á no Senhor    [G9]
Ale[F9]grar-se-á no Senhor    [G9]
Ale[F9]grar-se-á no Senhor a [G9]minh'alma              [Am9]$c$, tom = 'Am', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Em todo o tempo';
-- Cânticos: Enquanto eu calei  (tom G, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica suave]
[Intro]
[G]   [Bm7]    [C] [G/B] [Bb]   [Am7]     [C/D]

[G]     Enqua[Bm7]nto eu[Am7] cale[D]i,   [G]     o  [Bm7] meu [Am7]peca  [D] do

[G]    [Bm7]Envelh[Am7]eci [D]eu sei,  [G]       [Bm7] de tão [Am7]cans[D]a   [C7+]do

[Todos os instrumentos – dinâmica forte]

Porque a Tua mã[D/C]o pesava sobre [G]mim     [Bm7]       [Em]     [Am7]

E o meu vigor cheg[D]ou ao fim           [G]      [Dm7]     [F/G]    [C7+]

O meu pecado en[D/C]tão

Eu não[G] mais ocul  [Bm7]tei  [Em7]     [Am7]

Do meu Senhor   e[C/D] Rei
[→ Intro]

[Todos os instrumentos – dinâmica suave]

[G]    [Bm7]Assim eu [Am7]confes[C/D]sei,   [G]       [Bm7]o meu pe[Am7] ca [C/D]  do

[G]   E pelo [Bm7]Sangue de[Am7] Jesus[C/D],      [G]   eu fu[Bm7]i la [Am7]va  [D]  [C7+]do

[Todos os instrumentos – dinâmica forte]

Porque a Tua mã[D/C]o pesava sobre [G]mim     [Bm7]       [Em]     [Am7]

E o meu vigor cheg[D]ou ao fim           [G]      [Dm7]     [F/G]    [C7+]

O meu pecado en[D/C]tão

Eu não[G] mais ocul  [Bm7]tei  [Em7]     [Am7]

Do meu Senhor   e[C/D] Rei        [G]        [F/G]

Porque a Tua mã[D/C]o pesava sobre [G]mim     [Bm7]       [Em]     [Am7]

E o meu vigor cheg[D]ou ao fim           [G]      [Dm7]     [F/G]    [C7+]

O meu pecado en[D/C]tão

Eu não[G] mais ocul  [Bm7]tei  [Em7]     [Am7]

Do meu Senhor   e[C/D] Rei       [G]    [Bm7]       [C]  [G/B]    [Bb]$c$, tom = 'G', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Enquanto eu calei';
-- Cânticos: Espírito de Deus  (tom C, confiança baixa)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica suave]
O Espírit[C]o de Deus [G/B]está aqui,    [Am7]
[Dm7]Operando em nossos cora[G]ções         [Am7]
Trazen[Dm]do sua vida [Em]e poder,     [F7+]
[Dm]Ministrando su[G]a graça e Amor          [E4]     [E]

Os ferido[Am]s de [Am/G]alma são curados,  [F7+]
Os cativ[Dm]os e oprimi[G]dos livres [Am7]são
Os enfermos[F7+] e doentes são [G/F]sarados,    [E/G#]      [Am]
Pois o Espírito[Dm] de Deus está [G]aqui.               [C]       [F/G]

[Todos os instrumentos – dinâmica média]
O Espírit[C]o de Deus [G/B]está aqui,    [Am7]
[Dm7]Operando em nossos cora[G]ções         [Am7]
Trazen[Dm]do sua vida [Em]e poder,     [F7+]
[Dm]Ministrando su[G]a graça e Amor          [E4]     [E]

Os ferido[Am]s de [Am/G]alma são curados,  [F7+]
Os cativ[Dm]os e oprimi[G]dos livres [Am7]são
Os enfermos[F7+] e doentes são [G/F]sarados,    [E/G#]      [Am]
Pois o Espírito[Dm] de Deus está [G]aqui.               [C]       [F/G]

[C7+]        Pai eu quero [F7+]contemplar,
 [C7+]       Tua glória e maje[F7+]stade
[C7+]        Pai eu quero te ado[F7+]rar
[C7+]       Em espírito [F7+]e em verdade

Não apenas [Dm7]no átrio ou no [Em]santo lugar
Tu que estás entron[F]izado entre os querubins    [Dm7]                    [Gsus]

[Todos os instrumentos – dinâmica forte]
Oh! Leva[C]-me a sala do tron[Dm/C]o
Pelo novo[G/B] e vivo caminho,         [C]
[G/B]Pelo sa[Am]ngue de Jesus[Am/G]
[D/F#]Eterno e sumo[D] sacerdo   [C/G]te     [G]
Oh! Leva-m[C]e a sala do [C/E]trono       [F]
[Dm]Pra   Te   [G]adorar Senhor [C]          [Gsus]
Oh! Leva[C]-me a sala [C/E]do trono      [F]
[Dm]Pra Te  adorar  [G]    [G#dim] Senhor  [Am]      [Am/G]
[Dm]Pra Te  adorar  [G]    [G#dim] Senhor  [Am]      [Am/G]
Pra Te[Dm] adorar Senh[G]or         [C]$c$, tom = 'C', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Espírito de Deus';
-- Cânticos: Estamos de Pé  (tom C, confiança alta)
update louvor.musicas set cifra = $c$[Intro]
[C]   [G]    [C/E]    [F]

[C]  Pressionados, mas não desanimados
[Am7] Perplexos, mas não desesperados               [G]          [C/E]
Estamos[F] de pé

[C]Perseguidos, mas não abandonados
[Am7]   Abatidos, Mas não destruídos             [G]       [C/E]
Estamos de [F]pé

Não caminha__mos  Pe[C4]lo que [C]ve__mos                  [G6]     [G]
O que nos move    É o[Dm] que nó[C/E]s cremos               [F]
Nação San___ta[C4], somos a[C] igre__ja           [G6]        [G]
Vivemos por Fé          [Bb]      [F]
Estamos de [C]pé

[Interludio]
[C]   [G]    [C/E]    [F]

[C]Perseguidos, mas não abandonados
[Am7]   Abatidos, Mas não destruídos            [G]      [C/E]
Estamos de pé         [F]

Não caminha__mos  Pe[C4]lo que [C]ve__mos                  [G6]     [G]
O que nos move    É o[Dm] que nó[C/E]s cremos               [F]
Nação San___ta[C4], somos a[C] igre__ja           [G6]        [G]
Vivemos por Fé          [Bb]      [F]
Estamos de [C]pé

[Somente teclado e violão]
[C]   A perseguição não parou a igreja
[Gm7]    O coliseu não parou a igreja
[Bb]   Os leões não pararam a igreja do
[F]Senhor

[C]   O inferno não pode prevalecer
[Gm7]    Vamos avançar não vamos parar de  crescer
[Bb]   Ninguém pode parar a igreja [F]do Senhor

[Todos os instrumentos - crescendo]
[C]   A perseguição não parou a igreja
[Gm7]    O coliseu não parou a igreja
[Bb]   Os leões não pararam a igreja do
[F]Senhor

[C]   O inferno não pode prevalecer
[Gm7]    Vamos avançar não vamos parar de  crescer
[Bb]   Ninguém pode parar a igreja [F]do Senhor

Não caminha__mos  Pe[C4]lo que [C]ve__mos                  [G6]     [G]
O que nos move    É o[Dm] que nó[C/E]s cremos               [F]
Nação San___ta[C4], somos a[C] igre__ja           [G6]        [G]
Vivemos por Fé          [Bb]      [F]
Estamos de [C]pé$c$, tom = 'C', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Estamos de Pé';
-- Cânticos: Eterno Amor  (tom D, confiança baixa)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica suave]
[Intro (2x)]
[Bm7]   [G9]   [D]

[Violão e teclado – dinâmica suave]
Não há ouro [Bm7]ou bens
Nem riquezas [G]também
Que me afastem [D]do Teu coração                 [D9]

[Todos os instrumentos – dinâmica suave]
Nem amor por [Bm7]alguém
Poderá me [G]afastar de Ti              [D]  [D9]

[A]Jes[Bm7]us   [G]  incompará[A]vel amor
Que me resgat[D/F#]ou      [G]
[A]Mest[Bm7]re   [G] hoje e pra sempre
Tua face [A]eu buscare[D/F#]i      [G]

[Violão e teclado – dinâmica suave]
[D]O que eu sou col[A]oco aos Teus pés               [Bm7]
Dia[Bm7]nte da Tua glória [G]eu me humilharei
[D]Vou encontrar o [A]que precisar            [Bm7]
Em teu eterno [Bm7]amor
[G]Em teu eterno amor
[→ Intro]

[Todos os instrumentos – dinâmica suave]
Abro mão [Bm7]do que sou
Meus desejos [G]eu dou
Quero em tudo, Se[D]nhor, Te adorar                  [D9]
Mais que fama e [Bm7]poder

Quero Te co[G]nhecer, Senhor             [D]  [D9]

[A]Jes[Bm7]us   [G]  incompará[A]vel amor
Que me resgat[D/F#]ou      [G]
[A]Mest[Bm7]re   [G] hoje e pra sempre
Tua face [A]eu buscare[D/F#]i      [G]

[Todos os instrumentos – dinâmica forte]
[D]O que eu sou col[A]oco aos Teus pés               [Bm7]
Dia[Bm7]nte da Tua glória [G]eu me humilharei
[D]Vou encontrar o [A]que precisar            [Bm7]
Em teu eterno [Bm7]amor
[G]Em teu eterno[D] amor

[D]O que eu sou col[A]oco aos Teus pés               [Bm7]
Dia[Bm7]nte da Tua glória [G]eu me humilharei
[D]Vou encontrar o [A]que precisar            [Bm7]
Em teu eterno [Bm7]amor
[G]Em teu eterno amor
[→ Intro]

[Somente vozes]
[D]O que eu sou col[A]oco aos Teus pés               [Bm7]
Dia[Bm7]nte da Tua glória [G]eu me humilharei
[D]Vou encontrar o [A]que precisar            [Bm7]
Em teu eterno [Bm7]amor
[G]Em teu etern[D]o amor$c$, tom = 'D', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Eterno Amor';
-- Cânticos: Eu amo a tua casa  (tom B, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica forte]
[Intro]
[B]

[B]O pardal encontrou casa
 E a andorinha ninho para si               [E]
 Eu encontrei os[B] teus altares        [F#]
 [B]Um só dia nos teus átrios vale mais que mil
 [E]Pois na tua presença  [B]
 Há plenitude [F#]de alegria

 [G#m]Uma coisa peço[E] a Deus e [B/D#]a buscarei         [F#/A#]
 [G#m]Que eu possa morar na [E]casa do Senhor     [F#]

 Porque [B]eu amo a tua casa   [F#/A#]
 [G#m]Vou me oferece[D#m]r pra tua causa, [E]oh Deus!        [B/D#]
 Enquanto eu viver [F#]
 Porque eu amo[B] a tua casa [F#/A#]
 [G#m]Permanecerei[D#m] plantado e frutifi[E]care[G#m]i pra    [F#]ti         [B]

[B]O pardal encontrou casa
 E a andorinha ninho para si               [E]
 Eu encontrei os[B] teus altares        [F#]
 [B]Um só dia nos teus átrios vale mais que mil
 [E]Pois na tua presença  [B]
 Há plenitude [F#]de alegria

 [G#m]Uma coisa peço[E] a Deus e [B/D#]a buscarei         [F#/A#]
 [G#m]Que eu possa morar na [E]casa do Senhor     [F#]

 Porque [B]eu amo a tua casa   [F#/A#]
 [G#m]Vou me oferece[D#m]r pra tua causa, [E]oh Deus!        [B/D#]
 Enquanto eu viver [F#]
 Porque eu amo[B] a tua casa [F#/A#]
 [G#m]Permanecerei[D#m] plantado e frutifi[E]care[G#m]i pra    [F#]ti         [B]

[Solo]
[G#m]  [E]  [B]  [F#]

[Teclado e violão]
[G#m] Refugio[E] seguro[B/D#], lugar de proteção      [F#]
[G#m] Banquete [E]na mesa, luga[B/D#]r de provisão       [F#]
[Instrumentos crescendo]
 [G#m]Amigos, [E]família, [B/D#]lugar de comunhão    [F#]
[G#m] Altar[E] de glória[B/D#], lugar de adoração   [F#]

 [G#m]Uma coisa peç[E]o a Deus e[B/D#] a buscarei        [F#/A#]
 [G#m]Que eu possa morar na [E]casa do Senhor     [F#]

[Somente bateria]
 Porque [B]eu amo a tua casa   [F#/A#]
 [G#m]Vou me oferece[D#m]r pra tua causa, [E]oh Deus!        [B/D#]
 Enquanto eu viver [F#]
 Porque eu amo[B] a tua casa [F#/A#]
 [G#m]Permanecerei[D#m] plantado e frutifi[E]care[G#m]i        [F#]

[Todos os instrumentos – dinâmica forte]
 Porque [B]eu amo a tua casa   [F#/A#]
 [G#m]Vou me oferece[D#m]r pra tua causa, [E]oh Deus!        [B/D#]
 Enquanto eu viver [F#]
 Porque eu amo[B] a tua casa [F#/A#]
 [G#m]Permanecerei[D#m] plantado e frutifi[E]care[G#m]i   pra [F#]TI         [B]$c$, tom = 'B', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Eu amo a tua casa';
-- Cânticos: Eu me rendo  (tom B, confiança alta)
update louvor.musicas set cifra = $c$[Somente violão e teclado, bateria marcando prato]
[Intro]
[B9]   [F#/B]   [E]    [E]   [B9]   [F#/B]   [E]    [E]

[B9]A Ti  eu vou clamar, [F#/B]pois tudo vem de Ti, E[E] tudo está em Ti
[B9]Por Ti vou caminhar,      [F#/B]
Tu és a direç[E]ão, o sol a me guiar                                 [C#m7]
Tudo pode passar,     [F#/A#]
O teu amor jam[B9]ais me [B/D#]deixará       [E]         [B/D#]        [C#m7]
Sempre há de existi[F#/A#]r,
Novo amanhã, prepa[B9]rado pra mim[B/D#]               [E]    [F#/E]
Preparado pra mim        [E]                [F#]

[Todos os instrumentos – dinâmica baixa]
[B9]A Ti  eu vou clamar, [F#/B]pois tudo vem de Ti, E[E] tudo está em Ti
[B9]Por Ti vou caminhar,      [F#/B]
Tu és a direç[E]ão, o sol a me guiar                                 [C#m7]
Tudo pode passar,     [F#/A#]
O teu amor jam[B9]ais me [B/D#]deixará       [E]         [B/D#]        [C#m7]
Sempre há de existi[F#/A#]r,
Novo amanhã, prepa[B9]rado pra mim[B/D#]                  [E]    [F#/E]
Preparado pra mim           [E]                [F#/E]
Preparado pra [E]mim          [F#4]    [F#]

Eu me rendo [B9]aos Teus pés          [F#/A#]
És tudo que eu precis[G#m7]o pra viver[E]
Eu me [B9/D#]lanço aos Teus braços     [F#/A#]
Onde encontro,[G#m7] meu refugio       [E]

Eu me rendo [B9]aos Teus pés          [F#/A#]
És tudo que eu precis[G#m7]o pra viver[E]
Eu me [B9/D#]lanço aos Teus braços     [F#/A#]
Onde encontro,[G#m7] meu refugio       [E]

Jesu[B9]s,  [F#/B]     Eis-me aqui[G#m7]          [E]
Jesus[B9],   [F#/B]    Eis-[G#m7]me aqui   [E]

[Somente teclado]
Eu me rendo [B9]aos Teus pés          [F#/A#]
És tudo que eu precis[G#m7]o pra viver[E]
Eu me [B9/D#]lanço aos Teus braços     [F#/A#]
Onde encontro,[G#m7] meu refugio       [E]

[Todos os instrumentos – dinâmica forte]
Eu me rendo [B9]aos Teus pés          [F#/A#]
És tudo que eu precis[G#m7]o pra viver[E]
Eu me [B9/D#]lanço aos Teus braços     [F#/A#]
Onde encontro,[G#m7] meu refugio       [E]

Jesu[B9]s,  [F#/B]     Eis-me aqui[G#m7]          [E]
Jesus[B9],   [F#/B]    Eis-me aqu[G#m7]i         [E]$c$, tom = 'B', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Eu me rendo';
-- Cânticos: Eu preciso de Ti  (tom A, confiança baixa)
update louvor.musicas set cifra = $c$[Intro]
[Somente teclado]
  [Bm]   [A]   [E]     [E]    [Bm]   [A]   [E]     [E]

[Teclado e violão]
  [D]   [F#m]  [E]    [D]   [F#m]  [E]

[D]Eu [F#m]preci ---so [E]de ti   [D]   [F#m]     [E]
[D]Eu [F#m]preci ---so [E]de ti   [D]    [F#m]     [E]
[D]Tu és como chuva so[F#m]bre mim  [E]            [D]    [F#m]     [E]
[D]Renovando o  me[F#m]u coração    [E]       [D]   [F#m]     [E]   [D]   [F#m]     [E]

[Todos os instrumentos – dinâmica média]

[D]Eu [F#m]olho par[E]a ti [D]   [F#m]     [E]
[D]Eu [F#m]olho par[E]a ti [D]   [F#m]     [E]
[D]Tu és o [F#m]Rei de toda [E]terra   [D]       [F#m]     [E]
[D]Puseste vida no meu cora[F#m]ção     [E]              [Bm7]      [A]     [E]
Só quero estar conti---go Senh[Bm7]or   [A]            [E]

[Todos os instrumentos – dinâmica forte]
[A9]Santo, Sa[E/G#]nto é o Senhor      [D]
Rei da glór[E4]ia   [E]
Pra se[A9]mpre, sempre [E/G#]salvador       [Bm7]     [E]

    [D]   [F#m]  [E]    [D]   [F#m]  [E]

[Todos os instrumentos – dinâmica média]
[D]Pode o monte [F#m]se abalar [E]        [D]   [F#m]     [E]
[D]Pode o mar [F#m]se revolta[E]r       [D]   [F#m]     [E]
[D]Tu não me deix[F#m]arás cair [E]        [D]   [F#m]     [E]
[D]Puseste-me nas chagas de[F#m] tua mão     [E]                 [Bm7]      [A]     [E]
Só quero estar conti---go Senh[Bm7]or   [A]            [E]
Só quero estar conti---go Senh[Bm7]or   [A]            [E]
Só quero estar conti---go Senh[Bm7]or   [A]            [E]

[A9]Santo, Sa[E/G#]nto é o Senhor      [D]
Rei da glór[E4]ia   [E]
Pra se[A9]mpre, sempre [E/G#]salvador       [Bm7]     [E]

[A9]Santo, Sa[E/G#]nto é o Senhor      [D]
Rei da glór[E4]ia   [E]
Pra se[A9]mpre, sempre [E/G#]salvador

    [G]   [G]   [D/F#]   [D/F#]   [A]    [A]   [E]   [E]
     [G]   [G]   [D/F#]   [D/F#]   [E4]   [E4]   [E]   [E]

[Somente teclado]
[A9]Santo, Sa[E/G#]nto é o Senhor      [D]
Rei da glór[E4]ia   [E]
Pra se[A9]mpre, sempre [E/G#]salvador       [Bm7]     [E]

[A9]Santo, Sa[E/G#]nto é o Senhor      [D]
Rei da glór[E4]ia   [E]
Pra se[A9]mpre, sempre [E/G#]salvador             [G]$c$, tom = 'A', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Eu preciso de Ti';
-- Cânticos: Eu te louvarei meu bom Jesus  (tom E, confiança baixa)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica forte]
[Intro (2x)]
[E]   [B]   [C#m]    [A]

[E]És Tu [B]única razão da minh[C#m]a adoração,
Ó Jesu[A]s!

[E]És Tu úni[B]ca esperança que [C#m]alegro Ter,
Ó Jesu[A]s!

[F#m]Confiei em Ti e fui ajud[B]ado

[F#m]Tua salvação tem me [B]alegrado

[E]Hoje há gozo em [B]meu coração

Com meu canto Te[C#m] louvarei.    [A]      [B]

[F#]Eu Te louvarei, [C#]Te gl[D#m]orificarei   [B]

[F#]Eu Te louvarei [C#]meu bom Jesus            [B]

[F#]Eu Te louvarei, [C#]Te gl[D#m]orificarei   [B]

[F#]Eu Te louvarei [C#]meu bom Jesus            [B]

[E]És Tu [B]única razão da minh[C#m]a adoração,
Ó Jesu[A]s!

[E]És Tu úni[B]ca esperança que [C#m]alegro Ter,
Ó Jesu[A]s!

[F#m]Confiei em Ti e fui ajud[B]ado

[F#m]Tua salvação tem me [B]alegrado

[E]Hoje há gozo em [B]meu coração

Com meu canto Te[C#m] louvarei.    [A]      [B]

[F#]Eu Te louvarei, [C#]Te gl[D#m]orificarei   [B]

[F#]Eu Te louvarei [C#]meu bom Jesus            [B]

[F#]Eu Te louvarei, [C#]Te gl[D#m]orificarei   [B]

[F#]Eu Te louvarei [C#]meu bom Jesus            [B]

[Interlúdio (2x)]
[E]     [A]     [B]

E   F#   G#   A     G# F#    E C#   B (Notas)
Em to---do tem po Te louva--rei

[E]Em to[F#]---do[G#] te[A]m po Te [G#]ado[F#]---[G#]ra--re[C#]i.   [B]

[Interlúdio]
[G]    [D/F#]    [Em]    [C]
              [G]    [D/F#]    [C]

[G]Eu Te louvarei,  [D/F#]    Te gl[Em]orificarei   [C]

[G]Eu Te louvarei me[D]u bom Jesus              [C]

[G]Eu Te louvarei,  [D/F#]    Te gl[Em]orificarei   [C]

[G]Eu Te louvarei me[D]u bom Jesus              [C]$c$, tom = 'E', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Eu te louvarei meu bom Jesus';
-- Cânticos: Eu vejo a glória  (tom A, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica forte]
[Intro (2x)]
[A]   [D]   [F#m]   [E]

[A]Eu vejo a glória[D] do Senhor hoje [F#m]aqui             [E]

[A]A sua mão[D] o seu poder sobre [F#m]mim           [E]

[A]Os céus abertos[D] hoje eu vou contempl[F#m]ar              [E]

O amor[B#m] descer nesse [C#m]lugar    [D7+]      [E]

[A]Eu vejo a glória[D] do Senhor hoje [F#m]aqui             [E]

[A]A sua mão[D] o seu poder sobre [F#m]mim           [E]

[A]Os céus abertos[D] hoje eu vou contempl[F#m]ar              [E]

O amor[B#m] descer nesse [C#m]lugar    [D7+]      [E]

[A]Eu quero ver ag[D]ora o Teu [F#m]poder          [E]

[A]A Tua glór[D]ia inundando[F#m] meu ser          [E]

[A]Vou levantar [D]as mãos e vou receber [F#m]          [E]

Vou louvando[Bm] o Teu nome      [C#m]

Porq[D]ue sinto o Senh[E]or me tocar
[→ Intro]

[A]Eu vejo a glória[D] do Senhor hoje [F#m]aqui             [E]

[A]A sua mão[D] o seu poder sobre [F#m]mim           [E]

[A]Os céus abertos[D] hoje eu vou contempl[F#m]ar              [E]

O amor[B#m] descer nesse [C#m]lugar    [D7+]      [E]

[A]Eu quero ver ag[D]ora o Teu [F#m]poder          [E]

[A]A Tua glór[D]ia inundando[F#m] meu ser          [E]

[A]Vou levantar [D]as mãos e vou receber [F#m]          [E]

Vou louvando[Bm] o Teu nome      [C#m]

Porq[D]ue sinto o Senh[E]or me tocar     [A]

[A]Eu quero ver ag[D]ora o Teu [F#m]poder          [E]

[A]A Tua glór[D]ia inundando[F#m] meu ser          [E]

[A]Vou levantar [D]as mãos e vou receber [F#m]          [E]

Vou louvando[Bm] o Teu nome      [C#m]

Porq[D]ue sinto o Senh[E]or me tocar     [A]

[Interlúdio]

  [A]   [D]   [F#m]   [E]

Parara.....

Vou louvando[Bm] o Teu nome      [C#m]

Porq[D]ue sinto o Senh[E]or me tocar     [A]$c$, tom = 'A', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Eu vejo a glória';
-- Cânticos: Eu vou construir  (tom F, confiança média)
update louvor.musicas set cifra = $c$[Somente violão e teclado]
[Intro]
[F]   [Bb7+]   [F]   [Bb7+]

[F]Digno desta canção só Tu [Bb7+]és Senhor
[F/A]Digno do meu louvor só Tu [Bb]és Senhor
[F]Digno da minha vida Tu és [Bb7+]Senhor
Oh eu sou Teu   [F/A]     [Bb]

[Todos os instrumentos - dinâmica suave]
[F]Nome que é sobre todos é o Teu [Bb7+]Jesus
[F/A]Fonte da salvação só Tu [Bb7+]és Jesus
[F]Digno da minha vida Tu és [Bb7+]Jesus
Oh eu sou Teu   [F/A]oh eu sou Teu            [Bb]

[Somente violão e teclado]
[Bb]Santo, és incomparável[Gm7]
És inigualáv[F/C]el,  Abre os meus olhos, Senhor  [Bb/D]
[Bb]Mostra quem Tu és
E [Gm7]enche o meu cora[F/A]ção do amor que faz mudar o mundo    [Bb/D]

[Interlúdio]
[F]   [Bb7+]   [F]   [Bb7+]

[Todos os instrumentos - dinâmica média]
[F]Digno desta canção só Tu [Bb7+]és Senhor
[F/A]Digno do meu louvor só Tu [Bb]és Senhor
[F]Digno da minha vida Tu és [Bb7+]Senhor
Oh eu sou Teu   [F/A]     [Bb]

[F]Nome que é sobre todos é o Teu [Bb7+]Jesus
[F/A]Fonte da salvação só Tu [Bb7+]és Jesus
[F]Digno da minha vida Tu és [Bb7+]Jesus
Oh eu sou Teu   [F/A]oh eu sou Teu            [Bb]

[Todos os instrumentos - dinâmica forte]
[Bb]Santo, és incomparável[Gm7]
És inigualáv[F/C]el,  Abre os meus olhos, Senhor  [Bb/D]
[Bb]Mostra quem Tu és
E [Gm7]enche o meu cora[F/A]ção do amor que faz mudar o mundo    [Bb/D]

[Somente violão e teclado]
[Interlúdio (2x)]
[Bb7+]   [C4]   [Dm7]   [F/A]

[Bb7+]Eu vou construir minha[C4] vida em Ti          [C]      [Dm7]
Tu és meu fundam[F/A]ento
[Bb7+]Eu vou confiar so[C4]mente em Ti          [C]    [Dm7]
Não vou ser [F/A]abalado

[Todos os instrumentos - dinâmica média]
[Bb7+]Eu vou construir minha[C4] vida em Ti          [C]      [Dm7]
Tu és meu fundam[F/A]ento
[Bb7+]Eu vou confiar so[C4]mente em Ti          [C]    [Dm7]
Não vou ser [F/A]abalado

[Todos os instrumentos - dinâmica forte]
[Bb]Santo, és incomparável[Gm7]
És inigualáv[F/C]el,  Abre os meus olhos, Senhor  [Bb/D]
[Bb]Mostra quem Tu és
E [Gm7]enche o meu cora[F/A]ção do amor que faz mudar o mundo    [Bb/D]

[Bb]Santo, és incomparável[Gm7]
És inigualáv[F/C]el,  Abre os meus olhos, Senhor  [Bb/D]
[Bb]Mostra quem Tu és
E [Gm7]enche o meu cora[F/A]ção do amor que faz mudar o mundo    [Bb/D]

[Interlúdio (2x)]
[Bb7+]   [C]   [Dm7]   [F]

[Bb7+]Eu vou construir minha[C4] vida em Ti          [C]      [Dm7]
Tu és meu fundam[F/A]ento
[Bb7+]Eu vou confiar so[C4]mente em Ti          [C]    [Dm7]
Não vou ser [F/A]abalado              [Bb]$c$, tom = 'F', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Eu vou construir';
-- Cânticos: Falar com Deus  (tom G, confiança alta)
update louvor.musicas set cifra = $c$[Violão e Teclado]
[Intro (2x)]
[G]   [C/G]

Na oração enc[G]ontro ca[C/G]lma       [G]
Na oração enc[G]ontro pa[C/G]z         [G]
Orar a Deus [C]faz bem a alma            [G/B]         [C]
Falar com Deus    [G/D]me sati[D]sfaz             [G]    [C/G]      [G]

[Todos os instrumentos - suave]
Falar com Deus que pr[G]ivilégio     [C/G]          [G]
Abrir a alma [G]ao criador [C/G]         [G]
Sentir que os céus estão[C] abertos                 [G/B]         [C]
E ouvir a voz [G/D]    do [D]Salvador         [G]    [C/G]      [G]

[Todos os instrumentos – mais forte]
[G]  [D/F#]     [Em]      [C] Grande é o nosso Deu[G]s
[D/F#]     [Em]     E[C] as obras que Ele faz[D4]   [D]
         O Seu amor     [Em]não [C]tem limites              [G/B]      [C]
Em Seu perdão     en[D4]contr[D]o paz                [G]    [C/G]

[Todos os instrumentos - suave]
Falar com Deus é o qu[G]e preciso   [C/G]          [G]
Pois Ele é fonte de [G]poder   [C/G]          [G]
Só Nele a vida faz[C] sentido          [G/B]         [C]
Pois me dá forças [G/D]pra vi[D]ver        [G]    [C/G]      [G]

[Todos os instrumentos – forte]
[G]  [D/F#]     [Em]      [C] Grande é o nosso Deu[G]s
[D/F#]     [Em]     E[C] as obras que Ele faz[D4]   [D]
         O Seu amor     [Em]não [C]tem limites              [G/B]      [C]

[D4]Em Seu[D] perdão      encontro[G] paz

[G]  [D/F#]     [Em]      [C] Grande é o nosso Deu[G]s
[D/F#]     [Em]     E[C] as obras que Ele faz[D4]   [D]
         O Seu amor     [Em]não [C]tem limites              [G/B]      [C]
Em Seu perdão     en[D4]contr[D]o paz             [Em]
Em Seu perdão     en[D4]contr[D]o paz              [Em]
Em Seu perdão     en[D4]contr[D]o paz              [G]$c$, tom = 'G', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Falar com Deus';
-- Cânticos: Família  (tom F, confiança alta)
update louvor.musicas set cifra = $c$[Intro]
[Dm7]  [C]  [F/A]  [Bb9]
             [Dm7]  [Gm7]  [Bb9]  [C7]

[Violão e teclado - dinâmica suave]
[F]Vem desfrutar [F/A]do amor de [Bb9]Deus
Você [C] e sua   ca--sa [C/E]      [F]
[F]Deixe Jesus [F/A] que é o Rei entrar[Bb9]
[F/C]Em seu coraç[C7]ão

[F]Vida melhor Ele[F/A] quer te [Bb9]dar
[C]Restaurar seu la–ar    [C/E]     [F]
[F]Paz e harmonia ele [F/A]quer trazer [Bb9]
[F/C]Pra [C7] vo-cê[F]    [Csus]

[Todos os instrumentos - dinâmica suave]
Ve[F]m desfrutar [F/A]do amor de De[Bb9]us
Você [C] e sua   ca--sa [C/E]      [F]
[F]Deixe Jesus [F/A] que é o Rei entrar[Bb9]
[F/C]Em seu coraç[C7]ão

[F]Vida melhor Ele[F/A] quer te [Bb9]dar
[C]Restaurar seu la–ar    [C/E]     [F]
[F]Paz e harmonia ele [F/A]quer trazer [Bb9]
[F/C]Pra [C7] vo-cê[F]    [Csus]

[Interlúdio]
 [Dm7]  [C]  [F/A]  [Bb9]
 [Dm7]  [Gm7]  [Bb9]  [C7]
 [Dm7]  [C]  [F/A]  [Bb9]
 [Dm7]  [Gm7]  [Bb9]  [C7]

[F]Deus alcançou e [F/A]modificou [Bb9]
To[C]da a minha ca--sa     [C/E]     [F]
[F]Ainda que venha a [F/A]tempestade    [Bb]
[F/C]Não nos abalar[C7]á

[F]Vida melhor Ele[F/A] quer te [Bb9]dar
[C]Restaurar seu la–ar    [C/E]     [F]
[F]Paz e harmonia ele [F/A]quer trazer [Bb9]
[F/C]Pra [C7] vo-cê[F]

[F]Paz e harmonia ele [F/A]quer trazer [Bb9]
[F/C]Pra [C7] vo-cê[F]

[F]Paz e harmonia ele [F/A]quer trazer [Bb9]
[F/C]Pra [C7] vo-cê[F]$c$, tom = 'F', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Família';
-- Cânticos: Faz chover  (tom A, confiança baixa)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica média]
[Intro]
[Bm7] [G]    [D] [A]   [Bm7] [G]   [D] [A]   [G]

       [D]Assim como a corça ans[A]eia por águas[Bm]
       [G]Como terra se[D]ca precisa [A]da chuva
       meu cor[G]ação [A]tem sede de[D/F#] ti      [G]
       Rei meu [D/A]e Deus meu         [A]

       [D]Assim como a corça ans[A]eia por águas[Bm]
       [G]Como terra se[D]ca precisa [A]da chuva
       meu cor[G]ação [A]tem sede de[D/F#] ti      [G]
       Rei meu [D/A]e Deus meu         [A]

[Todos os instrumentos – dinâmica forte]
       Faz [Bm]chover[G],    Senh[D]or Jesus   [A]
       Derrama ch[Bm]uva ne[G]ste lugar    [A]
       Vem com teu ri[Bm]o, [G] Senh[D]or Jes[A]us
       Inun[Bm]dar o meu [G]coração      [A]

       [D]Assim como a corça ans[A]eia por águas[Bm]
       [G]Como terra se[D]ca precisa [A]da chuva
       meu cor[G]ação [A]tem sede de[D/F#] ti      [G]
       Rei meu [D/A]e Deus meu         [A]

       Faz [Bm]chover[G],    Senh[D]or Jesus   [A]
       Derrama ch[Bm]uva ne[G]ste lugar    [A]
       Vem com teu ri[Bm]o, [G] Senh[D]or Jes[A]us
       Inun[Bm]dar o meu [G]coração      [A]

[Modulação]
[Bm]  [G]     [D]    [A]   [Bm]   [G]   [A]   [B]

       Faz [C#m]chover[A],    Senh[E]or Jesus   [B]
       Derrama [C#m]chuva ne[A]ste lugar  [B]
       Vem com teu ri[C#m]o,  [A]   Senh[E]or Jesus [B]

       Inun[C#m]dar o meu [A]coração       [B]

[Somente teclado]
       Faz [C#m]chover[A],    Senh[E]or Jesus   [B]
       Derrama [C#m]chuva ne[A]ste lugar  [B]
       Vem com teu ri[C#m]o,  [A]   Senh[E]or Jesus [B]

       Inun[C#m]dar o meu [A]coração       [B]$c$, tom = 'A', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Faz chover';
-- Cânticos: Grande é o Senhor  (tom A, confiança alta)
update louvor.musicas set cifra = $c$[Intro]
[A7+]   [Bb7+/A]   [A7+]   [Bb7+/A]

[Somente teclado e violão – bateria marca prato]
[A7+]Grande é o Senhor      [Bb7+/A]
E mui digno de louvor.            [A7+]
Na cidade [Bb7+/A]do nosso Deus
seu santo monte.   [F#m]
[A7+]Alegria de toda a ter        [Bm] -ra   [C#m]      [D]    [E]

[Todos os instrumentos – dinâmica suave]
[A7+]Grande é o Senhor      [Bb7+/A]
Em quem nós temos a vitória.               [A7+]
Que nos [Bb7+/A]ajuda contra o inimigo,          [F#m]
Por iss[A7+]o diante dele nos Prostra-mos             [Bm]     [C#m]     [D]   [Esus]

[Todos os instrumentos – dinâmica forte]
Queremos[A7+] o teu nome engrandecer                       [C#m]
[D]e agradecer-te               [A/C#]
Por tua obra [Bm]em nossas vidas.           [Esus]
Confiamos[A7+] em teu infinito amor                [C#m]
Pois só tu[D] és o Deus eterno          [A/C#]

[Bm]Sobre toda terra e[E4] Céu.      [A7+]         [Bb7+/A]

[A7+]Grande é o Senhor     [Bb7+/A]
E mui digno de louvor.            [A7+]
Na cidade [Bb7+/A]do nosso Deus
seu santo monte.   [F#m]
[A7+]Alegria de toda a ter        [Bm] -ra   [C#m]      [D]    [E]

[Todos os instrumentos – dinâmica suave]
[A7+]Grande é o Senhor      [Bb7+/A]
Em quem nós temos a vitória.               [A7+]
Que nos [Bb7+/A]ajuda contra o inimigo,          [F#m]
Por iss[A7+]o diante dele nos Prostra-mos             [Bm]     [C#m]     [D]   [Esus]

[Todos os instrumentos – dinâmica forte]
Queremos[A7+] o teu nome engrandecer                       [C#m]
[D]e agradecer-te               [A/C#]
Por tua obra [Bm]em nossas vidas.           [Esus]
Confiamos[A7+] em teu infinito amor                [C#m]
Pois só tu[D] és o Deus eterno          [A/C#]
[Bm]Sobre toda terra e[E4] Céu.      [A7+]         [Bb7+/A]

Queremos[A7+] o teu nome engrandecer                       [C#m]
[D]e agradecer-te               [A/C#]
Por tua obra [Bm]em nossas vidas.           [Esus]
Confiamos[A7+] em teu infinito amor                [C#m]
Pois só tu[D] és o Deus eterno          [A/C#]
[Bm]Sobre toda terra e[E4] Céus.     [A7+]         [Bb7+/A]
[A7+]E Céus   [Bb7+/A]
[A7+]E Céus$c$, tom = 'A', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Grande é o Senhor';
-- Cânticos: Grandioso Deus (Purples)  (tom Em, confiança baixa)
update louvor.musicas set cifra = $c$[Intro (2x)]
[Em]    [C]    [G]    [D]

[Em]Pequeno sou, tão fr[C]ágil, indefeso
E carente[G] de um cuidar       [D]
[Em]Um pecador tentado a viver [C]
Por mim mesmo a tr[G]opeçar                   [D]
[Em]Perto de Ti eu reconheço  [C]
O quanto eu [G]Te necessito, De[D]us                        [Em]
Tua presença faz do meu temor[C] mais força em Ti  [G]                                [D]

Pois grandioso és, Deus        [C]        [Em]
Bem maior que o que possa me [G]abalar                           [D]
Tu és a Torre Forte, Rei meu            [C]        [Em]
Perto assim eternamente qu[G]ero estar                        [D]
Que seja bem mais de Ti, e menos de mim  [C]                         [Em]
Que cresças e eu diminua             [G]
[D]Sempre mais de Ti e menos de[C] mim                     [Em]
Grandioso Deus      [A]    [G/B]    [C]
[→ Intro]

[Em]Oh, toma-me, com[C] tudo o que sou
Traz-me pra mais [G]perto, Pai                 [D]
[Em]Pois vale mais um dia junto a[C] Ti
Do que mil em qu[G]alquer lugar                 [D]
[Em]Perto de Ti eu recon[C]heço
O quanto eu [G]Te necessito, De[D]us                        [Em]
Tua presença faz do meu temor[C] mais força em Ti  [G]                                [D]

Pois grandioso és, Deus        [C]        [Em]
Bem maior que o que possa me [G]abalar                           [D]
Tu és a Torre Forte, Rei meu            [C]        [Em]

Perto assim eternamente qu[G]ero estar                        [D]
Que seja bem mais de Ti, e menos de mim  [C]                         [Em]
Que cresças e eu diminua             [G]
[D]Sempre mais de Ti e menos de[C] mim                     [Em]
Grandioso Deus       [A]  [G/B]    [C]
[→ Intro]

Bem mais de Ti, men[Em]os de mim                 [C]
Bem mais [G]de Ti, e menos de mim    [D]

Bem mais de Ti, men[Em]os de mim                 [C]
Bem mais [G]de Ti, e menos de mim    [D]

Bem mais de Ti, men[Em]os de mim (Que ele cresça.[C])
Bem mais [G]de Ti, e menos de mim  (E[D] eu diminua.)

Bem mais de Ti, men[Em]os de mim (Que ele cresça.[C])
Bem mais [G]de Ti, e menos de mim  (E[D] eu diminua.)

Pois grandioso és, Deus        [C]        [Em]
Bem maior que o que possa me [G]abalar                           [D]
Tu és a Torre Forte, Rei meu            [C]        [Em]
Perto assim eternamente qu[G]ero estar                        [D]
Que seja bem mais de Ti, e menos de mim  [C]                         [Em]
Que cresças e eu diminua             [G]
[D]Sempre mais de Ti e menos de[C] mim                     [Em]

Grandioso Deus      [A]    [G/B]    [C]
[→ Intro]$c$, tom = 'Em', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Grandioso Deus (Purples)';
-- Cânticos: Graças te damos  (tom A, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica suave]
[Introdução]
[A]    [Dm6/A]     [A]     [Dm6/A]
                          [A]    [Dm6/A]     [A]     [G13]
Por tu [A] do[E7/B] que      [A/C#]  És
Por tud[D]o que Tens    fei    -[Dm6/F]   to   [Esus4]
[A]Tu[E7/B]a    pre[A/C#]sença     [G#m7(5b)] e         [C#7]direção
Nossas vidas [F#m]transformadas    [C#m/E]
Por Tua graça [D]e   poder         [A/C#]
És [Bm7]muito além[A/C#]
Do que  eu  posso     [D] enten [Dm6/F] -    der      [Esus]      [E7]

Por tu [A] do[E7/B] que      [A/C#]  És
Por tud[D]o que Tens    fei    -[Dm6/F]   to   [Esus4]
[A]Tu[E7/B]a    pre[A/C#]sença     [G#m7(5b)] e         [C#7]direção
Nossas vidas [F#m]transformadas    [C#m/E]
Por Tua graça [D]e   poder         [A/C#]
És [Bm7]muito além[A/C#]
Do que  eu  posso     [D] enten [Dm6/F] -    der      [Esus]      [E7]

 (Obrigado,Senhor!)

[Todos os instrumentos – dinâmica forte]
[A]Graças te damos[A/C#] todos [D]os di  -    [Dm6/F]   as  [Esus4]
[A]Graças te damos[A/C#]
Por tudo[D] que [A/C#]nos faz[Bm7]      [Bm7/A]   vi --[G#m7(5b)]-----ver  [C#7]
Pela família[D]
Por toda a cura  [Ebdim]
              A/E    G13 9         F#7
Pela conquista de Tuas promessas
Pelo  teu[Bm7]   gr[A/C#]ande amor  [D]por  [Esus]   mim! [A]
[→ Intro]

[Todos os instrumentos – dinâmica suave]
Por tu [A] do[E7/B] que      [A/C#]  És
Por tud[D]o que Tens    fei    -[Dm6/F]   to   [Esus4]
[A]Tu[E7/B]a    pre[A/C#]sença     [G#m7(5b)] e         [C#7]direção
Nossas vidas [F#m]transformadas    [C#m/E]
Por Tua graça [D]e   poder         [A/C#]
És [Bm7]muito além[A/C#]
Do que  eu  posso     [D] enten [Dm6/F] -    der      [Esus]      [E7]

 (Obrigado,Senhor!)
[Todos os instrumentos – dinâmica forte]
[A]Graças te damos[A/C#] todos [D]os di  -    [Dm6/F]   as  [Esus4]
[A]Graças te damos[A/C#]
Por tudo[D] que [A/C#]nos faz[Bm7]      [Bm7/A]   vi --[G#m7(5b)]-----ver  [C#7]
Pela família[D]
Por toda a cura  [Ebdim]
              A/E    G13 9         F#7
Pela conquista de Tuas promessas
Pelo  teu[Bm7]   gr[A/C#]ande amor  [D]por  [Esus]   mim! [A]                [F]

[Bb]Graças te damo[Bb/D]s todos[Eb] os di  -[Ebm6/F]       [Fsus]as
[Bb]Graças te dam[Bb/D]os
        Eb  Bb/D     Cm   Cm7/Bb   Aalt   D7
Por tudo que nos faz         vi -------ver
Pela famíli[Eb]a
Por toda a cura   [Edim]
              Bb/F    Ab13 9          G7
Pela conquista    de Tuas promessas
Pelo  Teu[Cm7]    gra[Bb/C]nde  amor [Eb]por  [Fsus]     mim[Gsus]!     [G]
Pela famíli[Eb]a
Por toda a cura   [Edim]
               Bb/F     Ab13 9        G7
Pela conquista    de Tuas promessas

Pelo Te[Cm7]u  gr[Bb/C]ande  amor [Eb]por [Fsus].. mim!     [Bb]     [Ebm6/Bb]         [Bb]$c$, tom = 'A', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Graças te damos';
-- Cânticos: Igreja  (tom C#m, confiança baixa)
update louvor.musicas set cifra = $c$[Intro]
[C#m7]    [E]   [F#m7]      [A9]

[Todos os instrumentos - dinâmica média - bateria marcando ]

[C#m7]   Onde estão os pescad[E]ores?
Os ca[F#m7]tivos a buscar
A se[A9]rvir e a cuidar    onde estão?

[C#m7]    Onde estão os lavrad[E]ores?
Com seme[F#m7]ntes a lançar
Regam vida [A9]ao caminhar

Onde estão os [B9]chamados afora anunciar?  [C#m7]          [A9]
Humildes mas prontos, avançar               [B9]       [C#m7]
Somos nós  [A9]
Somos [E]nós

[Somente teclado]
Igreja, um corpo em serviço e amor                  [B9]
A casa do Espírito, voz do Senhor               [F#m7]

O braço estendido do Pai
Que em nós vivo está  [A9]

[Todos os instrumentos - dinâmica crescente]
Somos [E]nós
A noiva que vive a palavra à pregar              [B9]
Proclama o reino até Cristo voltar          [F#m7]
E até que Ele venha, por Ele resistirá               [A9]
[→ Intro]

 [C#m7]  Onde estão os que se unem?   [E]
Reun[F#m7]idos pra adorar
Aprender[A9] e ensinar      onde estão?

[C#m7]   Onde estão os que se doam?    [E]
Sempre pro[F#m7]ntos a ajudar
Acolhe[A9]r e consolar

E onde estão os [B9]chamados a serem sal e [C#m7]luz?                         [A]
  Parábolas vivas de Jesus  [B9]     [C#m7]
Somos [A9]nós!
Somos [E]nós
Igreja, um corpo em serviço e amor                [B9]
A casa do Espírito, voz do Senhor           [F#m7]
O braço estendido do Pai que em nós vivo está                  [A9]

Somos [E]nós
A noiva que vive a palavra à pregar                [B9]
Proclama o reino até Cristo voltar              [F#m7]
E até que Ele venha, por Ele resistirá            [A9]

Somos nós a[B/D#] igreja, eleita geração             [C#m7]
Sacerdócio real e santa nação               [E]
Somos povo de Deus pelo mundo a anunciar                   [A9]
As grandezas [B/D#]daquele que um dia nos chamou                          [C#m7]
E das trevas à luz nos resgatou                [E]
Para sempre é o seu santo nome, glorificar!                [B9]

[Somente teclado]
Somos [E]nós
Igreja, um corpo em serviço e amor                [B9/E]
A casa do Espírito, voz do Se[F#m7]nhor
O braço estendido do Pai que em nós vivo está                  [A9]

[Todos os instrumentos - dinâmica crescente]
Somos [E]nós
A noiva que vive a palavra à preg[B9]ar
Proclama o reino até Cristo vol[F#m7]tar
E até que Ele venha, por Ele re[A9]sistirá

Somos nós [C#m7](somos nós)
Somos nó[E]s (somos nós)
Oh-oh-oh-[F#m7]oh, oh-oh-oh-oh     [A9]
Somos nó[C#m7]s (somos nós)
Somos [E]nós (somos nós)
Oh-oh-[F#m7]oh-oh, oh-o[A9]h-oh-oh$c$, tom = 'C#m', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Igreja';
-- Cânticos: Incomparável  (tom G#m, confiança baixa)
update louvor.musicas set cifra = $c$[Somente teclado]
[Intro]
[G#m]     [F#/A#]     [B]

[G#m]Sei que Senhor Tu [F#/A#]me amas              [B9]
Incompar[E]ável és para mim                        [F#4]      [F#]
Não há nada [F#/E]tão real, como seu amor                [G#m]
Incom[E]parável és para mim                         [F#]

É maior [F#/E]que o meu saber
É maior [G#m]que o meu querer
Bem maior que [A]a minha vida             [F#]

Que é maior que [B9]os meus sonhos
Que é maior que os [D#m]meus planos
Bem maior que o [G#m]meu ser       [E]               [F#]

Se em tua presença, oh Deus[B9]                   [F#/A#]
Eu permanec[G#m]er     [G#m/F#]
Tua obra em minha vida[E], vai con[B/D#]tinuar          [C#m]      [F#]

Pois hoje sei [B9]que sou, frut[F#/A#]o desse amor       [E/G#]            [B9/F#]

E[C#m] livre,  [E7+]      [F#sus]       [F#]            pra te adorar
[→ Intro]

[Todos os instrumentos]
[G#m]Sei que Senhor Tu [F#/A#]me amas              [B9]
Incompar[E]ável és para mim                        [F#4]      [F#]
Não há nada [F#/E]tão real, como seu amor                [G#m]
Incom[E]parável és para mim                         [F#]

É maior [F#/E]que o meu saber
É maior [G#m]que o meu querer
Bem maior que [A]a minha vida             [F#]

Que é maior que [B9]os meus sonhos
Que é maior que os [D#m]meus planos
Bem maior que o [G#m]meu ser       [E]               [F#]

Se em tua presença, oh Deus[B9]                   [F#/A#]
Eu permanec[G#m]er     [G#m/F#]
Tua obra em minha vida[E], vai con[B/D#]tinuar          [C#m]      [F#]

Pois hoje sei [B9]que sou, frut[F#/A#]o desse amor       [E/G#]            [B9/F#]

E[C#m] livre,  [E7+]      [F#sus]       [F#]            pra te[C#m] ador[G#m]ar

Contigo andar      [E7+]       [A#m7(b5)]

Rec[D#]eber o teu[E7+] amor  [A#m7(b5)]

[D#]Viver teu querer              [E]     [F#11]        [F#]

Pra semp[C#m]re,            [F#]           e sempre [C#m]            [F#]

Pra semp[C#m]re,            [F#]           e sempre [C#m]          [E]        [F#]

Se em tua presença, oh Deus[B9]                   [F#/A#]
Eu permanec[G#m]er     [G#m/F#]
Tua obra em minha vida[E], vai con[B/D#]tinuar          [C#m]      [F#]

Pois hoje sei [B9]que sou, frut[F#/A#]o desse amor       [E/G#]            [B9/F#]

E[C#m] livre,  [E7+]      [F#sus]       [F#]

[Teclado, baixo e guitarra suave, bateria marcando nos pratos]

        Intro
pra te adorar$c$, tom = 'G#m', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Incomparável';
-- Cânticos: Laços de Amor  (tom E, confiança alta)
update louvor.musicas set cifra = $c$[Somente teclado]
Foi teu imenso amor que me [E]conquistou                    [B/D#]
Eu não pude [A/C#]resistir tão grande compai[A]xão                 [B]
Senhor[A]

[Todos os instrumentos – dinâmica suave]
Um coração assim que se [E]entregou por mim                       [B/D#]
Mesmo eu não[A/C#] merecendo, me amou,                    [A]
Me aceitou[B] em paz     [A9]

[Todos os instrumentos – dinâmica média]
Tu és para mim, mais [E]do que paixão                 [B/D#]
És o dono [A/C#]da minha vida, Senhor do meu viver[A].                    [B]
Meu [F#m7]Deus  [B7]

[Todos os instrumentos – dinâmica forte]
É [E]graça, Senhor, [B/D#]teu et[A/C#]erno favor      [B9]
[F#m7]Preso eu esto[E/G#]u por teus laços [A9]de amor,     [B9]
Je[A9]sus

     [E]   [B/D#]   [A/C#]    [A9]  [B9]    [B]

[Todos os instrumentos – dinâmica média]
Foi teu imenso amor que me [E]conquistou                    [B/D#]
Eu não pude [A/C#]resistir tão grande compai[A]xão                 [B]
Senhor[A]

Um coração assim que se[E] entregou por mim                     [B/D#]
Mesmo eu não[A/C#] merecendo, me amou,                    [A]
Me aceitou[B] em paz     [A9]

Tu és para mim, mais [E]do que paixão                [B/D#]
És o dono [A/C#]da minha vida, Senhor do meu viver[A].                    [B]
Meu [F#m7]Deus  [B7]

[Todos os instrumentos – dinâmica forte]
É [E]graça, Senhor, [B/D#]teu et[A/C#]erno favor      [B9]
[F#m7]Preso eu esto[E/G#]u por teus laços [A9]de amor,     [B9]

É [E]graça, Senhor, [B/D#]teu et[A/C#]erno favor      [B9]
[F#m7]Preso eu esto[E/G#]u por teus laços [A9]de amor,     [B9]
Je[A9]sus    [A9]     [E]$c$, tom = 'E', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Laços de Amor';
-- Cânticos: Louve  (tom C, confiança alta)
update louvor.musicas set cifra = $c$[Intro]
[C]  [C4]  [C]

Eu[C] louvo nos vales
E [C4]louvo nos [C]montes
[G]Louvo no dia[F] e louvo na [C]noite

Eu [C]louvo se vejo que [C4]estou cer[C]cado
Pois [G]meus inim[F]igos serão derro[C]tados

Enqu[G]anto eu viver
Minha [F]alma  irá cantar

[Am]Louv[F]e ao Sen[C]hor
Todo o meu [G]Ser
[Am]Louv[F]e ao Senh[C]or
Todo o meu [G]Ser

[C]Eu louvo se vejo e louvo se não   [C4]         [C]
Eu louvo po[G]is sei que es[F]tou em suas mãos                   [C]
Guerreio[C] louvando em adoração        [C4]       [C]
[G]Com meu louvor muralhas ca[F]irão                [C]
Enquanto [G]eu viver
Minha alma  irá[F] cantar

[Am]Louv[F]e ao Senhor   [C]
Todo o meu Ser       [G]
[Am]Louv[F]e ao Senhor   [C]
Todo o meu Ser       [G]

[Am]Não vou me calar
Meu Deus [F]vivo está
[C]Como não te adorar        [G]
[Am]Louv[F]e ao Senhor   [C]
Todo o meu Ser      [G]

[Passagem]
[C]  [C4]  [C]

[C]Louvo ao Rei louvo ao[C4] Senhor
[G/C]Louvo o Cristo que ressuscit[F/C]ou
[C]Louvo aquele que é justo e fiel[F/C]
O [G/C]Deus soberano na terra e céu  [F/C]

[C]Louvo ao Rei louvo ao [Dm]Senhor
[Am]Louvo o Cristo que ressuscito[F]u
[C]Louvo aquele que e justo e[Dm] fiel
O [Am]Deus soberano na terra e céu [F]

[Am]Louv[F]e ao Senhor  [C]
Todo o meu Ser        [G]
[Am]Louv[F]e ao Senhor    [C]
Todo o meu [G]Ser

[Am]Não vou me calar
Meu Deus [F]vivo está
[C]Como não te adorar        [G]
[Am]Não vou me calar
Meu [F]Deus vivo está
[C]Como não te [G]adorar

[Am]Louv[F]e ao Sen[C]hor
Todo o meu [G]Ser

[C]Tudo que tem fôlego louve ao senhor
Louve ao Senhor
Tudo que tem fôlego louve ao senhor
Louve ao Senhor

[C]Tudo que tem fôlego louve ao senhor
Louve ao Senhor
Tudo que tem fôlego louve ao senhor
Louve ao Senhor$c$, tom = 'C', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Louve';
insert into louvor.musicas (titulo, artista, tom, cifra, categoria, tom_revisar) select 'Louve', '', 'C', $c$[Intro]
[C]  [C4]  [C]

Eu[C] louvo nos vales
E [C4]louvo nos [C]montes
[G]Louvo no dia[F] e louvo na [C]noite

Eu [C]louvo se vejo que [C4]estou cer[C]cado
Pois [G]meus inim[F]igos serão derro[C]tados

Enqu[G]anto eu viver
Minha [F]alma  irá cantar

[Am]Louv[F]e ao Sen[C]hor
Todo o meu [G]Ser
[Am]Louv[F]e ao Senh[C]or
Todo o meu [G]Ser

[C]Eu louvo se vejo e louvo se não   [C4]         [C]
Eu louvo po[G]is sei que es[F]tou em suas mãos                   [C]
Guerreio[C] louvando em adoração        [C4]       [C]
[G]Com meu louvor muralhas ca[F]irão                [C]
Enquanto [G]eu viver
Minha alma  irá[F] cantar

[Am]Louv[F]e ao Senhor   [C]
Todo o meu Ser       [G]
[Am]Louv[F]e ao Senhor   [C]
Todo o meu Ser       [G]

[Am]Não vou me calar
Meu Deus [F]vivo está
[C]Como não te adorar        [G]
[Am]Louv[F]e ao Senhor   [C]
Todo o meu Ser      [G]

[Passagem]
[C]  [C4]  [C]

[C]Louvo ao Rei louvo ao[C4] Senhor
[G/C]Louvo o Cristo que ressuscit[F/C]ou
[C]Louvo aquele que é justo e fiel[F/C]
O [G/C]Deus soberano na terra e céu  [F/C]

[C]Louvo ao Rei louvo ao [Dm]Senhor
[Am]Louvo o Cristo que ressuscito[F]u
[C]Louvo aquele que e justo e[Dm] fiel
O [Am]Deus soberano na terra e céu [F]

[Am]Louv[F]e ao Senhor  [C]
Todo o meu Ser        [G]
[Am]Louv[F]e ao Senhor    [C]
Todo o meu [G]Ser

[Am]Não vou me calar
Meu Deus [F]vivo está
[C]Como não te adorar        [G]
[Am]Não vou me calar
Meu [F]Deus vivo está
[C]Como não te [G]adorar

[Am]Louv[F]e ao Sen[C]hor
Todo o meu [G]Ser

[C]Tudo que tem fôlego louve ao senhor
Louve ao Senhor
Tudo que tem fôlego louve ao senhor
Louve ao Senhor

[C]Tudo que tem fôlego louve ao senhor
Louve ao Senhor
Tudo que tem fôlego louve ao senhor
Louve ao Senhor$c$, 'Cânticos', false where not exists (select 1 from louvor.musicas where categoria = 'Cânticos' and titulo = 'Louve');
-- Cânticos: Maranata  (tom Eb, confiança baixa)
update louvor.musicas set cifra = $c$[Somente teclado]
[Intro (2x)]
[Cm7]    [Ab]  [Eb]   [Bb]

[Cm7]Tu és a minha luz, a mi[Ab]nha salvação
E a Ti[Eb] me renderei    [Bb]
[Cm7]Se ao Teu lado estou, seguro em[Ab] tuas mãos
Eu nad[Eb]a temerei     [Bb]

[Ab]Oh   [Bb]Oh    [Cm7]Oh, Tu [Bb/D]és       [Eb] Santo oh Senhor  [Bb]
[Ab]Oh   [Bb]Oh    [Cm7]Oh, Tu és Dig[Eb]no de Louvor     [Bb]

[Ab]Só em Ti confiarei[Eb], em nada temerei.   [Cm]
Em frente eu irei, poi[Bb]s eu sei que vivo estás                 [Ab]
E um dia volt[Cm7]arás, do céu pra nos buscar               [Eb]
Pra sempre reinará[Bb]s, Aleluia
[→ Intro]

[Todos os instrumentos – dinâmica média]
[Cm7]Tu és a minha luz, a mi[Ab]nha salvação
E a Ti[Eb] me renderei    [Bb]
[Cm7]Se ao Teu lado estou, seguro em[Ab] tuas mãos
Eu nad[Eb]a temerei     [Bb]

[Ab]Oh   [Bb]Oh    [Cm7]Oh, Tu [Bb/D]és       [Eb] Santo oh Senhor  [Bb]
[Ab]Oh   [Bb]Oh    [Cm7]Oh, Tu és Dig[Eb]no de Louvor     [Bb]

[Ab]Só em Ti confiarei[Eb], em nada temerei.   [Cm]
Em frente eu irei, poi[Bb]s eu sei que vivo estás                 [Ab]
E um dia volt[Cm7]arás, do céu pra nos buscar               [Eb]

Pra sempre reinará[Bb]s, Aleluia

[Ab]Só em Ti confiarei[Eb], em nada temerei.   [Cm]
Em frente eu irei, poi[Bb]s eu sei que vivo estás                 [Ab]
E um dia volt[Cm7]arás, do céu pra nos buscar               [Eb]
Pra sempre reinará[Bb]s, Aleluia

    [Eb]   [Ab]   [Eb]    [Bb]

[Somente teclado]
Vem Jesus, [Eb]vem Jesus        [Ab]
Maranata[Eb], ora vem Senhor Jesus.              [Bb]

[Todos os instrumentos - crescendo]
Vem Jesus, [Eb]vem Jesus        [Ab]
Maranata[Eb], ora vem Senhor Jesus.              [Bb]

[Todos os instrumentos – dinâmica forte]
Vem Jesus, [Eb]vem Jesus        [Ab]
Maranata[Eb], ora vem Senhor Jesus.              [Bb]

[Ab]Só em Ti confiarei[Eb], em nada temerei.   [Cm]
Em frente eu irei, poi[Bb]s eu sei que vivo estás                 [Ab]
E um dia volt[Cm7]arás, do céu pra nos buscar               [Eb]
Pra sempre reinará[Bb]s, Aleluia

[Ab]Só em Ti confiarei[Eb], em nada temerei.   [Cm]
Em frente eu irei, poi[Bb]s eu sei que vivo estás                 [Ab]
E um dia volt[Cm7]arás, do céu pra nos buscar               [Eb]
Pra sempre reinará[Bb]s, Aleluia        [Ab]$c$, tom = 'Eb', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Maranata';
-- Cânticos: Maravilhoso És  (tom G, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica suave]
[Intro]
[G]   [G/B]   [C/D]   [G]    [C]    [G/B]   [Am]   [D]

[G]Quão formoso és,   Rei do[G/B] univer[C/D]so              [G]
Sua glória[C] enche [G/B]a terra, ench[Am]e o céu[Am/G]                 [D]
Sua glória[C] enche a terra, sua gl[D/C]ória enche o [Bm]céu                      [Em]
Sua glór[Am]ia enche a minha   v i d a   Senhor [Dsus]                   [G]      [D7]

[G]Quão formoso és,   Rei do[G/B] univer[C/D]so              [G]
Sua glória[C] enche [G/B]a terra, ench[Am]e o céu[Am/G]                 [D]
Sua glória[C] enche a terra, sua gl[D/C]ória enche o [Bm]céu                      [Em]
Sua glór[Am]ia enche a minha   v i d a   Senhor [Dsus]                   [G]      [D7]

[Todos os instrumentos – dinâmica forte]
Maravilhoso é [G]estar em tua [G/B]presença                [C]
Maravilhoso [Am]é poder te adora[Am/G]r            [D/F#]
Maravilhoso [Bm]é tocar em suas vestes              [Em]
Maravilhoso é[Am] te contempla[D7]r Senhor.                [G]           [D]

[Todos os instrumentos – dinâmica suave]
[G]Quão formoso és,   Rei do[G/B] univer[C/D]so              [G]
Sua glória[C] enche [G/B]a terra, ench[Am]e o céu[Am/G]                 [D]
Sua glória[C] enche a terra, sua gl[D/C]ória enche o [Bm]céu                      [Em]
Sua glór[Am]ia enche a minha   v i d a   Senhor [Dsus]                   [G]      [D7]

[Todos os instrumentos – dinâmica forte]
Maravilhoso é [G]estar em tua [G/B]presença                [C]
Maravilhoso [Am]é poder te adora[Am/G]r            [D/F#]
Maravilhoso [Bm]é tocar em suas vestes              [Em]

Maravilh[Am]oso é te cont[D7]emplar Senhor.           [G]           [D]

Maravilhoso é [G]estar em tua [G/B]presença                [C]
Maravilhoso [Am]é poder te adora[Am/G]r            [D/F#]
Maravilhoso [Bm]é tocar em suas vestes              [Em]
Maravilh[Am]oso é te cont[D7]emplar Senhor.           [G]           [D/F#]     [Em]
Maravilh[Am]oso é te cont[D7]emplar Senhor.           [G]           [D/F#]     [Em]
Maravilh[Am]oso é te cont[D7]emplar Senhor.           [G]$c$, tom = 'G', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Maravilhoso És';
-- Cânticos: Me derramar  (tom G, confiança baixa)
update louvor.musicas set cifra = $c$[Todos os instrumentos – Dinâmica suave]
[Intro]
[G]   [D/F#]    [Em7]    [C]    [G]   [D/F#]   [Em7]   [C]    [D]

Eis me aqui [G9]outra vez[D/F#]

[Em7]Diante de ti abro o meu cora[C9]ção

Meu clamor tu[G9] escutas   [D/F#]

E [Em7]fazes cair as barreira[C9]s em mim

És fi[G9]el Senhor e dizes [D/F#]

Pala[Em7]vras de amor e esperança sem fi[C9]m

Ao sentir [G9]  teu[D/F#] toque

Por tu[Em7]a bondade libertas [C9]meu ser

[Dinâmica crescente]
No ca[Am7]lor [Bm7]deste lug[C9]ar eu [D]venho

[G9]Me derramar dizer que[D/F#] te amo

[Em7]Me derramar dizer-te[C9] preciso

[G9]Me derramar dizer que [D/F#]sou grato

[Em7]Me derramar dizer qu[C9]e é formoso
[→ [intro]]

[Todos os instrumentos – Dinâmica suave]
Eis me aqui [G9]outra vez[D/F#]

[Em7]Diante de ti abro o meu cora[C9]ção

Meu clamor tu[G9] escutas   [D/F#]

E [Em7]fazes cair as barreira[C9]s em mim

És fi[G9]el Senhor e dizes [D/F#]

Pala[Em7]vras de amor e esperança sem fi[C9]m

Ao sentir [G9]  teu[D/F#] toque

Por tu[Em7]a bondade libertas [C9]meu ser

[Dinâmica forte]
No ca[Am7]lor [Bm7]deste lug[C9]ar eu [D]venho

[G9]Me derramar dizer que[D/F#] te amo

[Em7]Me derramar dizer-te[C9] preciso

[G9]Me derramar dizer que [D/F#]sou grato

[Em7]Me derramar dizer qu[C9]e é formoso

[Somente violão]
[G9]Me derramar dizer que[D/F#] te amo

[Em7]Me derramar dizer-te[C9] preciso

[Todos os instrumentos - Dinâmica forte]
[G9]Me derramar dizer que [D/F#]sou grato

[Em7]Me derramar dizer qu[C9]e é formoso
[→ Intro]$c$, tom = 'G', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Me derramar';
-- Cânticos: Meu tesouro  (tom Bm, confiança média)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica suave]
[Intro (2x)]
[Bm] [G] [D]

Meu tesouro [Bm]não está [G]nessa terra  e ninguém vai[D] roubar
o que Deus pre[Em]parou é impossível de imaginar      [G]                         [A]
Minhas riquezas [Bm]não estão [G]neste mundo                  [D]
O meu co[Em]ração está sedento por Ti
vou viver só[G] para o Teu louvor                  [A]

O Me[G]u maior desejo é
faz[A]er Tua vontade em minha vida                   [Bm]
[G]O meu maior projeto é
acu[A]mular tesouros no céu             [Bm]          [E/G#]        [G]
Onde a traça não corrói  [Bm]                    [A/C#]
Onde ladroes nunca irão chegar         [Em]                 [G]
E é certamente onde um dia eu irei morar       [D/F#]                     [E]           [G]

[Todos os instrumentos – dinâmica forte]
Meu respirar e meu [D]andar                 [A]
Eu entrego a [Em]Ti            [G]
Eu buscarei Teu[Bm] reino, Senhor                       [E]
Meu tesouro só encontro em Ti                          [G]

[Interlúdio (2x)]
[Bm] [Bm/A] [E/G#] [Em/G]       [G]

[Somente teclado]
Meu respirar e meu [D]andar                 [A]
Eu entrego a [Em]Ti            [G]
Eu buscarei Teu[Bm] reino, Senhor                       [E]
Meu tesouro só encontro em Ti                          [G]

[Todos os instrumentos – dinâmica forte]
Meu respirar e meu [D]andar                 [A]
Eu entrego a [Em]Ti            [G]
Eu buscarei Teu[Bm] reino, Senhor                       [E]
Meu tesouro só encontro em Ti                          [G]

[Bm]   [Bm/A]       Meu respirar  [E/G#]     [Em/G]
[Bm]   [Bm/A]       Meu respirar  [E/G#]     [Em/G]         [G]$c$, tom = 'Bm', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Meu tesouro';
-- Cânticos: Mãos do Oleiro  (tom G, confiança alta)
update louvor.musicas set cifra = $c$[Somente teclado e violão]
[Intro]
[G]   [Em7]   [F]   [D4] [D]

[G]Lindo Senhor, maravilho[D/F#]so sei muito bem[C9]
[Cm6]Que os meus dias todos es[Em7(9)]tão dentro [G/A]do
[A7/C#]Teu  per[D4]feito [D]plano

[Todos os instrumentos – dinâmica suave]
[G]Chama-me para tua presença [D/F#]guia-me por         [C9]
[Eb]Teu Santo Espírito leva-me oh[Em7] Deus
A viver[G/A] através[A9/C#]      [D4]de teus [D]olhos

[Todos os instrumentos – dinâmica forte ]
[Em7]O  que me atrai é teu ch[D/F#]amado estou               [G]
Aqui eu sei me[C/G]  queres     [G]   perto de[D/F#] Ti             [Em7]
[G/A]Guia-[A7(9)]me   oh [D4]Deus[D]

[G]Toma-me, usa-me [D/F#]enche-me,[Am7] molda-me         [D/E]      [Em7]
O bar[F]ro sou,
[C/E]E estou em tuas mãos          [Am7]       [G/B]      [C]     [C/D]       [D/F#]
[G]Chama-me, guia-me [D/F#]anda ao meu[Am7] La--do         [D/E]    [Em7]
o ba[F]rro sou, e estou em tu[C/E]as Mãos               [Am7]        [G/B]     [D]

[Todos os instrumentos – dinâmica suave]
[G]Chama-me para tua presença [D/F#]guia-me por         [C9]
[Eb]Teu Santo Espírito leva-me oh[Em7] Deus
A viver[G/A] através[A9/C#]      [D4]de teus [D]olhos

[Todos os instrumentos – dinâmica forte ]
[Em7]O  que me atrai é teu ch[D/F#]amado estou               [G]
Aqui eu sei me[C/G]  queres     [G]   perto de[D/F#] Ti             [Em7]
[G/A]Guia-[A7(9)]me   oh [D4]Deus[D]

[G]Toma-me, usa-me [D/F#]enche-me,[Am7] molda-me         [D/E]      [Em7]
O bar[F]ro sou,
[C/E]E estou em tuas mãos          [Am7]       [G/B]      [C]     [C/D]       [D/F#]
[G]Chama-me, guia-me [D/F#]anda ao meu[Am7] La--do         [D/E]    [Em7]
O bar[F]ro sou,
[C/E]E estou em tuas mãos          [Am7]       [G/B]      [C]     [C/D]       [D/F#]
[Somente teclado e violão]
[G]Toma-me, usa-me [D/F#]enche-me,[Am7] molda-me         [D/E]      [Em7]
O bar[F]ro sou,
[C/E]E estou em tuas mãos          [Am7]       [G/B]      [C]     [C/D]       [D/F#]

[Todos os instrumentos – dinâmica forte ]
[G]Chama-me, guia-me [D/F#]anda ao meu[Am7] La--do         [D/E]    [Em7]
O bar[F]ro sou,
[C/E]E estou em tuas mãos          [Am7]        [G/B]     [D]$c$, tom = 'G', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Mãos do Oleiro';
-- Cânticos: Nas estrelas  (tom A, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica forte]
[Intro (2x)]
[A]    [F#m]   [D]    [E]

[A]Nas estre[F#m]las vejo a sua mão[D],      [E]

[A]e no [F#m]vento ouço a sua voz[D].      [E]

[A]Deus domin[A7]a sobre terra e ma[D]r.                       [F]

Tudo Ele é pra mim.     [E]

[A]Eu sei o [F#m]sentido do [D]natal,   [E]

[A]pois na história[F#m] tem o seu lug[D]ar.    [E]

[A]Cristo vei[A7]o para nos sal[D]var.                  [F]

Tudo[E] Ele é pra mim

[D]Até que um dia seu amor senti,                  [C#m7]
Sua imensa graça recebi.                              [Bm7]

Descobri então que Deus não vive longe lá no céu,              [E]
Sem se importar comigo.

[A]Mas agora[F#m] ao meu lado est[D]á.       [E]

[A]Cada dia[F#m] sinto seu [D]cuidar     [E]

[A]ajudando-m[A7]e a caminhar[D]. [C#m]    [Bm7]

[E4]Tudo Ele é pr[E]a mim.
[→ Intro]

[A]Nas estre[F#m]las vejo a sua mão[D],      [E]

[A]e no [F#m]vento ouço a sua voz[D].      [E]

[A]Deus domin[A7]a sobre terra e ma[D]r.                       [F]
Tudo Ele é pra mim.     [E]

[A]Eu sei o [F#m]sentido do [D]natal,   [E]

[A]pois na história[F#m] tem o seu lug[D]ar.    [E]

[A]Cristo vei[A7]o para nos sal[D]var.                  [F]

Tudo[E] Ele é pra mim

[D]Até que um dia seu amor senti,                  [C#m7]
Sua imensa graça recebi.                              [Bm7]

Descobri então que Deus não vive longe lá no céu,              [E]
Sem se importar comigo.

[A]Mas agora[F#m] ao meu lado est[D]á.       [E]

[A]Cada dia[F#m] sinto seu [D]cuidar     [E]

[A]ajudando-m[A7]e a caminhar[D]. [C#m]    [Bm7]

[E4]Tudo Ele é pr[E]a mim.    [A]            [F#m]

[D]Tudo Ele é pra[E] mim.   [A]      [F#m]

[D]Tudo é Jesus pra[E] mim.       [A]$c$, tom = 'A', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Nas estrelas';
-- Cânticos: Nosso Deus é Poderoso  (tom B, confiança baixa)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica forte]
         [B]    [F#]    [G#m]    [E]
[→ Intro]

Poderoso,[B]  nunca falhará,     [F#]
[G#m]Maravilhoso DEUS.  [E]
Mais  que buscamos,  [B]mais que pedimos,                   [F#]
[G#m]Grandes coisa[E]s faz.[F#]

Ressurgiu e[B] a morte venceu,    [F#]
Nosso Deus é[G#m7] poderoso.      [E]
Em seu nome, [B/D#]vamos vencer,             [F#/A#]
Nosso Deus é[G#m7] poderoso.      [E]

  [B]    [F#]    [G#m]    [E]

Deus conosco, se[B]mpre perto está       [F#]
[G#m]dando a soluçã[E]o
Mais que sabemos. [B]Mais do que esperamos                    [F#]
[G#m]Grandes co[E]isas faz. [F#]

Ressurgiu e[B] a morte venceu,    [F#]
Nosso Deus é[G#m7] poderoso.      [E]
Em seu nome, [B/D#]vamos vencer,             [F#/A#]
Nosso Deus é[G#m7] poderoso.      [E]

  [B]    [F#]    [G#m]    [E]

Deus conosco, [B]nos conduzirá.         [F#]
Jamais nos deixa.... Jam[G#m]ais nos deixa....        [E]

Deus por nós  [B/D#]quer nos abraçar,        [F#/A#]
Ele nunca falha, [G#m]ele nunca falha.      [E]

[Somente teclado]
Ressurgiu e[B] a morte venceu,    [F#]
Nosso Deus é[G#m7] poderoso.      [E]
Em seu nome, [B/D#]vamos vencer,             [F#/A#]
Nosso Deus é[G#m7] poderoso.      [E]

[Todos os instrumentos – dinâmica forte]
Ressurgiu e[B] a morte venceu,    [F#]
Nosso Deus é[G#m7] poderoso.      [E]
Em seu nome, [B/D#]vamos vencer,             [F#/A#]
Nosso Deus é[G#m7] poderoso.      [E]
Nosso Deus é[G#m7] poderoso.      [E]
Nosso Deus é[G#m7] poderoso.      [E]$c$, tom = 'B', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Nosso Deus é Poderoso';
-- Cânticos: O Amor de Deus  (tom A, confiança média)
update louvor.musicas set cifra = $c$[Somente teclado]
[Intro]
[D9]  [E]   [A9/C#]  [D9]
            [D9]  [E]   [A]

[A]Graça sob Graça recebi
[F#m7]E da plenitude renasci
[E]Quando atraído me encontr[D9]ei
No amor de [A]Deus

[A]Viva e poderosa salvação
[F#m7]Luz que me alcançou na escuridão
[E]Todo meu pecado se apag[D9]ou
No amor de [A]Deus

[Instrumentos - dinâmica suave - bateria marcando]
Logo [D9]eu, um pobre pecad[E]or
Logo [A/C#]eu tão fraco e tão devedor   [D9]
Logo[Bm7] eu, de graça rece[E4]bi
O amor de [A9]Deus    [A4]
Logo eu, [D9]finito e carnal         [E]
Logo eu[A/C#], diante de um Deus imortal           [D9]
Logo eu,[Bm7] de graça recebi      [E4]
O amor de Deus           [D]   [E]   [A/C#]      [D9]

[Todos os instrumentos - dinâmica média]
[A]Graça sob Graça recebi
[F#m7]E da plenitude renasci
[E]Quando atraído me encontrei             [D9]
No amor de [A]Deus

[A]Viva e poderosa salvação
[F#m7]Luz que me alcançou na escuridão
[E]Todo meu pecado se apagou                [D9]
No amor de Deus            [A]

Logo [D9]eu, um pobre pecad[E]or
Logo [A/C#]eu tão fraco e tão devedor      [D9]
Logo eu,[Bm7] de graça recebi           [E4]
O amor de [A9]Deus
Logo eu, [D9]finito e carnal   [E/G#]
Logo eu[A/C#], diante de um Deus imortal           [D9]
Logo [Bm7]eu, de graça rece[E4]bi
O amor de [A9]Deus

[Todos os instrumentos - dinâmica forte]
O Amor de Deus é ric[A9]o em benefícios
O amor de Deus não [F#m7]mede sacrifícios
Dos braços desse amor recebo o per[E]dão                     [Bm7]
Comprado por Jesus         [F#m7]      [E]

O amor de Deus é puro[A9] e consciente
Como as manhãs, é firme[F#m7] e constante
Que se entregou na cruz e a morte derro[E]tou                     [Bm7]
Amor de Jesus         [D]     [E]    [A/C#]       [D9]      [D9]     [E]    [D9]

[Somente teclado]
Logo [D9]eu, um pobre pecad[E]or
Logo [A/C#]eu tão fraco e tão [D9]devedor
Logo eu[Bm7], de graça recebi    [E4]
          A9.
O amor de Deus

[Todos os instrumentos - crescendo]
Logo [D9]eu, finito e car[E/G#]nal
Log[A/C#]o eu, diante de um Deus [D9]imortal
Logo [Bm7]eu, de graça rece[E4]bi

[Todos os instrumentos - dinâmica forte]
O amor de [D]Deus [E]   [A/C#]      [D9]
O amor de [D9]Deus [E]   [D9]$c$, tom = 'A', tom_revisar = true where categoria = 'Cânticos' and titulo = 'O Amor de Deus';
-- Cânticos: O meu louvor é fruto  (tom Dm, confiança alta)
update louvor.musicas set cifra = $c$[Todos os intrumentos – dinâmica suave]
[Intro]
[F]   [Bb7+]   [Em7(b5)] [A713b]
            [Dm7]   [Dm7/C]   [Bb7+]  [Asus]   [Dm7]   [Dsus]

O me[Dm]u louvor é fruto do meu amor [Em7(b5)]por ti Jesus         [A713b]
De láb[Dm7]ios que confessam [Dm7/C]o teu nome     [Bb7+]       [Gm7]     [C79]
É fr[F]uto de tua graça e[Bb7+] da paz que en[Em7(b5)]contro em ti              [A713b]
Dm7           Dm7/C         Bb7+             Asus                     E do teu Espírito que habita em mim,
Que habit[Dm7]a em mim.     [Dsus]

O me[Dm]u louvor é fruto do meu amor [Em7(b5)]por ti Jesus         [A713b]
De láb[Dm7]ios que confessam [Dm7/C]o teu nome     [Bb7+]       [Gm7]     [C79]
É fr[F]uto de tua graça e[Bb7+] da paz que en[Em7(b5)]contro em ti              [A713b]
[Dm7]E do teu Espír[Dm7/C]ito que habita[Bb7+] em mim,         [Asus]
Que habit[Dm7]a em mim.            [D7]

[Todos os intrumentos – dinâmica forte]
[Gm] Ainda que as treva[C79]s, venham[F7+] me cercar             [Bb7+]
[Gm]Ainda que os montes[C79] desabem sobre[F7+] mim               [Bb7+]
Meus lábio[Em7(b5)]s não se[A713b] fecharão         [Dm]     [Dm/C]
Pra sem[Bb]pre hei de[A713b] te louvar.      [Dm]     [Dsus]

[Todos os intrumentos – dinâmica média]
O me[Dm]u louvor é fruto do meu amor [Em7(b5)]por ti Jesus         [A713b]
De láb[Dm7]ios que confessam [Dm7/C]o teu nome     [Bb7+]       [Gm7]     [C79]
É fr[F]uto de tua graça e[Bb7+] da paz que en[Em7(b5)]contro em ti              [A713b]
[Dm7]E do teu Espír[Dm7/C]ito que habita[Bb7+] em mim,         [Asus]
Que habit[Dm7]a em mim.            [D7]

[Todos os intrumentos – dinâmica forte]
[Gm]Ainda que cadeias,[C79] venham [F7+]me prender              [Bb7+]
[Gm]Ainda que os homens[C79] se levantem contr[F7+]a mim                [Bb7+]
Meus lábio[E]s não se [A713b]fecharão          [Dm]     [Dm/C]
Pra sem[Bb7+]pre hei [A713b]de te louvar.    [Dm]    [D]   [D/F#]

[Gm]Ainda que cadeias,[C79] venham [F7+]me prender              [Bb7+]
[Gm]Ainda que os homens[C79] se levantem contr[F7+]a mim                [Bb7+]
Meus lábio[E]s não se [A713b]fecharão          [Dm]     [Dm/C]
Pra sem[Bb7+]pre hei [A713b]de te louvar.    [Dm]
Pra sem[Bb7+]pre hei [A713b]de te louvar.    [Dm]
Pra sem[Bb7+]pre hei [A713b]de te louvar.    [Dm]$c$, tom = 'Dm', tom_revisar = false where categoria = 'Cânticos' and titulo = 'O meu louvor é fruto';
-- Cânticos: Oceanos  (tom D, confiança média)
update louvor.musicas set cifra = $c$[Somente teclado]
[Intro]
[Bm]  [A/C#]    [D]     [A]     [G]

[Bm]Tua voz me chama sobre as ág[A/C#]uas,      [D]
Onde os meus pés podem falhar[A]                  [G]
[Bm]E ali te encontro no mi[A/C#]stério [D]
em meio ao mar, confi[A]arei            [G]

[G]Ao teu nome [D]clamarei        [A]
[G]E alem das ondas ol[D]harei          [A]
Se o mar crescer some[G]nte em ti descansarei       [D]             [A]
Pois eu sou teu e tu[G] és meu [A]        [Bm]       [A/C#]     [D]  [A]  [G]

[Todos os instrumentos – dinâmica fraca]
[Bm]Tua graça cobre os meus temo[A/C#]res        [D]
tua forte mão me[A] guiará           [G]
[Bm]se estou cercado pelo   [A/C#]medo    [D]
Tu és fiel, [A]não vais falhar         [G]

[Todos os instrumentos – dinâmica forte]
[G]e ao teu nome [D]clamarei          [A]
[G]e alem das ondas [D]olharei          [A]
Se o mar crescer soment[G]e em ti descansarei     [D]                  [A]
Pois eu sou teu e tu és[G] meu     [A]    [Bm]      [A/C#]        [D]    [A]     [G]

  [Bm]   [A/C#]    [D]   [A]    [G]

[Somente teclado]
[Bm]Guia-me para que em tudo em ti [G]confie
Sobre as águas eu [D]caminhe,

 Por onde[A] quer que chames
[Bm]Leva-me mais fundo do que já [G]estive
E minha fé ser[D]á mais firme, Meu Senhor, em tua presenç[A]a

[Instrumentos crescendo]
[Bm]Guia-me para que em tudo em ti [G]confie
Sobre as águas eu [D]caminhe,
 Por onde[A] quer que chames
[Bm]Leva-me mais fundo do que já [G]estive
E minha fé ser[D]á mais firme, Meu Senhor, em tua presenç[A]a

[Todos os instrumentos – dinâmica forte]
[G]Guia-me para que em tudo em ti conf[D]ie
Sobre as águas [A]eu caminhe, Por onde quer que chames[Em]
[G]Leva-me mais fundo do que já esti[D]ve
E minha fé será[A] mais firme, Meu senhor, em tua prese[Em]nça

[G]Ao teu nome [D]clamarei         [A]
[G]E além das ondas ol[D]harei          [A]
[G]Somente em ti descan[D]sarei          [A]
Eu sou teu e [G]tu és [A]meu. [Bm]       [A/C#]     [D]  [A]  [G]    [Bm]   [A/C#]     [D]  [A]  [G]$c$, tom = 'D', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Oceanos';
-- Cânticos: Oh Deus  (tom F, confiança alta)
update louvor.musicas set cifra = $c$[Somente teclado e violão]
[Intro]
[F] [C/E]   [Bb/D] [C9]   [Bb] [F/A]   [Gm7] [C9]

[F9]    Os poderos[C/E]os príncipes e reis[Bb/D]        [C9]
[Bb]    Se prostram em Tua pres[F/A]ença       [Gm7]    [C9]
[F9]    E não há nada[C/E] que possa resistir     [Bb/D]      [C9]
[Bb]    O grande brilho da [F/A]Tua glória       [G/B]     [C9]
[Dm7]    Porque [Dm/C]só o Senhor é grande   [Bb]        [C]
[Dm7]     E não há De[C/E]us que seja grand[F9]e co[Gm7]mo Tu [F/A]    [Bb]   [C9]

[Todos os instrumentos - dinâmica suave]
[F]    Ó Deu[C/F]s, quanto mais perto [Bb/F]de Ti estou                  [C/F]
[F]     Mais [C/F]eu     [F/A] quero estar   [Bb]    [C9]
[F]   Estare[C/F]i para sempr[Bb/F]e prostrado aos Te[C/F]us pés                 [Eb]    [Bb/D]
 Ó Grande[Bb/C] Eu Sou       [F]   [Bb/D]     [C/E]

[F]    Ó Deu[C/F]s, quanto mais perto [Bb/F]de Ti estou                  [C/F]
[F]     Mais [C/F]eu     [F/A] quero estar   [Bb]    [C9]
[F]   Estare[C/F]i para sempr[Bb/F]e prostrado aos Te[C/F]us pés                 [Eb]    [Bb/D]
 Ó Grande[Bb/C] Eu Sou       [Dm7]     [Gm7]     [C9]

[Todos os instrumentos - dinâmica média]
[F9]    Dominas toda [C/E]terra, céus e mar   [Bb/D]       [C9]
[Bb]Tudo se rende ao [F/A]som do Teu Nome             [Gm7]     [C9]
[F9]    Não há ninguém no céu[C/E] semelhante a Ti          [Bb/D]         [C9]
[Bb]Tu és o Todo-P[F/A]oderoso Senh[G/B]or.      [C9]
[Dm7]      Porque[Dm/C] só o Senhor é Santo   [Bb]      [C]
[Dm7]     E não há De[C/E]us que seja Sa[F9]nto [Gm7]como [F/A]Tu   [Bb]   [C9]

[Todos os instrumentos - dinâmica forte]
[F]    Ó Deu[C/F]s, quanto mais perto [Bb/F]de Ti estou                  [C/F]
[F]     Mais [C/F]eu     [F/A] quero estar   [Bb]    [C9]
[F]   Estare[C/F]i para sempr[Bb/F]e prostrado aos Te[C/F]us pés                 [Eb]    [Bb/D]
 Ó Grande[Bb/C] Eu Sou       [F]   [Bb/D]     [C/E]

[F]    Ó Deu[C/F]s, quanto mais perto [Bb/F]de Ti estou                  [C/F]
[F]     Mais [C/F]eu     [F/A] quero estar   [Bb]    [C9]
[F]   Estare[C/F]i para sempr[Bb/F]e prostrado aos Te[C/F]us pés                 [Eb]    [Bb/D]
 Ó Grande[Bb/C] Eu Sou       [Dm7]     [Dm7/C]
Prostrado aos Teus pés       [Gm7]      [C]
 Ó Grande Eu Sou        [Dm7]     [Dm7/C]
Prostrado aos Teus pés       [Gm7]      [C]
 Ó Grande Eu Sou        [Dm7]     [Dm7/C]$c$, tom = 'F', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Oh Deus';
-- Cânticos: Oh Profundidade  (tom C, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos - dinâmica média]
[Intro (2x)]
[C]   [Am]   [Dm]   [G]

[C]Oh! profundidade das [Am]riquezas         [Dm]    [G]
[C]E da sabedoria e do [Am]conhecimento de Deus       [F]                      [G]
[F]Quão insondáveis seus juízos        [G/F]
Impen[Em]etráveis Seus[Am] caminhos
[Dm]Quem conheceu a mente do Senhor[G]                       [Gm]    [C7]
Que[F]m primeiro [G/F]deu a Ele
E depois [Em]recebeu      [Am]
Porque Dele e [Dm]por Ele E pra Ele                [G]
São todas as[C] coisas    [F/G]

[C]Oh! profundidade das [Am]riquezas         [Dm]    [G]
[C]E da sabedoria e do [Am]conhecimento de Deus       [F]                      [G]
[F]Quão insondáveis seus juízos        [G/F]
Impen[Em]etráveis Seus[Am] caminhos
[Dm]Quem conheceu a mente do Senhor[G]                       [Gm]    [C7]
Que[F]m primeiro [G/F]deu a Ele
E depois [Em]recebeu      [Am]
Porque Dele e [Dm]por Ele E pra Ele                [G]
São todas as[C] coisas    [C7]

Gl[F]ó----[G/F]----[Em]---[Am]--ria,  [Dm]Gló-[G]---[Gm]---[C]-----ria
Gló[F]rias sejam dadas pois a
[G/F]Ele eternamente amém!               [Em]   [Am]

Gl[Dm]órias sejam dadas pois a
[G]Ele eternamente amém!              [C]        [C7]

Gló[F]-----[G/F]----[Em]---[Am]-ria,  [Dm]Gló--[G]---[Gm]---[C]----ria
Gló[F]rias sejam dadas pois a
[G/F]Ele eternamente amém!               [Em]   [Am]
Gl[Dm]órias sejam dadas pois a
[G]Ele eternamente amém!              [F]       [Fm]       [C7]$c$, tom = 'C', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Oh Profundidade';
-- Cânticos: Oração  (tom D, confiança alta)
update louvor.musicas set cifra = $c$[Violão e teclado – bateria marcando nos pratos]
[Intro]
[D]   [F#m]   [D]     [G]      [Bm]     [A]     [D]

Me[D]u Jesus a Ti me achego com temor no coração               [F#m]             [D]
És o [G]meu maior anseio, rei da min[Bm]ha salvação[A7(4)]           [A]
Pai, a Ti [D]eu agradeço por tão infinito amor        [F#m]               [D]
Que re[G]cebe com carinho este po[Bm7]bre pecador        [A]
[→ Intro]

[Todos os instrumentos – dinâmica suave]
Boa é Tu[D]a vontade de um onisciente Deus         [F#m]           [D]
Que meus planos sempre [G]estejam conectados com os [Bm]Teus            [A7(4)]          [A]
Oh, perdoa[D] os meus pecados venha me disciplinar       [F#m]                        [D]
Que a pureza de [G]Tua glória venha em[Bm7] mim habitar       [A]                  [D]

Santo e majestoso [G]Deus, Exaltado És [D]Senhor        [G]    [D/A]     [Bm]
Coroado [G]sobre a Terra Em Tua glór[D]ia e esplendor     [A7(4)]         [A]
Teu é todo [G]o domínio, Toda hon[D]ra e poder         [G]    [D/A]     [Bm]
Pelos séculos [G]dos séculos, Amém       [D]        [A]

[Instrumental]
[D]   [F#m]   [D]     [G]      [Bm]     [A]    [A]
       [D]   [F#m]   [D]     [G]      [Bm]     [A]    [D]

Sejas Tu meu[D] pensamento ao dormir e ao acordar      [F#m]           [D]
Dá-me sede da [G]palavra sempre nel[Bm]a a meditar          [A7(4)]           [A]
Faz de mim pequ[D]eno Cristo digno de ser filho Teu             [F#m]              [D]

[Instrumentos crescendo]
Anunciando as bo[G]as novas, Salvação [Bm7]que vem de Deus    [A]                            [D]

[Todos os instrumentos – dinâmica forte]
Santo e majestoso [G]Deus, Exaltado És [D]Senhor        [G]    [D/A]     [Bm]
Coroado [G]sobre a Terra Em Tua glór[D]ia e esplendor     [A7(4)]         [A]
Teu é todo [G]o domínio, Toda hon[D]ra e poder         [G]    [D/A]     [Bm]
Pelos séculos [G]dos séculos, Amém       [D]        [A]    [D]

[G]Ooooo[D]ooooo[G]o...  [Bm]

[G]Oooooo[D]ooooo...   [A]

[Instrumentos diminuindo]
[G]Ooooo[D]ooooo[G]o...  [Bm]

[Somente teclado]
A Ti a honra e [G]a glória pra se[D]mpre, Amém    [A]                     [D]

[Final]
[G]    [Bm7]   [A]   [D]$c$, tom = 'D', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Oração';
-- Cânticos: Pela Fé  (tom D, confiança baixa)
update louvor.musicas set cifra = $c$[Intro (2x)]
[D]   [Bm]    [G]   [A4]  [A]

[Somente teclado e violão]
[D]Pela fé posso clamar  [Bm]
[G]Pela fé posso enxergar        [A4]   [A]
[D]Pela fé posso tocar     [Bm]
[G]Pela fé, pel[A]a fé

[Todos os instrumentos – dinâmica forte]
[G]Não há [A]muralha[Bm]s
[A/C#]Que ficarã[G]o de pé diante [A]de mim       [Bm]      [D]   [A]
[G]Est[A]ou firm[Bm]ado
Em Cri[A/C#]sto pra sempre[G] tenho a [A]luz em mim [Bm]

[Passagem]
[D] [Bm] [G] [A4] [A]

[Todos os instrumentos – dinâmica suave]
[D]Pela fé posso mudar       [Bm]
[G]Pela fé posso alcançar         [A4]   [A]
[D]Pela fé posso viver     [Bm]
[G]Pela fé, pel[A]a fé

[Todos os instrumentos – dinâmica forte]
[G]Não há [A]muralha[Bm]s
[A/C#]Que ficarã[G]o de pé diante [A]de mim        [Bm]      [D]   [A]
[G]Est[A]ou firm[Bm]ado
Em Cris[A/C#]to pra sempre[G] tenho a lu[A]z em mim          [Bm]

[G]Não há [A]muralha[Bm]s
[A/C#]Que ficarã[G]o de pé diante [A]de mim        [Bm]      [D]   [A]
[G]Est[A]ou firm[Bm]ado
Em Cris[A/C#]to pra sempre[G] tenho a lu[A]z em mim  [Bm]

Pela fé..[D].      [Bm]  Pela fé...   [G]      [A4]   [A]

Pela fé.[D]..     [Bm]     Pela fé...[G]      [A4]   [A]    [D]$c$, tom = 'D', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Pela Fé';
-- Cânticos: Plano Melhor  (tom Bb, confiança média)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica suave]
[Introdução]
[Cm7]   [Bb/D]   [Eb7+]   [F4]  [G4]
                         [Cm7]    [Fsus]    [Bb]    [F/Eb]

É [Dm7]só esper[Gm7]ar acontece[Cm7]r,

É [F4]só continuar[F7/Eb] e não deixar,  [Bb]

que as lágrimas,   [F7/Eb]embassem o [Dm7]olhar.     [Gm7]

E nã[Cm7]o deixar que a tristeza    [Gm/Bb]

Tire a for[Ab7+]ça do caminhar, co[Fsus]ntinuar,          [Bb]

olhando nos se[F7/Eb]us olhos enxergando a ver[Dm7]dade...               [Gm7]

que nad[Cm7]a nem ninguém pode[Fsus] impedir.                  [Bb]           [F/Eb]

É [Dm7]só esper[Gm7]ar acontece[Cm7]r,

É [F4]só continuar[F7/Eb] e não deixar,  [Bb]

que as lágrimas,   [F7/Eb]embassem o [Dm7]olhar.     [Gm7]

E nã[Cm7]o deixar que a tristeza    [Gm/Bb]

Tire a for[Ab7+]ça do caminhar, co[Fsus]ntinuar,          [Bb]

olhando nos se[F7/Eb]us olhos enxergando a ver[Dm7]dade...               [Gm7]

que nad[Cm7]a nem ninguém pode[Fsus] impedir.                  [Bb]

[Todos os instrumentos – dinâmica média]
[Ab/C]     [Bb/D]    [Eb7+]Jesus plano melhor.[Dm7]..   [Fm7]óor... [Bb4]óor...

[Eb7+]Nunca ch[F4]ega atras[Eb/Bb]a----do.[Bb]     [Ab/C]       [Bb/D]

[Eb7+]Sua hora é [D4]perfei[D/F#]ta,

[Gm]Sua maneira a ma[Gm7/F]is      linda.[Edim]..  a...

Seja fei[Cm7]ta sua vontade, [Bb/D]

Eu só qu[Eb7+]ero a sua vontade ,       [F4]    [G4]

as[Cm7]sim na Terra como [Fsus]no céu.    [Bb]               [Ab/C]       [Bb/D]

[Somente vozes]
Jesus plano melhor
Nunca chega atrasado
Sua hora é perfeita
Sua maneira a mais      linda...  a…                   [Edim]

[Todos os instrumentos – dinâmica forte]
Seja fei[Cm7]ta sua vontade, [Bb/D]

Eu só qu[Eb7+]ero a sua vontade ,       [F4]    [G4]

as[Cm7]sim na Terra como [Fsus]no céu.    [Bb]             [Gm]
as[Cm7]sim na Terra como [Fsus]no céu.    [Bb]             [Gm]
as[Cm7]sim na Terra como [Fsus]no céu.    [Eb/Bb]            [Eb]$c$, tom = 'Bb', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Plano Melhor';
-- Cânticos: Poder pra salvar  (tom E, confiança média)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica baixa]
[Intro (2x)]
[A9]   [E]    [C#m]   [B]

  [A9]  Todos necessitam [E]   De um amor perfeito              [C#m]
    Perdão [B]e compaixão        [A9]
    Todos necessitam   [E]
    De graça e esperança    [C#m]
    De um Deus qu[B]e salva                  [A]     [B]     [A]     [B]

[Somente violão e pratos]
    [E]Cristo move as montanhas       [B]
    E tem poder pra [A]salvar        [E]
    E tem poder pr[C#m]a salvar     [B]
    Pra semp[E]re, Autor da salvação               [B]
    Jesus a morte [A]venceu         [E]
    Sobre a morte[C#m] venceu      [B]

[Todos os instrumentos]
   [A9]   [E]    [C#m]   [B]

[A9]    Me aceitas Com meus medos,             [E]
    Falhas e temores [C#m]   Enche me[B]u viver               [A]
    A minha vida entrego      [E]
    Pra seguir teus passos  [C#m]
    A Ti [B]me rendo           [A]     [B]     [A]     [B]

[Todos os instrumentos – dinâmica forte]
    [E]Cristo move as montanhas       [B]
    E tem poder pra [A]salvar        [E]
    E tem poder pr[C#m]a salvar     [B]
    Pra semp[E]re, Autor da salvação               [B]
    Jesus a morte [A]venceu         [E]
    Sobre a morte[C#m] venceu      [B]

  [A9]  Possa o mundo      ve[E]r brilhar a luz          [B]
    Cantam[E/G#]os
  [A9]  Para a glória do Se[E]nhor Jesus           [B]
  [A9]  Possa o mundo      ve[E]r brilhar a luz          [B]
    Cantam[E/G#]os
  [A9]  Para a glória do Se[E]nhor Jesus           [B]
[Somente violão suave e pratos marcando]
    [E]Cristo move as montanhas       [B]
    E tem poder pra [A]salvar        [E]
    E tem poder pr[C#m]a salvar     [B]
    Pra semp[E]re, Autor da salvação               [B]
    Jesus a morte [A]venceu         [E]
    Sobre a morte[C#m] venceu      [B]

[Todos os instrumentos – dinâmica forte]
    [E]Cristo move as montanhas       [B]
    E tem poder pra [A]salvar        [E]
    E tem poder pr[C#m]a salvar     [B]
    Pra semp[E]re, Autor da salvação               [B]
    Jesus a morte [A]venceu         [E]
    Sobre a morte[C#m] venceu      [B]

[Todos os instrumentos - dinâmica baixa]
   [A9]   [E]    [C#m]   [B]      [A9]$c$, tom = 'E', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Poder pra salvar';
-- Cânticos: Poderoso Deus  (tom D, confiança alta)
update louvor.musicas set cifra = $c$[Somente teclado]
[Intro]
[D]  [Bm]  [G]  [Em]  [A9]

Ao que está assentado no  tron[D]o            [Bm]
E ao Cordeiro [G]  seja[Em] o louvor      [A9]

[Todos os instrumentos – dinâmica suave]
Ao que está assentado no  tron[D]o             [Bm]
E ao Cordeiro   [G]   sej[Em]a o louvor       [A9]

Seja a honra,[D] seja a glória,     [Bm]
seja o domínio [G]   pel[Em]os séculos dos séculos          [A9]

Seja a honra,[D] seja a glória,     [Bm]
seja o domínio [G]   pel[Em]os séculos dos séculos          [A9]

[Todos os instrumentos – dinâmica forte]
Poderoso Deus... [D]Poderoso  Deus...            [Bm]
Poderoso  Deus       [G]      [Em]
Minh'alma anseia por Ti!          [A9]

Poderoso Deus... [D]Poderoso  Deus...            [Bm]
Poderoso  Deus       [G]      [Em]
Minh'alma anseia por Ti!          [A9]

[Todos os instrumentos – dinâmica suave]
Ao que está assentado no  tron[D]o             [Bm]
E ao Cordeiro   [G]   sej[Em]a o louvor       [A9]

Seja a honra,[D] seja a glória,     [Bm]
seja o domínio [G]   pel[Em]os séculos dos séculos          [A9]

Seja a honra,[D] seja a glória,     [Bm]
seja o domínio [G]   pel[Em]os séculos dos séculos          [A9]

[Todos os instrumentos – dinâmica forte]
Poderoso Deus... [D]Poderoso  Deus...            [Bm]
Poderoso  Deus       [G]      [Em]
Minh'alma anseia por Ti!          [A9]

Poderoso Deus... [D]Poderoso  Deus...            [Bm]
Poderoso  Deus       [G]      [Em]
Minh'alma anseia por Ti!          [A9]          [D]$c$, tom = 'D', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Poderoso Deus';
-- Cânticos: Pra ti eu correrei  (tom F, confiança alta)
update louvor.musicas set cifra = $c$[Somente teclado]
[Intro]
[Bb/F]   [C/F]    [F]   [F/A]

[Bb]Tu cuidas dos pardais        [F]
Me confortas [Bb9]com Tua mão      [C]        [Dm]   [Dm/C]
Desde [Eb/Bb]os confins da [Bb]terra
Até o meu co[C]ração   [C/E]    [F]
[F/A]Saib[Bb9]am que eu Tu és forte e bom[Gm7]         [C4]

[Todos instrumentos – dinâmica suave]
Me [Bb]chamas [F]com um[F/A] plano
[Bb]E os anjos sa[C]bem bem [Dm]   [Dm/C]
Que Tua gló__[Eb/Bb]___ria,      [Bb]
Graça e amor[C]  [C/E]    [F]
Atrae[F/A]m homen[Bb9]s a Ti, Senhor[C]     [F]
[Todos os instrumentos – dinâmica forte]
Pra Ti[Bb/F] eu [C/E]cor___re____re[F]i
Eu Te bus_[C/E]_ca_[A/C#]___rei     [Dm]
Não por poder [Gm7]ou por força             [F/A]
Mas pelo Espírit[Bb]o      de [F/A]Deus[G/B]      [C]
[F/A]Sim, Deus, eu cor___re_[Bb/F]___re[C/E]i             [F]
Tua [C/E]fa___[A/C#]ce       [Dm]verei
Em Tua[Gm7] graça
[F/A]Eu [Bb]semp[C4]re viv[F]erei [F/A]

[Todos instrumentos – dinâmica suave]
Me [Bb]chamas [F]com um[F/A] plano
[Bb]E os anjos sa[C]bem bem [Dm]   [Dm/C]

Que Tua gló__[Eb/Bb]___ria,      [Bb]
Graça e amor[C]  [C/E]    [F]
Atrae[F/A]m homen[Bb9]s a Ti, Senhor[C]     [F]
[Todos os instrumentos – dinâmica forte]
Pra Ti[Bb/F] eu [C/E]cor___re____re[F]i
Eu Te bus_[C/E]_ca_[A/C#]___rei     [Dm]
Não por poder [Gm7]ou por força             [F/A]
Mas pelo Espírit[Bb]o      de [F/A]Deus[G/B]      [C]
[F/A]Sim, Deus, eu cor___re_[Bb/F]___re[C/E]i             [F]
Tua [C/E]fa___[A/C#]ce       [Dm]verei
Em Tua[Gm7] graça
[F/A]Eu [Bb]semp[C4]re viv[F]erei [F/A]

[Somente teclado]
Pra Ti[Bb/F] eu [C/E]cor___re____re[F]i
Eu Te bus_[C/E]_ca_[A/C#]___rei     [Dm]
               [Gm7]                     [F/A]

[Todos instrumentos crescendo]
Não por poder [Gm7]ou por força             [F/A]
Mas pelo Espírit[Bb]o      de [F/A]Deus[G/B]      [C]

[Todos os instrumentos – dinâmica forte]
[F/A]Sim, Deus, eu cor___re_[Bb/F]___re[C/E]i             [F]
Tua [C/E]fa___[A/C#]ce       [Dm]verei
Em Tua[Gm7] graça eu sempre  [F/A]
Em Tua[Gm7] graça eu sempre  [F/A]
Em Tua[Gm7] graça
[F/A]Eu [Bb]semp[C4]re viv[F]erei$c$, tom = 'F', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Pra ti eu correrei';
-- Cânticos: Preciso de Ti  (tom A, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos]
[INTRO]
[G2]   [D/F#]    [A2]         [E]         [G2]     [D/F#]    [A2]        [E]

[Somente violão e teclado]
preciso de ti      preciso [A]do teu perdão                      [F#m7]
preciso de ti      quebrant[A]a meu coração                               [F#m7]
como a corça anseia [D]por águas                           [Bm7]
[F#m7]assim tenho sede
[C#m7]como terra seca assim é[D] a minh’alma                             [Bm7]
preciso de ti               [Esus]

distant[F#m]e de ti senhor [C#m]não posso [D]vi      ver                        [A/C#]         [Bm7]
não vale a pena existir  [A/E]                           [E]
escut[C#m7]a o meu clamor                 [D]
ma[A/C#]is que o [Bm7]ar que eu res       piro
precis[Bm7/A]o de ti                  [G2]         [D/F#]       [A2]        [E]

[Todos os instrumentos – dinâmica suave]
não posso esquecer    o que fizeste por [F#m7]mim                      [D]
como alto é o céu   tua misericórd[C#m7]ia é sem fim                [Bm7]
[C#m7(11)]como um   pai se[D] compadece dos filhos assim                     [Bm7]
tu me amas [F#m7]
af[C#m7]asta as minhas tr[D]ansgressões                        [Bm7]
preciso de ti              [Esus]

[Todos os instrumentos – dinâmica forte]
distant[F#m]e de ti senhor [C#m]não posso [D]vi      ver                        [A/C#]         [Bm7]
não vale a pena existir    [A/E]                           [E]
escut[C#m7]a o meu clamor                 [D]
ma[A/C#]is que o [Bm7]ar que eu res       piro
precis[Bm7/A]o de ti               [G2]         [D/F#]       [A2]        [E]
e as luta[C#m7]s vêm tentando me afastar de ti                             [D7M]

frieza [F#m7(9)]e escuridão procura[C#m7]m me cegar                [D7M]

mas eu não vou desistir    [Bm7]    ajuda-me senh[C#m7]or         [F#m]        [E]               [D]

eu quero permanecer con[Bm7]tigo até o fim  [C#m7]

   [G2]        [A/G]        [G2]        [A/G]        [F7M]        [G/F]        [Esus]

distant[F#m]e de ti senhor [C#m]não posso [D]vi      ver                        [A/C#]         [Bm7]
não vale a pena existir    [A/E]                           [E]
escut[C#m7]a o meu clamor                 [D]
ma[A/C#]is que o [Bm7]ar que eu res       piro
precis[Bm7/A]o de ti             [E/G#]        [Bm7]       [A2]        [E]

distant[F#m]e de ti senhor [C#m]não posso [D]vi      ver                        [A/C#]         [Bm7]
não vale a pena existir    [A/E]                           [E]
escut[C#m7]a o meu clamor                 [D]
ma[A/C#]is que o [Bm7]ar que eu res       piro
precis[Bm7/A]o de ti              [G2]         [D/F#]       [A2]        [E]

[Todos os instrumentos – dinâmica suave]
prec[G2]iso de ti [D/F#]
pre[F7M]ciso de ti[G2]
preci[A]so de ti[D/F#]
pre[F7M]ciso de ti[G2]
preci[A]so de ti$c$, tom = 'A', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Preciso de Ti';
-- Cânticos: Quebrantado  (tom G, confiança alta)
update louvor.musicas set cifra = $c$[somente cordas e teclado]
[Intro]
[G]   [Em]    [D]   [C]

Eu olho para cruz      [G]
E pa[D/F#]ra cruz eu vou
Do seu sofrer participar         [Em]
Da sua obra eu vou cantar             [C]
Meu [G]Salvador
Na cr[D/F#]uz mostrou
O amo[Em]r do pai
O [C]justo Deus

[G]     Pela cruz, me chamou
[Em]     Gentilmente me atraiu e eu                [D]
    Sem palavras me aproximo
[C]    Quebrantado por seu amor

[todos instrumentos dinâmica média]
   [G]   [Em]    [D]    [C]

Imerecida vida    [G]
De [D/F#]graça recebi
Po[Em]r sua cruz
Da[C] morte me livrou
Trouxe-me[G] a vida
Eu estava [D/F#]condenado
Mas agora pela cruz         [Em]
Eu fui rec[C]onciliado

[todos instrumentos forte]
[G]     Pela cruz, me chamou
[Em]     Gentilmente me atraiu e eu                [D]
    Sem palavras me aproximo
[C]    Quebrantado por seu amor
[G]     Pela cruz, me chamou
[Em]     Gentilmente me atraiu e eu                [D]
     Sem palavras me aproximo
[C]    Quebrantado por seu amor

[Am]     Impressionante é o seu [C]amor
[Am]     Me redimiu e [C]me mostrou
O quanto [D]é fiel
[Am]     Impressionante é o seu [C]amor
[Am]     Me redimiu e [C]me mostrou
O quanto é [D]fiel

[todos instrumentos dinâmica baixa]
[G]     Pela cruz, me chamou
[Em]     Gentilmente me atraiu e eu                [D]
    Sem palavras me aproximo

[todos instrumentos crescendo forte]
[C]     Quebrantado por seu amor

[G]     Pela cruz, me chamou
[Em]     Gentilmente me atraiu e eu                [D]
     Sem palavras me aproximo
[C]    Quebrantado [G]por seu amor$c$, tom = 'G', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Quebrantado';
-- Cânticos: Quem nos separará  (tom G, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos - dinâmica média]
[Intro (2x)]
[G]   [Bm7]    [C]     [Dsus]

[G]Quem nos separará       do [Bm7]amor [C]de Cristo                 [Dsus]
[G]Será tribulação, an[Bm7]gústia ou [C]perseguição          [D]              [Ddim#]
[Em7]Fome [Bm7]ou nudez,      [C]perigo ou espada          [Dsus]
[G]Quem nos separará       do [Bm7]amor [C]de Cristo                [Dsus]

Porque [G]estou bem certo          [Bm7]
De que [C]nem a morte nem vida                   [Dsus]
Nem anjos [G]nem principados,          [Bm7]
Nem coisas [C]do presente,  nem do porvir,                [D]                 [Ddim#]
Nem poderes, [Em7]nem alturas, nem prof[Bm7]undidade         [C]              [Dsus]
Nem qualquer outra cr[G]iatura,       [Bm7]
[C]Poderá nos separar [Dsus]do amor de Deus     [G]            [Bm7]
Que está em [C]Jesus Cristo, nosso Sen[Dsus]hor         [G]         [Bm7]
Que está em Je[C]sus Cristo          [Dsus]

[Somente violão]
[G]Quem nos separará       do [Bm7]amor [C]de Cristo                 [Dsus]
[G]Será tribulação, an[Bm7]gústia ou [C]perseguição          [D]              [Ddim#]

[Todos os instrumentos - dinâmica forte]
[Em7]Fome [Bm7]ou nudez,      [C]perigo ou espada          [Dsus]
[G]Quem nos separará       do [Bm7]amor [C]de Cristo                [Dsus]

Porque [G]estou bem certo          [Bm7]
De que [C]nem a morte nem vida                   [Dsus]
Nem anjos [G]nem principados,          [Bm7]
Nem coisas [C]do presente,  nem do porvir,                [D]                 [Ddim#]
Nem poderes, [Em7]nem alturas, nem prof[Bm7]undidade         [C]              [Dsus]
Nem qualquer outra cr[G]iatura,       [Bm7]

[C]Poderá nos separar [Dsus]do amor de Deus     [G]            [Bm7]
Que está em [C]Jesus Cristo, nosso Sen[Dsus]hor         [G]         [Bm7]
Que está em Je[C]sus Cristo          [Dsus]

[G]Nada, nad[Bm7]a, poder[C]á nos separar       [D]
[G]Nada, nad[Bm7]a, poder[C]á nos separar do amo[D]r de Deus            [G]         [Bm7]
Que está em [C]Jesus Cristo, nosso Se[D]nhor          [G]      [Bm7]
Que está em [C]Jesus Cristo.          [D]

[Somente vozes]
[G]Nada, nad[Bm7]a, poder[C]á nos separar       [D]
[G]Nada, nad[Bm7]a, poder[C]á nos separar       [D]

[Todos os instrumentos - dinâmica forte]
Do[G] amor de [Bm7]Deus
Que está em [C]Jesus Cristo, nosso Se[D]nhor          [G]      [Bm7]
Que está em [C]Jesus Cristo.          [D]

[G]Nada$c$, tom = 'G', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Quem nos separará';
-- Cânticos: Quero louvar-te  (tom E, confiança alta)
update louvor.musicas set cifra = $c$Quero louvar-Te se[E]mpre mais e mais
Quero louva[C#m]r-Te sempre  mais e mais.
[A]Buscar o Teu querer, Tua graça conhec[F#m]er.
Quero  louvar-Te.[Bsus]      [B]

As aves [E]do céu cantam para Ti.
As fe[C#m]ras do campo refletem Teu  poder.
 Qu[A]ero cantar, quero leva[F#m]ntar
As minhas mãos à [Bsus]Ti    [B]

Quero amar-Te semp[E]re mais e mais
Quero amar-[C#m]Te sempre  mais e mais.
[A]Buscar o Teu querer, Tua graça conhec[F#m]er.
Quero  amar-Te.  [Bsus]      [B]

As aves [E]do céu cantam para Ti.
As fe[C#m]ras do campo refletem Teu  poder.
 Qu[A]ero cantar, quero leva[F#m]ntar
As minhas mãos à [Bsus]Ti    [B]

Quero servir-Te [E]sempre mais e mais
Quero servi[C#m]r-Te sempre  mais e mais.
[A]Buscar o Teu querer, Tua graça conhec[F#m]er.
Quero  servir-Te.[Bsus]      [B]

As aves do[E] céu cantam para Ti.
As fe[C#m]ras do campo refletem Teu  poder.
 Qu[A]ero cantar, quero leva[F#m]ntar
As minhas mãos à [Bsus]Ti    [B]
Senhor [E]$c$, tom = 'E', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Quero louvar-te';
-- Cânticos: Quero subir  (tom G, confiança média)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica suave]
[INTRO]
[Am7]   [Em7]   [Dm7]      [Am7]
                 [F]  [Em7]  [Dm7]     [F/G]

QUERO SUBIR AO MONTE [C]SANTO DE SIÃO                              [Em7]
E ENTOAR [Am7]UM NOVO CÂNTICO AO MEU DEUS                                [Em7]
[F]MAIS QUE PALAVRAS         [G/F]
MINHA VIDA EU QU[Em7]ERO ENTREGAR              [F]
PURIFICA[Am7] O MEU CO[Em7]RAÇÃO PA[Dm7]RA ENTRAR
EM TUA PRESENÇA         [Em7]
[F]CONTEMPLAR TUA GRANDEZA                      [F/G]              [G]

QUERO SUBIR AO MONTE [C]SANTO DE SIÃO                              [Em7]
E ENTOAR [Am7]UM NOVO CÂNTICO AO MEU DEUS                                [Em7]
[F]MAIS QUE PALAVRAS         [G/F]
MINHA VIDA EU QU[Em7]ERO ENTREGAR              [F]
PURIFICA[Am7] O MEU CO[Em7]RAÇÃO PA[Dm7]RA ENTRAR
EM TUA PRESENÇA         [Em7]
[F]CONTEMPLAR TUA GRANDEZA                            [G]

[Todos os instrumentos – dinâmica média]
TE ADORO SENHOR EM ESPÍRITO   [C]                            [Am7]
E EM VERDADE     [Dm7]
ME PROST[F/G]O AOS TEUS PÉS NA BELEZA      [C]                            [Am7]
DA SANTIDADE        [F]
TE DOU MEU LOUVOR               [Dm7]
QUE SEJA UM CHEIRO SUAVE                     [Em7]
E UM SOM AGRA[F]DÁVEL A TI      [Em7]           [Dm7]
POIS DIGNO ÉS         [F/G]

TE ADORO SENHOR EM ESPÍRITO   [C]                            [Am7]
E EM VERDADE     [Dm7]
ME PROST[F/G]O AOS TEUS PÉS NA BELEZA      [C]                            [Am7]
DA SANTIDADE        [F]
TE DOU MEU LOUVOR               [Dm7]
QUE SEJA UM CHEIRO SUAVE                     [Em7]
E UM SOM AGRA[F]DÁVEL A TI      [Em7]           [Dm7]
POIS DIGNO ÉS          [C]        [Am]         [G]         [G/A]         [A]

[Todos os instrumentos – dinâmica forte]
QUERO SUBIR AO MONTE[D] SANTO DE SIÃO                                [F#m7]
E ENTOAR UM [Bm7]NOVO CÂNTICO AO MEU DEUS                                 [F#m7]
[G]MAIS QUE PALAVRAS         [A/G]
                F#m7                   ]          G
MINHA VIDA EU QUERO ENTREGAR
PURIFICA O [Bm7]MEU CORAÇÃO [F#m7]PARA ENTRAR     [Em7]
EM TUA PRESENÇA            [F#m7]
[G]CONTEMPLAR TUA GRANDEZA                         [G/A]              [A]

TE ADORO SENHOR EM ESPÍRITO [D]                             [Bm7]
E EM VERDADE     [Em7]
ME PROSTO[G/A] AOS TEUS PÉS NA BELEZA        [D]                           [Bm7]
DA SANTIDADE     [G]
TE DOU MEU LOUVOR           [Em7]
QUE SEJA UM CHEIRO SUAVE                  [F#m7]
E UM SOM AGRADÁVE[G]L A TI             [F#m7]             [Em7]
POIS DIGNO ÉS          [G/A]

TE ADORO SENHOR EM ESPÍRITO[D]                             [Bm7]
E EM VERDADE     [Em7]
ME PROSTO[G/A] AOS TEUS PÉS NA BELEZA        [D]                           [Bm7]
DA SANTIDADE     [G]
TE DOU MEU LOUVOR           [Em7]
QUE SEJA UM CHEIRO SUAVE                  [F#m7]
E UM SOM AGRADÁVE[G]L A TI             [F#m7]             [Em7]
POIS DIGNO ÉS           [D]

[Todos os instrumentos – dinâmica suave]
TE DOU MEU LOUVOR          [Em7]
QUE SEJA UM CHEIRO SUAVE                  [F#m7]
E UM SOM AGRADÁVE[G]L A TI             [F#m7]             [Em7]
POIS DIGNO ÉS           [D]

FIM: ||  G7M   F#m7   Em7  |   A#6(11aum)  |    D7M  ||$c$, tom = 'G', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Quero subir';
-- Cânticos: Raça Eleita  (tom A, confiança média)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica suave]
[Intro]
[F#m]   [A6/F]   [A/E]   [B/Eb]   [Bm7]   [C#m]   [E]

  [A2]Somos raça eleita    [E/A]Sacerdócio real      [D/A]

Na[A2]ção santa Propriedade exclusiva[E/A] do Senhor              [D/A]

  [A2]Somos raça eleita    [E/A]Sacerdócio real      [D/A]

Na[A2]ção santa Propriedade exclusiva[E/A] do Senhor              [D/A]

Afi[F#m]m de proclamarmos  [A6/F]

As virtude[A/E]s dAquele que nos chamou       [B9(7)/Eb]

Das treva[Bm7]s para Sua marav[C#m]ilhosa luz      [G]

[Esus]Maravilhosa [E]luz

[Todos os instrumentos – dinâmica forte]
[A2]Somos gratos a Ti, Jesus Tremenda misericórdia [E/G#]

Exal[G]taremos Teu nome  Sobre todas as nações     [D/F#]                 [E/G#]
[A2]Somos gratos a Ti, Jesus Tremenda misericórdia   [E/G#]
Exal[G]taremos Teu nome  Sobre todas                  [D/F#]                [D/E]
As nações[F#m]     [A6/F]      [A/E]     [B9(7)/Eb]         [Bm7]     [C#m]     [D]   [Esus]

[Todos os instrumentos – dinâmica suave]
  [A2]Somos raça eleita    [E/A]Sacerdócio real      [D/A]

Na[A2]ção santa Propriedade exclusiva[E/A] do Senhor              [D/A]

  [A2]Somos raça eleita    [E/A]Sacerdócio real      [D/A]

Na[A2]ção santa Propriedade exclusiva[E/A] do Senhor              [D/A]

Afi[F#m]m de proclamarmos  [A6/F]

As virtude[A/E]s dAquele que nos chamou       [B9(7)/Eb]

Das treva[Bm7]s para Sua marav[C#m]ilhosa luz      [G]

[Esus]Maravilhosa [E]luz

[Todos os instrumentos – dinâmica forte]
[A2]Somos gratos a Ti, Jesus Tremenda misericórdia [E/G#]
Exal[G]taremos Teu nome  Sobre todas as nações     [D/F#]                 [E/G#]
[A2]Somos gratos a Ti, Jesus Tremenda misericórdia   [E/G#]
Exal[G]taremos Teu nome  Sobre todas                  [D/F#]                [D/E]

As nações

Exal[A]taremos Teu nome  Sobre todas         [G]         [D/F#]

[E]As nações

Exal[A]taremos Teu nome  Sobre todas         [G]         [D/F#]

[E]As nações

Exal[A]taremos Teu nome  Sobre todas         [G]         [D/F#]

As naç[F#m]ões  [A6/F]      [A/E]     [B9(7)/Eb]         [Bm7]     [C#m]     [D]   [Esus]$c$, tom = 'A', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Raça Eleita';
-- Cânticos: Rei das Nações  (tom G, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos]
[Intro]
[G]   [Bm7]   [E]   [Am] [E]   [Am]   [Bm]   [C]    [C/D]

[G]Grandes são as tuas obras        [Bm7]
Senhor [E]  todo poderoso  [Am]   [E]
[Am7]Justos e [Bm7]verdadeiros são   [C]   [A/C#]os teus caminhos   [C/D]

[G]Grandes são as tuas obras        [Bm7]
Senhor [E]  todo poderoso  [Am]   [E]
[Am7]Justos e [Bm7]verdadeiros são   [C]   [A/C#]os teus caminhos   [C/D]

Oh Rei[G] das nações    quem não tem[Bm7]erá
quem não glorifica[E]rá teu nome            [Am]   [E]
Oh Rei[C] das nações  quem não te [F]louvará
pois [Am7]só   [Bm7]teu  [C] no[D]----me  é Sa[C/G]n----to[G].

Oh Rei[G] das nações    quem não tem[Bm7]erá
quem não glorifica[E]rá teu nome            [Am]   [E]
Oh Rei[C] das nações  quem não te [F]louvará
pois [Am7]só   [Bm7]teu  [C] no[D]----me  é Sa[C/G]n----to[G].

[Todos os instrumentos – dinâmica fraca]
[G]Todas as nações virão        [Bm7]
[E]E adorarão diante[Am] de[E] ti
[Am7] Pois os teus ato[Bm7]s de justiça [C] se fizeram[A/C#] manifestos.    [C/D]

[Todos os instrumentos – dinâmica forte]
[G]Todas as nações virão        [Bm7]
[E]E adorarão diante[Am] de[E] ti
[Am7] Pois os teus ato[Bm7]s de justiça [C] se fizeram[A/C#] manifestos.    [C/D]

Oh Rei[G] das nações    quem não tem[Bm7]erá
quem não glorifica[E]rá teu nome            [Am]   [E]

Oh Rei[C] das nações  quem não te [F]louvará
pois [Am7]só   [Bm7]teu  [C] no[D]----me  é Sa[C/G]n----to[G].

Oh Rei[G] das nações    quem não tem[Bm7]erá
quem não glorifica[E]rá teu nome            [Am]   [E]
Oh Rei[C] das nações  quem não te [F]louvará
pois [Am7]só   [Bm7]teu  [C] no[D]----me  é Sa[C/G]n----to[G].$c$, tom = 'G', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Rei das Nações';
-- Cânticos: Rei Eterno  (tom E, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica forte]
[Intro (2x)]
[E]    [B]    [C#m]    [A]

[E]Tu és o Deus que governa meu ser[E4]                 [E]
Em tua[C#m] palavra está meu prazer
Jesus[A], Jesus    [E]   [E4]
Meu tudo[E] entrego pra ver oh Senho[E4]r            [E]
Teu rei[C#m]no eterno avançar em poder
Jesu[A]s, Jesus  [E]

Meus dons e [A]talentos eu não poupare[B]i                 [E/G#]
Entreg[B]o a ti meu viver       [C#m]
Tua obra[F#m] vou realizar e [E/G#]cumprir teu [A]querer            [B]

[Somente violão]
[E]Rei et[B/D#]erno     [C#m]tu és [E/G#]meu
[A]Para se[C#m]mpre te adorarei      [B]
[E]Toda a terr[B/D#]a     ca[C#m]nta [E/G#]rá
[A]Grande é o Rei, Deus[B] criador
[→ Intro]

[E]Tu és o Deus que governa meu ser[E4]                 [E]
Em tua[C#m] palavra está meu prazer
Jesus[A], Jesus    [E]   [E4]
Meu tudo[E] entrego pra ver oh Senho[E4]r            [E]
Teu rei[C#m]no eterno avançar em poder
Jesu[A]s, Jesus  [E]

Meus dons e [A]talentos eu não poupare[B]i                 [E/G#]
Entreg[B]o a ti meu viver       [C#m]
Tua obra[F#m] vou realizar e [E/G#]cumprir teu [A]querer            [B]

[E]Rei [B/D#]eterno    [C#m] tu és[E/G#] meu
[A]Para se[C#m]mpre te adorarei      [B]
[E]Toda a terr[B/D#]a     ca[C#m]nta [E/G#]rá
[A]Grande é o Rei, Deus[B] criador              [E]

  [E]   [B/D#]   [E/G#]   [A]   [A]   [B]   [C#m]   [A]

[Somente teclado]
[E]Eu te am[B/D#]o, so[E/G#]beran[A]o
[A]Eu te [B]amo, Deus [C#m]    [A]

[E]Eu te am[B/D#]o, so[E/G#]beran[A]o
[A]Eu te [B]amo, Deus [C#m]    [A]

[E]Rei [B/D#]eterno    [C#m] tu és[E/G#] meu
[A]Para se[C#m]mpre te adorarei      [B]

[Todos os instrumentos – dinâmica forte]
[E]Toda a terr[B/D#]a     ca[C#m]nta [E/G#]rá
[A]Grande é o Rei, Deus[B] criador
[→ Intro]$c$, tom = 'E', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Rei Eterno';
-- Cânticos: Reina em Mim  (tom C, confiança média)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica forte ]
[Intro]
[C]     [G]    [F]

[C]Sobre tod[G]a a terra[F] Tu és o Rei [G]       [C]

Sobre as mo[G]ntanhas e [F]o pôr-do-sol     [G]        [Am]

Uma coisa [G]só, meu[F] desejo é   [G]        [Dm]

Vem reinar em [F]mim Senhor  [G]          [C]

Reina [G]em mim com [F]o Teu poder     [G]         [C]

Sobre a escuridão,[G] sobre[F] os sonhos meus     [G]           [Am]

Tu és o Se[G]nhor de[F] tudo que sou   [G]         [Dm]

Vem reinar em [F]mim, Senhor [G]
[→ Intro]

[Somente violão e baixo – bateria marcando]
[C]Sobre o meu [G]pensar, tudo [F]que eu falar        [G]       [C]

Faz-me refleti[G]r a [F]beleza que há em Ti      [G]        [Am]

[Todos os instrumentos – dinâmica forte]
Tu és para [G]mim mais [F]que tudo aqui      [G]        [Dm]

Vem reinar em [F]mim Senhor[G]           [C]

Reina [G]em mim com[F] o Teu poder     [G]         [C]

Sobre a escuridão[G], sobr[F]e os sonhos meus   [G]             [Am]

Tu és o Se[G]nhor de [F]tudo que sou [G]         [Dm]

Vem reinar em[F] mim, Senhor [G]          [C]

Reina [G]em mim com[F] o Teu poder     [G]         [C]

Sobre a escuridão[G], sobr[F]e os sonhos meus   [G]             [Am]

Tu és o Se[G]nhor de [F]tudo que sou [G]         [Dm]

Vem reinar em[F] mim, Senhor [G]
[→ Intro]$c$, tom = 'C', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Reina em Mim';
-- Cânticos: Rendido estou  (tom D, confiança alta)
update louvor.musicas set cifra = $c$[Somente teclado]
[Intro]
[D]   [D]   [Bm]   [Bm]   [A]   [G]   [D]

[D]Toma-me rendido estou
[Bm]Aos pés da cruz me encontrei
[A]O que tenho te entreg[G]o oh Deus              [D]

[Teclado, violão e bateria marcando]
[D]Vem limpar as minhas mãos
[Bm]Purificar meu coração
[A]Que eu ande em tudo que tu tens [G]pra mim                     [D]

Ô ô ô ei[G]s-me aqui rendi[Bm]do estou           [A9]    [Bm]
Ô ô ô eu[G] sou teu e tu[Bm] és meu, jesus               [A4]       [D]

[Todos os instrumentos – dinâmica suave]
[D]Meus momentos e os dias meus
[Bm]Meu respirar e meu viver
[A]Que sejam todos[G] pra ti oh [D]Deus

Ô ô ô eis[G]-me aqui rendi[D]do estou               [A9]      [Bm]
Ô ô ô eu[G] sou teu e tu[Bm] és meu         [A9]   [A]
Ô ô ô eis[G]-me aqui rendi[D]do estou               [A9]      [Bm]

[Todos os instrumentos – dinâmica forte]
Ô ô ô eu[G] sou teu e tu[Bm] és meu         [A9]   [A]
Ô ô ô,[Em] Ô ô ô[G] ô ,  Ô ô [A]ô, Ô ô ô ô           [Em]
Ô ô [G]ô, Ô ô ô [Bm7]ô ,  Ô ô ô [A4]

Minha vida dou [D]a ti senhor [A]
Rendid[Bm]o a ti estou        [A]
[G]E   [D/F#]pra     [G]sempre cantarei    [A]
Faz em mim teu[G] querer         [A9]

Minha vida [D]dou a ti senhor  [A]
Rendido[Bm] a ti estou
E[G] [D/F#]pra     [G] sempre cantarei    [A]
Faz em mim teu[G] querer         [A9]       [D]

[Somente violão e teclado]
Ô ô ô [G]eis-me aqui rend[D]ido estou           [A9]     [Bm]
Ô ô ô [G]eu sou teu e [Bm]tu és meu         [A9]     [A]

[Todos os instrumentos – crescendo]
Ô ô[G] ô eis-me aqui ren[D]dido estou           [A4]   [A]  [A9]   [Bm]
Ô ô ô [G]eu sou teu[Bm] e tu és meu      [A4]

[Todos os instrumentos – dinâmica forte]
Minha vida dou [D]a ti senhor [A]
Rendid[Bm]o a ti estou        [A]
[G]E   [D/F#]pra     [G]sempre cantarei    [A]
Faz em mim teu[G] querer         [A9]

Minha vida [D]dou a ti senhor  [A]
Rendido[Bm] a ti estou
E[G] [D/F#]pra     [G] sempre cantarei    [A]
Faz em mim teu[G] querer         [A9]       [D]$c$, tom = 'D', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Rendido estou';
-- Cânticos: Renova-me  (tom D, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos - dinâmica suave]
[Intro]
[D]    [G/D]    [A/C#]    [D]    [G]    [Em7]    [A/C#]

Renova[D]-me [G/D]Senhor [A/C#]Jesus,    [D]já não [G]quero ser igua[Em7]l.           [A/C#]
Renova-[D]me [G/D]Senhor [A/C#]Jesus     põ[D]e em [G]mim seu coração.[Em7]                 [G/A]

Porque tudo o [D]que há dentro de [A/C#]mim     [Bm7]         [D/A]
[G]    neces[D/F#]sita ser mudado Sen[Em]hor.        [G/A]      [A]
Porque tudo o [D]que há dentro do[A/C#] meu coração          [Bm7]          [D/F#]
[Em7]    nece[G/A]ssita mais de ti   [D]      [G/B]     [A/C#]

[Todos os instrumentos - dinâmica média]
Renova[D]-me [G/D]Senhor [A/C#]Jesus,    [D]já não [G]quero ser igua[Em7]l.           [A/C#]
Renova-[D]me [G/D]Senhor [A/C#]Jesus     põ[D]e em [G]mim seu coração.[Em7]                 [G/A]

Porque tudo o [D]que há dentro de [A/C#]mim     [Bm7]         [D/A]
[G]    neces[D/F#]sita ser mudado Sen[Em]hor.        [G/A]      [A]
Porque tudo o [D]que há dentro do[A/C#] meu coração          [Bm7]          [D/F#]
[Em7]    nece[G/A]ssita mais de ti   [D]      [G/B]     [A/C#]

[Somente teclado]
Porque tudo o [D]que há dentro de [A/C#]mim     [Bm7]         [D/A]
[G]    neces[D/F#]sita ser mudado Sen[Em]hor.        [G/A]      [A]

[Todos os instrumentos - dinâmica forte]
Porque tudo o [D]que há dentro do[A/C#] meu coração          [Bm7]          [D/F#]
[Em7]    nece[G/A]ssita mais de ti   [D]      [A/C#]       [Bm7]
[Em7]    nece[G/A]ssita mais de ti   [D]      [A/C#]       [Bm7]
[Em7]    nece[G/A]ssita mais de ti   [D]$c$, tom = 'D', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Renova-me';
-- Cânticos: Rompendo em fé  (tom G, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos  - dinâmica suave]
[Intro]
[G]   [C/G]   [D/F#]   [G]
             [Em]   [Bm]   [Am]   [Am/G]   [D]

CADA VEZ QUE A [G]MINHA FÉ É PROVADA                    [C/G]

TU ME DÁS A CHA[D/F#]NCE DE CRESCER UM POUCO MAIS                                [G]
AS MONTANHAS E VA[Em]LES,
DESERTO[Bm]S E MARES QUE ATRAVESSO                  [Am]
ME LEVA[Am/G]M PRÁ PERTO DE [D4]TI                   [D]

MINHAS PRO[G]VAÇÕES NÃO SÃO
MAIORES DO [Am/G]QUE O MEU DEUS
E NÃO [D4]VÃO ME IMPEDIR DE CAMIN[D]HAR                      [G]
SE DIANTE [Am]DE MIM NÃO SE AB[D/C]RIR O MAR                    [B]               [Em]
DEUS VAI ME[Am] FAZER ANDAR      [D4]
POR SOBRE AS ÁGUAS.         [G]

[Todos os instrumentos  - dinâmica forte]
[C/D]ROMPENDO EM FÉ,  [G]    [Bm]
MINHA [C]VIDA SE REVESTIRÁ [D4]DO TEU[D] PODER.     [G]
[C/D]ROMPENDO EM FÉ__[G]__    [F/A]
COM OUSADIA VOU[C] MOVER          [D]
NO SOBRENATU[Em]RAL
[Em]VOU LUTA[D]R E [C]VENCER,          [G/B]
VOU PLANTAR E [C]COLHER.  [Em]
A CAD[Am]A DIA VOU VIVER RO[D4]MPENDO EM [D]FÉ.                   [G]   [C/D]

[Todos os instrumentos  - dinâmica média]
CADA VEZ QUE A[G] MINHA FÉ É PROVADA                   [C/G]

TU ME DÁS A CHA[D/F#]NCE DE CRESCER UM POUCO MAIS                                [G]
AS MONTANHAS E VA[Em]LES,
DESERTO[Bm]S E MARES QUE ATRAVESSO                  [Am]
ME LEVA[Am/G]M PRÁ PERTO DE [D4]TI                   [D]

MINHAS PRO[G]VAÇÕES NÃO SÃO
MAIORES DO [Am/G]QUE O MEU DEUS
E NÃO [D4]VÃO ME IMPEDIR DE CAMIN[D]HAR                      [G]
SE DIANTE [Am]DE MIM NÃO SE AB[D/C]RIR O MAR                    [B]               [Em]
DEUS VAI ME[Am] FAZER ANDAR      [D4]
POR SOBRE AS ÁGUAS.         [G]

[Todos os instrumentos  - dinâmica forte]
[C/D]ROMPENDO EM FÉ,  [G]    [Bm]
MINHA [C]VIDA SE REVESTIRÁ [D4]DO TEU[D] PODER.     [G]
[C/D]ROMPENDO EM FÉ__[G]__    [F/A]
COM OUSADIA VOU[C] MOVER          [D]
NO SOBRENATU[Em]RAL
[Em]VOU LUTA[D]R E [C]VENCER,          [G/B]
VOU PLANTAR E [C]COLHER.  [Em]
A CAD[Am]A DIA VOU VIVER RO[D4]MPENDO EM [D]FÉ.                   [G]

[Somente teclado]
[C/D]ROMPENDO EM FÉ,  [G]    [Bm]
MINHA [C]VIDA SE REVESTIRÁ [D4]DO TEU[D] PODER.     [G]

[Todos os instrumentos  - dinâmica forte]
[C/D]ROMPENDO EM FÉ__[G]__    [F/A]
COM OUSADIA VOU[C] MOVER          [D]
NO SOBRENATU[Em]RAL
[Em]VOU LUTA[D]R E [C]VENCER,          [G/B]
VOU PLANTAR E [C]COLHER.  [Em]
A CAD[Am]A DIA VOU VIVER RO[D4]MPENDO EM [D]FÉ.                   [G]
A CAD[C]A DIA VOU VIVER [D4]ROMPENDO EM [D]FÉ.                  [G]
A CAD[C]A DIA VOU VIVER [D4]ROMPENDO EM [D]FÉ.                  [G]$c$, tom = 'G', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Rompendo em fé';
-- Cânticos: Salmo 103 (Bendize oh minh´alma)  (tom E, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos - dinâmica suave]
[Intro (2x)]
[E]    [D#dim] [F#dim]

Bendize [E]oh! minha alma ao [B/D#]Senhor                [C#m]     [A7+]
E tudo que há mim[F#m] bendiga  [F#m/E]  Ao Seu Sant[D7+]o Nome                [A/B]
Bendize[E] oh! minha alma ao Sen[B/D#]hor                [C#m]     [A7+]
E não te esqueça [F#m]de nenhum só de seu[B/A]s benefícios[G#m]                [C#m]
Bendize[F#m] oh! minha alma ao[Bsus] Senhor                [E]      [D#dim]      [F#dim]

[E]Ele é quem perdoa as tuas[B/D#] iniqü[C#m]idades,           [A7+]
[F#m]Ele é quem sara das[F#m/E] suas [D7+]enfermidades,    [A/B]
[E]Ele é quem te salva da[B/D#] morte,         [C#m]     [A7+]
E te coroa [F#m]de graça e [B/A]miser[G#m]icórdia,   [C#m]
Bendize[F#m] oh! minha alma ao[Bsus] Senhor                [E]      [D#dim]      [F#dim]

[Todos os instrumentos - dinâmica forte]
Bendizei ao Se[E]nhor  todos [B/D#]os Seu[C#m]s anjos          [A7+]
[F#m]Vós, ministros [F#m/E]seus, que fazei [D7+]Sua Vontade      [A/B]
Bendizei ao[E] Senhor   [B/D#]todas as [C#m]suas obras           [A7+]
Em tod[F#m]os os lugares[B/A] do seu [G#m]domínio       [C#m]
Bendize[F#m] oh! minha alma ao[Bsus] Senhor

    [E]   [D#dim] [F#dim]       [Am]  [Cm]
    [F#m]     [A]     [E]

[F#m]Bendize oh! minha alma!    [A]
Bendize[E] oh! minha alma!
[F#m]Bendize oh! minha alm[A]a ao Senhor!                      [E]

[Somente vozes]
[F#m]Bendize oh! minha alma!    [A]
Bendize[E] oh! minha alma!
[F#m]Bendize oh! minha alm[A]a ao Senhor!                      [E]

[Todos os instrumentos - dinâmica forte]
[F#m]Bendize oh! minha alma!    [A]
Bendize[E] oh! minha alma!
[F#m]Bendize oh! minha alm[A]a ao Senhor!                      [E]$c$, tom = 'E', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Salmo 103 (Bendize oh minh´alma)';
-- Cânticos: Santo Espírito  (tom E, confiança alta)
update louvor.musicas set cifra = $c$[Somente teclado e vozes]
[E9]Santo Espírito, és bem-vindo aqui
Vem inund[A5(7M)]ar, encher esse lugar  [F#m7]
É o[E9] desejo do meu coração
Sermos inundad[A5(7M)]os por Tua glória, Senhor [F#m7]

[Todos os instrumentos – dinâmica suave]
  [E]    [E]     [A]    [A]
[E9]   Não há nada igual
Não há nada melhor        [A5(7M)]
A que se compara à esperança viva                  [E9]
Tua presença  [A5(7M)]

[E9]   Eu provei e vi
O mais doce am[A5(7M)]or

Que liberta o meu ser
E a vergonha [E9]desfaz
Tua presenç[A5(7M)]a

[Todos os instrumentos – dinâmica forte]
[E9]Santo Espírito, és bem-vindo aqui
Vem [A5(7M)]inundar, encher ess[F#m7]e lugar
É [E9]o desejo do meu coração
Sermos [A5(7M)]inundados por Tua gl[F#m7]ória Senhor

[E9]Santo Espírito, és bem-vindo aqui
Vem [A5(7M)]inundar, encher ess[F#m7]e lugar
É [E9]o desejo do meu coração
Sermos [A5(7M)]inundados por Tua gl[F#m7]ória Senhor

  [E]    [E]     [A]    [F#m7]

[Somente teclado ]
[A5(7M)]       Vamos prov[E/G#]ar
Quão re[F#m7]al é Tua prese[E/G#]nça
[A5(7M)]       Vamos prov[E/G#]ar
A Tua gl[F#m7]ória e bonda[E/G#]de

[Instrumentos crescendo]
[A5(7M)]       Vamos prov[E/G#]ar
Quão re[F#m7]al é Tua prese[E/G#]nça
[A5(7M)]       Vamos prov[E/G#]ar
A Tua gl[F#m7]ória e bonda[E/G#]de

[todos os Instrumentos – dinâmica forte]
[A5(7M)]       Vamos prov[E/G#]ar
Quão re[F#m7]al é Tua prese[E/G#]nça
[A5(7M)]       Vamos prov[E/G#]ar
A Tua gl[F#m7]ória e bonda[E/G#]de  Senhor        [A]

[Somente teclado]
[E9]Santo Espírito, és bem-vindo aqui
Vem [A5(7M)]inundar, encher ess[F#m7]e lugar
É [E9]o desejo do meu coração
Sermos [A5(7M)]inundados por Tua gl[F#m7]ória Senhor

[Todos os instrumentos – dinâmica forte]
[E9]Santo Espírito, és bem-vindo aqui
Vem [A5(7M)]inundar, encher ess[F#m7]e lugar
É [E9]o desejo do meu coração
Sermos [A5(7M)]inundados por Tua gl[F#m7]ória Senhor            [E]$c$, tom = 'E', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Santo Espírito';
-- Cânticos: Santo santo  (tom D, confiança baixa)
update louvor.musicas set cifra = $c$[Todos os instrumentos]
[Intro]
[D]   [C/D]   [G/D]    [D]

Sa[D9]nto, Santo, Sant[G/D]o    [D]

Sa[D9]nto, Santo, Santo[G/D]    [D]

Sa[Bm7]nto é [Bm7/A] o    [G] [D/F#]Senhor [G]    po[Asus]deroso

Di[D9]gno de toda honra[G/D]     [D]

Di[D9]gno de Toda glória [G/D]     [D]

[Bm]E [Bm7/A]de re- [G]  [D/F#] ce-be[G]r    [A]hoje o [D]louvor

[Todos os instrumentos – dinâmica forte]
Sa[D9]nto, Santo, Sant[G/D]o    [D]

Sa[D9]nto, Santo, Santo[G/D]    [D]

Sa[Bm7]nto é [Bm7/A] o    [G] [D/F#]Senhor [G]    po[Asus]deroso

Di[D9]gno de toda honra[G/D]     [D]

Di[D9]gno de Toda glória [G/D]     [D]

[Bm]E [Bm7/A]de re- [G]  [D/F#] ce-be[G]r    [A]hoje o [D]louvor

[C/D]Lou----[G/D]ve, [C/D]louve [G/D]exalte ao Sen[D]hor

[C/D]Lou---[G/D]ve, seu no[C/D]me par[G/D]a sempr[D]e

Sa[D9]nto, Santo, Sant[G/D]o    [D]

Sa[D9]nto, Santo, Santo[G/D]    [D]

Sa[Bm7]nto é [Bm7/A] o    [G] [D/F#]Senhor [G]    po[Asus]deroso

Di[D9]gno de toda honra[G/D]     [D]

Di[D9]gno de Toda glória [G/D]     [D]

[Bm]E [Bm7/A]de re- [G]  [D/F#] ce-be[G]r    [A]hoje o [D]louvor

[C/D]Lou----[G/D]ve, [C/D]louve [G/D]exalte ao Sen[D]hor

[C/D]Lou---[G/D]ve, seu no[C/D]me par[G/D]a sempr[D]e

[Somente vozes]
[C/D]Lou----[G/D]ve, [C/D]louve [G/D]exalte ao Sen[D]hor

[C/D]Lou---[G/D]ve, seu no[C/D]me par[G/D]a sempr[D]e

[Todos os instrumentos – dinâmica forte]
[C/D]Lou----[G/D]ve, [C/D]louve [G/D]exalte ao Sen[D]hor

[C/D]Lou---[G/D]ve, seu no[C/D]me par[G/D]a sempr[D]e$c$, tom = 'D', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Santo santo';
-- Cânticos: Seja engrandecido  (tom G, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos - dinâmica suave]
[Intro]
[G]    [Bm7]    [C]  [Am]    [D]

      [G]Seja engrandecido, óh Deus da minha[Bm7] vida,

      Tú És [C]o Deus da minha salv[Am]ação,            [D]

      [G]És a minha Rocha, a minha segura[Bm7]nça

      Meus lábio[C]s sempre     Te exalta[Am]rão           [D]

[Somente Teclado e violão]
      [G]Seja engrandecido, óh Deus da minha[Bm7] vida,

      Tú És [C]o Deus da minha salv[Am]ação,            [D]

[Todos os instrumentos - dinâmica suave]
      [G]És a minha Rocha, a minha segura[Bm7]nça

      Meus lábio[C]s sempre     Te exalta[Am]rão           [D]

[Todos os instrumentos – dinâmica forte]
      [G]Aleluia (aleluia), Te lou[F/G]vo (te louvo)

      Pois sei [C]que sobre todos És Se[Am]nhor            [D]

      [G]Aleluia (aleluia), Te lou[F/G]vo (te louvo)

      Pois se[C]i que sobre todos És [Am]Senhor  [D]        [G]         [C/D]

[Todos os instrumentos - dinâmica suave]
      [G]Seja engrandecido, óh Deus da minha[Bm7] vida,

      Tú És [C]o Deus da minha salv[Am]ação,            [D]

      [G]És a minha Rocha, a minha segura[Bm7]nça

      Meus lábio[C]s sempre     Te exalta[Am]rão           [D]

[Todos os instrumentos – dinâmica forte]
      [G]Aleluia (aleluia), Te lou[F/G]vo (te louvo)

      Pois sei [C]que sobre todos És Se[Am]nhor            [D]

      [G]Aleluia (aleluia), Te lou[F/G]vo (te louvo)

      Pois se[C]i que sobre todos És [Am]Senhor  [D]        [G]         [C/D]

           Al[G]eluia (aleluia), aleluia,[F/G] (aleluia),

           Aleluia[C],  louvemo[Am]s ao Senhor        [C/D]

[Somente vozes]
           Al[G]eluia (aleluia), aleluia,[F/G] (aleluia),

           Alelu[C]ia,  louvemo[Am]s ao Senh[D]or        [G]

[Todos os instrumentos – dinâmica forte]
           Al[G]eluia (aleluia), aleluia,[F/G] (aleluia),

           Aleluia[C],  louvemo[Am]s ao Senhor        [C/D]

           Al[G]eluia (aleluia), aleluia,[F/G] (aleluia),

           Alelu[C]ia,  louvemo[Am]s ao Senh[D]or        [G]$c$, tom = 'G', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Seja engrandecido';
-- Cânticos: Seja o centro  (tom D, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica suave]
[Intro]
[D]  [A/C#]   [Bm]   [Bm/A]
         [G]      [D/F#]      [Em]   [A4]   [A]

SEJA O CENTRO[Asus],      SEJA O [A]TU    DO          [Dsus]       [D]
[D]EM ME[Em7]U COR[D/F#]AÇÃO, SE   [G]    [Bm7(11)] NHOR     [A]
SEJA A VIDA [Em7(11)]EM MEU PEITO        [Dsus]       [D]
[D]CAD[Em7]A    [D/F#]DIA AQUI [G]E ETERNA[Bm7(11)]     MENTE  [A]

JESUS[G9],    [D/F#]   JESUS,[A]     [Asus]       [A]
[Bm7]JE    [C9]SUS, [Bm7(11)]           [A] JESU[Asus]S,     [A]

SEJA O SOL    [Asus]   QUE[A] ME AQUECE    [Dsus]       [D]
[D]EM ME[Em7]U COR[D/F#]AÇÃO, SE [G]     [Bm7(11)]  NHOR    [A]
SEJA A FORÇA [Em7(11)]QUE ME SUSTENTA               [Dsus]       [D]
[D]CAD[Em7]A    [D/F#] DIA AQUI [G]E ETERNAMEN[Bm7]TE        [A]

JESUS, [G9]     [D/F#] JESUS, [A]     [Asus]       [A]
[Bm7]JE    [C9]SUS, [Bm7(11)]           [A] JESU[Asus]S,     [A]
[Todos os instrumentos – dinâmica média]
MEU TESOURO     [D]                   [D/F#]
MINHA RAZÃO DE VIVER  [G]                 [A]
MEU ANSEIO     [Bm7]               [F#m]

[A]É TE CONHECE[Bm7]R
POIS NÃO HÁ OUTRO IGUAL A [G]TI                        [A/C#]
A QUEM TENHO EU ALÉM DE TI   [G]       [D/F#]             [Bm7(11)]
ÉS MINHA VIDA, ÉS A FON[C9]TE JESUS      [A]                 [Bm7]             [D/F#]
POIS NÃO HÁ OUTRO IGUAL A [G]TI                        [A/C#]
A QUEM TENHO EU ALÉM DE TI   [G]       [D/F#]             [Bm7(11)]
ÉS MINHA VIDA, ÉS A FON[C9]TE JESUS        [A]                   [D]           [D/F#]

JESUS, [G9]     [D/F#]        JESUS,[A]     [Asus]       [A]
[Bm7]JE    [C9] SUS,[Bm7]       [A]JESUS,[Asus]       [A]

JESUS, [G9]     [D/F#]        JESUS,[A]     [Asus]       [A]
[Bm7]JE    [C9] SUS,[Bm7]       [A]JESUS [Asus]       [A]
[→ Intro]$c$, tom = 'D', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Seja o centro';
-- Cânticos: Senhor te quero  (tom G, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos  - dinâmica forte]
[Intro]
[G]    [C]    [Em]    [D]    [C]   [G]    [C]    [Em]    [D]    [C]

[Todos os instrumentos  - dinâmica suave]

[G]Eu te busco, te procuro oh Deus            [C]

[Em]No silêncio Tu [D]estás   [C]

[G]Eu te busco, toda hora espero em Ti, rev[C]ela-Te a mim

[Em]Conhecer-Te eu quero mais [D]         [C]

[Todos os instrumentos  - dinâmica forte]

[G]Senhor Te quero   [D]

[Em]Quero ouvir [C]Tua voz

[G]Senhor Te quero [D]mais        [C]

[G]Quero tocar-t[D]e            [Em]

Tua face eu quero ver [C]               [G]

Senhor Te quero mais[D]!        [C]

[Todos os instrumentos  - dinâmica suave]

[G]Prosseguindo para o alvo eu vou                [C]

[Em]A coroa co[D]nquistar     [C]

[G]Vou lutando, nada pode me impedir eu [C]vou Te seguir

[Em]Conhecer-Te eu quero mais[D]        [C]

[Todos os instrumentos  - dinâmica forte]

[G]Senhor Te quero   [D]

[Em]Quero ouvir [C]Tua voz

[G]Senhor Te quero [D]mais        [C]

[G]Quero tocar-t[D]e            [Em]

Tua face eu quero ver [C]               [G]

Senhor Te quero mais[D]!        [C]

[Somente violão – bateria marcando prato]

[G]Senhor Te quero   [D]

[Em]Quero ouvir [C]Tua voz

[G]Senhor Te quero [D]mais        [C]

[Todos os instrumentos  - dinâmica forte]

[G]Quero tocar-t[D]e            [Em]

Tua face eu quero ver [C]               [G]

Senhor Te quero mais[D]!        [C]           [G]$c$, tom = 'G', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Senhor te quero';
-- Cânticos: Sobre as águas  (tom B, confiança baixa)
update louvor.musicas set cifra = $c$[Somente teclado]
[Intro]
[E/B] [B]   [G#m7]   [E9]   [F#4]   [F#]

[E/B]Se o sol se pôr e[B] a noite [G#m7]chegar
  Tu és [E]quem me guia        [F#4]      [F#]
[E/B]Se a tempestade [B]me alcanç[G#m7]ar
  Tu és [E]meu abrigo   [F#4]

[B/D#]Se o mar [E]me sub[E]mergir   [F#]   [G#m]
A Tu[F#]a mão [E]me traz[E]  a  tona [F#]pra re[G#m7]spira[F#]r        [E]
E me faz andar sobr[B/D#]e as águas           [F#4]       [F#]
 [B/D#]  Tu     [E] és [E] o Deus da  [F#]   minh[G#m]a salvaçã[F#]o     [E]
[E]És o   meu dono[F#] mi[G#m7]nha Pai[F#]xão     [E]
Minha cançã[B/D#]o e o meu louvor         [F#4]     [F#]

[Todos os instrumentos – dinâmica suave]
[E/B]Se o sol se pôr e[B] a noite [G#m7]chegar
  Tu és [E]quem me guia        [F#4]      [F#]
[E/B]Se a tempestade [B]me alcanç[G#m7]ar
  Tu és [E]meu abrigo   [F#4]

[Todos os instrumentos – dinâmica forte]
[B/D#]Se o mar [E]me sub[E]mergir   [F#]   [G#m]
A Tu[F#]a mão [E]me traz[E]  a  tona [F#]pra re[G#m7]spira[F#]r        [E]
E me faz andar sobr[B/D#]e as águas           [F#4]       [F#]
 [B/D#]  Tu     [E] és [E] o Deus da  [F#]   minh[G#m]a salvaçã[F#]o     [E]
[E]És o   meu dono[F#] mi[G#m7]nha Pai[F#]xão     [E]
Minha cançã[B/D#]o e o meu louvor         [F#4]     [F#]

[C#m7]A|-   [G#m7]     [F#/A#] le - [B]    [C#m7]   lu[G#m7] -  [F#]ia,   [B] a -      le -   lu -     ia

[C#m7]A|-  [G#m7]     [F#/A#]  le -[B]    [C#m7]    [G#m7]lu -  [F#]ia,  [B]  a -      le -   lu -     ia

[B/D#]Se o mar [E]me sub[E]mergir   [F#]   [G#m]
A Tu[F#]a mão [E]me traz[E]  a  tona [F#]pra re[G#m7]spira[F#]r        [E]
E me faz andar sobr[B/D#]e as águas           [F#4]       [F#]
 [B/D#]  Tu     [E] és [E] o Deus da  [F#]   minh[G#m]a salvaçã[F#]o     [E]
[E]És o   meu dono[F#] mi[G#m7]nha Pai[F#]xão     [E]
Minha cançã[B/D#]o e o meu louvor         [F#4]     [F#]

Final: És o meu [E/B]louvor [B]   [G#m7]      [B/D#]      [E]$c$, tom = 'B', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Sobre as águas';
-- Cânticos: Só em Jesus confiarei  (tom D, confiança alta)
update louvor.musicas set cifra = $c$[Somente teclado]
[Intro (2x)]
[D]    [G/D]     [D]

Só em Jesus confi[D]arei      [G]    [A]
[D/F#]É minha forç[G]a, luz, [A]canção        [D]
Pedra angular que[D] me sustém      [G]             [A]
[D/F#]Na tempestade ou se[G]quidão     [A]         [D]

Quão gra[D/F#]nde amor, profu[G]nda paz[D/F#]            [A]
Em meio [D/F#]à luta, em[G] horas más [Bm]          [A]
Consola[G]dor, [D]és tudo em mim  [G]             [A]
[D/F#]Firmado estou em[G] seu amor      [A]     [D]     [G/D]     [D]

[Todos os instrumentos - Dinamica suave]
Só em Jesus, [D]que encarnou      [G]           [A]
[D/F#]Poder de Deus[G] num frágil ser   [A]         [D]
Foi desprezado pe[D]los seus  [G]            [A]
[D/F#]Mas se agradou, por[G] mim, morrer   [A]         [D]

[Todos os instrumentos - Dinamica forte]

[D/F#]E lá na cr[G]uz, o próp[D/F#]rio Deus    [A]
A [D/F#]  sua [G]ira [Bm]satisfe[A]z
O meu [G]pecado su[D]portou   [G]         [A]
[D/F#]Vivo na morte[G] dele estou [A]        [D]     [G/D]     [D]

[Somente teclado]
Foi sepultada a[D] nossa luz [G/B]         [A/C#]
[D/F#]Tragada pela [G]escuridão[A]        [D]

[Todos os instrumentos - crescendo]
Mas no terceiro [G/B]dia, então        [A/C#]
[D]Ressuscitou o [G]meu Senho[A]r              [D]

[Todos os instrumentos - Dinamica forte]
Grande[D/F#] vitória[G] conqui[D/F#]stou        [A]
Do [D/F#]vil peca[G]do me li[Bm]vrou     [A]
Então[G] sou Dele e [D]Ele é meu   [G]           [A]
[D/F#]Pelo seu sang[G]ue que verte[A]u           [D]

[Interludio]
[Am]    [Em]    [D]     [D]
        [Am]    [Em]    [Bsus]   [Bsus]

Não há mais culpa nem pa[E]vor       [A]         [B]
[E/G#]Esse é o poder de [A]Cristo em [B]mim                [E]
Jesus comanda me[E]u viver     [A]         [B]
[E/G#]Desde o iní[A]cio até o[B] fim        [E]

Nenhuma [E/G#]força pod[A]erá [E/G#]       [B]
De [E/G#]sua mão [A]me arrancar[C#m]       [B]
Até[A] com ele me [E]encontra[A]r             [B]
[E/G#]No seu pod[A]er eu viverei  [B]        [E]

Nenhuma [E/G#]força pod[A]erá [E/G#]       [B]
De [E/G#]sua mão [A]me arrancar[C#m]       [B]
Até[A] com ele me [E]encontra[A]r             [B]
[E/G#]No seu pod[A]er eu viverei  [B]        [E]$c$, tom = 'D', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Só em Jesus confiarei';
-- Cânticos: Só tu és Santo  (tom G, confiança média)
update louvor.musicas set cifra = $c$[Intro]
[G9]  [C9]

[G9]   Tudo está preparado aqui
[C9]      A casa e o meu coração também
[G9/B]     Tu és o único motivo
Que me fez   [C9]che__gar [D4]      [C/E]
[G9]   Os filhos já estão chegando aqui
[C9]      Agora, somos dois ou três ou mais
[G9/B]     Encontre meu coração
Disposto a queimar    por ti  [C9]      [D4]    [C9]
Todos os versos[G9/B] e canções
Que eu conse[C9]guir cantar
Todas as [G9/B]vezes quebrantado
Só qu[C9]ero te falar

Teu é o re[Em7(11)]ino e a glória [D]pra sempre!    [C9]
Teu é o dom[Em7(11)]ínio e o  po[D]der Amém e amém!      [C9]

Teu é o re[Em7(11)]ino e a glória [D]pra sempre!    [C9]
Teu é o dom[Em7(11)]ínio e o  po[D]der Amém e amém!      [C9]

[Passagem - dinâmica do refrão]
  [G9]   [C9]    [G9/B]
  [Am7(11)]   [G9/B]   [C9]

[G9]   Tudo está preparado aqui
[C9]      A casa e o meu coração também
[G9/B]     Tu és o único motivo
Que me fez   [C9]che__gar [D4]      [C/E]
[G9]   Os filhos já estão chegando aqui
[C9]      Agora, somos dois ou três ou mais
[G9/B]     Encontre meu coração
Disposto a queimar    por ti  [C9]      [D4]    [C9]
Todos os versos[G9/B] e canções
Que eu conse[C9]guir cantar
Todas as [G9/B]vezes quebrantado
Só qu[C9]ero te falar

Teu é o re[Em7(11)]ino e a glória [D]pra sempre!    [C9]
Teu é o dom[Em7(11)]ínio e o  po[D]der Amém e amém!      [C9]

Teu é o re[Em7(11)]ino e a glória [D]pra sempre!    [C9]
Teu é o dom[Em7(11)]ínio e o  po[D]der Amém e amém       [C9]
  [G9]   [C9]    [G9/B]
  [Am7(11)]   [G9/B]   [C9]

[Refrão - Todos os instrumentos crescendo aos poucos]

Só tu és santo![G9] Só tu és santo!        [C9]
Não há outro como tu     [G9/B]
Não há outro como [Am7(11)]tu
Não há outro como [G9/B]tu
Não há outro como [C9]Jesus

[Refrão - Todos os instrumentos - dinâmica forte]
Só tu és [G9]santo! Só tu és [C9]santo!
Não há outro como [G9/B]tu
Não há outro como [Am7(11)]tu
Não há outro como [G9/B]tu
Não há outro como [C9]Jesus$c$, tom = 'G', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Só tu és Santo';
-- Cânticos: Te agradeço  (tom D, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos  - dinâmica forte]
[Intro]
[G]    [D]     [G]     [D]

Por[D] tudo o que tens feito        [G]
Por tudo[D] o que vais fazer           [A]
Por [D]tuas promessas e [D/F#]tudo o que [G]és
Eu quer[D/A]o te agradecer          [A]
Com todo o meu ser            [G]      [D]      [G/A]

Por[D] tudo o que tens feito        [G]
Por tudo[D] o que vais fazer           [A]
Por [D]tuas promessas e [D/F#]tudo o que [G]és
Eu quer[D/A]o te agradecer          [A]
Com todo o meu ser            [G]      [D]      [D/F#]

Te agradeço,   [G]meu Senhor        [D]     [D/F#]
Te agradeço,   [G]meu Senhor        [D]     [G/A]

Te agradeço po[D]r me libertar e salvar                    [D/F#]
[G]Por ter morrido em meu lugar
Te agrade - [D/A]ço    [D/F#]        [G]
Jesus, te agrade - ço   [D/A]     [D/F#]        [G]
Eu te agrade - ço [D/A]     [D/F#]        [G]
Te agr[Em/D]adeço  [D]         [G]     [D]    [G/A]

[Somente teclado e violão]
Por[D] tudo o que tens feito        [G]
Por tudo[D] o que vais fazer           [A]

[Todos os instrumentos  - dinâmica forte]
Por [D]tuas promessas e [D/F#]tudo o que [G]és
Eu quer[D/A]o te agradecer          [A]
Com todo o meu ser            [G]      [D]      [D/F#]

Te agradeço,   [G]meu Senhor        [D]     [D/F#]
Te agradeço,   [G]meu Senhor        [D]     [G/A]

Te agradeço po[D]r me libertar e salvar                    [D/F#]
[G]Por ter morrido em meu lugar
Te agrade - [D/A]ço    [D/F#]        [G]
Jesus, te agrade - ço   [D/A]     [D/F#]        [G]
Eu te agrade - ço [D/A]     [D/F#]        [G]
Te agr[Em/D]adeço  [D]        [G/A]

[Somente vozes]
Te agradeço po[D]r me libertar e salvar                    [D/F#]

[Todos os instrumentos  - dinâmica forte]
[G]Por ter morrido em meu lugar
Te agrade - [D/A]ço    [D/F#]        [G]
Jesus, te agrade - ço   [D/A]     [D/F#]        [G]
Eu te agrade - ço [D/A]     [D/F#]        [G]
Te agr[Em/D]adeço  [D]
Te agr[Em/D]adeço  [D]
Te agr[Em/D]ade------ço    [D]$c$, tom = 'D', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Te agradeço';
-- Cânticos: Te louvarei (Perto quero estar)  (tom Bb, confiança alta)
update louvor.musicas set cifra = $c$[Somente teclado e violão]
[INTRO]
[G] [D/G] [C/G]  [G] [D/G] [C/G]  [F7+] [Bb9]

[Bb]              PERTO QUERO ESTAR        [Eb/Bb]          [F/A]
JUNTO AOS TEUS PÉS                [Bb]         [F/A]
POIS PRAZER MAIOR NÃO HÁ      [Eb/G]                        [Gm]
QUE ME RE[Gm7/F]NDER E TE ADORAR             [Eb7M]       [F/A]     [B9]
TUDO QUE HÁ EM MIM                  [Eb/Bb]         [F/A]
QUERO TE OFERTAR               [Bb]         [F/A]
MAIS AINDA É POUCO EU SEI  [Eb/G]                           [Gm]
SE  COM[Gm7/F]PARADO AO QUE GANHEI        [Eb7M]                       [Bb9]
NÃO SOU APENAS SERVO   [Eb/F]
TEU AMIGO ME TORNEI  [F/A]             [Bb9]      [Eb/Bb]         [B9]

  TE  LOU.[F/Bb]..VAREI     [Eb/Bb]            [Bbadd9]
NÃO IMPORTAM AS [F/A]CIRCUNSTÂNCIAS     [Eb/G]                            [Bbadd9]
   AD[F/Bb]O...RAREI     [Eb/Bb]        [Gm7]
 SOMENTE A TI JESUS       [Eb/F]      [Bbadd9]

[Todos os instrumentos – dinâmica suave]
[Bb]              PERTO QUERO ESTAR        [Eb/Bb]          [F/A]
JUNTO AOS TEUS PÉS                [Bb]         [F/A]
POIS PRAZER MAIOR NÃO HÁ      [Eb/G]                        [Gm]
QUE ME RE[Gm7/F]NDER E TE ADORAR             [Eb7M]       [F/A]     [B9]
TUDO QUE HÁ EM MIM                  [Eb/Bb]         [F/A]
QUERO TE OFERTAR               [Bb]         [F/A]

MAIS AINDA É POUCO EU SEI  [Eb/G]                           [Gm]
SE  COM[Gm7/F]PARADO AO QUE GANHEI        [Eb7M]                       [Bb9]
NÃO SOU APENAS SERVO   [Eb/F]
TEU AMIGO ME TORNEI  [F/A]             [Bb9]      [Eb/Bb]         [B9]

[Todos os instrumentos – dinâmica forte]
  TE  LOU.[F/Bb]..VAREI     [Eb/Bb]            [Bbadd9]
NÃO IMPORTAM AS [F/A]CIRCUNSTÂNCIAS     [Eb/G]                            [Bbadd9]
   AD[F/Bb]O...RAREI     [Eb/Bb]        [Gm7]
 SOMENTE A TI JESUS       [Eb/F]      [Bbadd9]

  TE  LOU.[F/Bb]..VAREI     [Eb/Bb]            [Bbadd9]
NÃO IMPORTAM AS [F/A]CIRCUNSTÂNCIAS     [Eb/G]                            [Bbadd9]
   AD[F/Bb]O...RAREI     [Eb/Bb]        [Gm7]
 SOMENTE A TI JESUS       [Eb/F]      [Bbadd9]        [Gm7]
 SOMENTE A TI JESUS       [Eb/F]      [Bbadd9]        [Gm7]
 SOMENTE A TI JESUS       [Eb/F]      [Bbadd9]$c$, tom = 'Bb', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Te louvarei (Perto quero estar)';
insert into louvor.musicas (titulo, artista, tom, cifra, categoria, tom_revisar) select 'Te louvarei (Perto quero estar)', '', 'Bb', $c$[Somente teclado e violão]
[INTRO]
[G] [D/G] [C/G]  [G] [D/G] [C/G]  [F7+] [Bb9]

[Bb]              PERTO QUERO ESTAR        [Eb/Bb]          [F/A]
JUNTO AOS TEUS PÉS                [Bb]         [F/A]
POIS PRAZER MAIOR NÃO HÁ      [Eb/G]                        [Gm]
QUE ME RE[Gm7/F]NDER E TE ADORAR             [Eb7M]       [F/A]     [B9]
TUDO QUE HÁ EM MIM                  [Eb/Bb]         [F/A]
QUERO TE OFERTAR               [Bb]         [F/A]
MAIS AINDA É POUCO EU SEI  [Eb/G]                           [Gm]
SE  COM[Gm7/F]PARADO AO QUE GANHEI        [Eb7M]                       [Bb9]
NÃO SOU APENAS SERVO   [Eb/F]
TEU AMIGO ME TORNEI  [F/A]             [Bb9]      [Eb/Bb]         [B9]

  TE  LOU.[F/Bb]..VAREI     [Eb/Bb]            [Bbadd9]
NÃO IMPORTAM AS [F/A]CIRCUNSTÂNCIAS     [Eb/G]                            [Bbadd9]
   AD[F/Bb]O...RAREI     [Eb/Bb]        [Gm7]
 SOMENTE A TI JESUS       [Eb/F]      [Bbadd9]

[Todos os instrumentos – dinâmica suave]
[Bb]              PERTO QUERO ESTAR        [Eb/Bb]          [F/A]
JUNTO AOS TEUS PÉS                [Bb]         [F/A]
POIS PRAZER MAIOR NÃO HÁ      [Eb/G]                        [Gm]
QUE ME RE[Gm7/F]NDER E TE ADORAR             [Eb7M]       [F/A]     [B9]
TUDO QUE HÁ EM MIM                  [Eb/Bb]         [F/A]
QUERO TE OFERTAR               [Bb]         [F/A]

MAIS AINDA É POUCO EU SEI  [Eb/G]                           [Gm]
SE  COM[Gm7/F]PARADO AO QUE GANHEI        [Eb7M]                       [Bb9]
NÃO SOU APENAS SERVO   [Eb/F]
TEU AMIGO ME TORNEI  [F/A]             [Bb9]      [Eb/Bb]         [B9]

[Todos os instrumentos – dinâmica forte]
  TE  LOU.[F/Bb]..VAREI     [Eb/Bb]            [Bbadd9]
NÃO IMPORTAM AS [F/A]CIRCUNSTÂNCIAS     [Eb/G]                            [Bbadd9]
   AD[F/Bb]O...RAREI     [Eb/Bb]        [Gm7]
 SOMENTE A TI JESUS       [Eb/F]      [Bbadd9]

  TE  LOU.[F/Bb]..VAREI     [Eb/Bb]            [Bbadd9]
NÃO IMPORTAM AS [F/A]CIRCUNSTÂNCIAS     [Eb/G]                            [Bbadd9]
   AD[F/Bb]O...RAREI     [Eb/Bb]        [Gm7]
 SOMENTE A TI JESUS       [Eb/F]      [Bbadd9]        [Gm7]
 SOMENTE A TI JESUS       [Eb/F]      [Bbadd9]        [Gm7]
 SOMENTE A TI JESUS       [Eb/F]      [Bbadd9]$c$, 'Cânticos', false where not exists (select 1 from louvor.musicas where categoria = 'Cânticos' and titulo = 'Te louvarei (Perto quero estar)');
-- Cânticos: Tempo que se chama hoje  (tom G, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica média]
[Intro]
[G/F]  [C/E]   [C/E]   [C/G] [C9]   [G9]
              [G/F] [C/E]   [C/E]   [D]

[G]     Eu sei Senhor,        [D/G]
Tu tens o me[G/B]lhor [C7M]pra mim oh [D/C]Deus   [Em7]
E os Teus planos [G/B]são per—[C7M]fei—tos    [D/C]     [Em7]
[Bm7]E os Teus planos são per[Am7]–fei–tos   [D]    [G]     [C/G]

[G]    Quero entregar,          [D/G]
Todo o[G/B] meu ser a[C7M]   Ti [D/C]  Senhor [Em7]
Nos Teus planos[G/B] quero [C7M]sempre es[D/C]tar      [Em7]
[Bm7]Nos Teus planos quero [Am7]sempre [D]estar           [G]     [Am7]     [C/D]

[Todos os instrumentos – dinâmica forte]
E no temp[G]o que se chama hoje, faz-me viv[D/G]er    [Bm7]         [Em7]
E no te[C7+]mpo que se chama hoje, faz-me [D/C]saber  [Bm7]          [E/G#]
E no te[Am7]mpo que se chama hoje, eu busca[G/B]rei   [C7+]         [A/C#]
Teus sonhos [C/D]         [Am7]       [Em7]        [F7+]       [F7+]       [C/D]

[Todos os instrumentos – dinâmica média]

[G]     Eu sei Senhor,        [D/G]
Tu tens o me[G/B]lhor [C7M]pra mim oh [D/C]Deus   [Em7]
E os Teus planos [G/B]são per—[C7M]fei—tos    [D/C]     [Em7]
[Bm7]E os Teus planos são per[Am7]–fei–tos   [D]    [G]     [C/G]

[G]    Quero entregar,          [D/G]
Todo o[G/B] meu ser a[C7M]   Ti [D/C]  Senhor [Em7]
Nos Teus planos[G/B] quero [C7M]sempre es[D/C]tar      [Em7]
[Bm7]Nos Teus planos quero [Am7]sempre [D]estar           [G]     [Am7]     [C/D]

[Todos os instrumentos – dinâmica forte]
E no temp[G]o que se chama hoje, faz-me viv[D/G]er    [Bm7]         [Em7]
E no te[C7+]mpo que se chama hoje, faz-me [D/C]saber  [Bm7]          [E/G#]
E no te[Am7]mpo que se chama hoje, eu busca[G/B]rei   [C7+]         [A/C#]
Teus sonhos [C/D]

   [C/E]  Eu [D/F#]   a--[G]---do---[C]ro, a   [F#m7(5-)]Ti oh Deus de salv[B7(5#)]ação
[D/C]         Eu me cu[G/B]rvo, peran[Em7]te os Teus ol[D]hos   [C7M]
[G/B]Santo, Sa[C9]nto, Sant[G/D]o Tu és  [Am7]     [D]
Senhor[F7+],     [G] Senhor [F7+]      [Esus]

[D/F#]     [E/G#]Eu    a--[A]---do[D]---ro, a[G#m7(5-)]   Ti oh Deus de [C#7(5#)]salvação
[E/D]         Eu me cu[A/C#]rvo, perant[F#m7]e os Teus olho[E]s     [D7M]
[A/C#]Santo, San[D9]to, Santo[A/E] Tu és   [Bm7]     [E]
Senhor[G7+],     [A] Senhor,[G7+]      [A]  Senho[G7+]r$c$, tom = 'G', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Tempo que se chama hoje';
-- Cânticos: Toma o meu coração  (tom G, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica suave]
[Intro]
[G]    [Em]   [C9]   [C/D]   [G]   [Em]   [C9]   [D]

[G]Este é meu desejo: Se[Em]nhor, Te [C9]honrar   [G]      [D]
[Em]Com meu coraçã[D/F#]o, Te [G]adorar            [F]    [D4]    [D]
[G]Tudo o que há em mim Te dá[Em] louvo[C9]r   [G]   [C/D]
[Em]Só a Ti [D/F#] a-----d[G]oro, meu Senhor      [F]      [D4]     [D]

[G]  Toma o meu coração        [D/F#]
E toda a minha alma       [Am]
Eu vivo[C] só [C/D] pra Ti  [G]
Sempre que eu respirar            [D/F#]
Cada vez que eu acordar           [Am]
Faze o Teu quer[C]er em mim [C/D]           [G]
[→ Intro]

[Todos os instrumentos – dinâmica forte]
[G]Este é meu desejo: Se[Em]nhor, Te [C9]honrar   [G]      [D]
[Em]Com meu coraçã[D/F#]o, Te [G]adorar            [F]    [D4]    [D]
[G]Tudo o que há em mim Te dá[Em] louvo[C9]r   [G]   [C/D]
[Em]Só a Ti [D/F#] a-----d[G]oro, meu Senhor      [F]      [D4]     [D]

[G]  Toma o meu coração        [D/F#]
E toda a minha alma       [Am]
Eu vivo[C] só [C/D] pra Ti  [G]
Sempre que eu respirar            [D/F#]
Cada vez que eu acordar           [Am]
Faze o Teu quer[C]er em mim [C/D]           [G]

[G]  Toma o meu coração        [D/F#]
E toda a minha alma       [Am]
Eu vivo[C] só [C/D] pra Ti  [G]
Sempre que eu respirar            [D/F#]
Cada vez que eu acordar           [Am]
Faze o Teu quer[C]er em mim [C/D]           [G]
[→ Intro]

[Somente teclado e vozes]
[G]  Toma o meu coração        [D/F#]
E toda a minha alma       [Am]
Eu vivo[C] só [C/D] pra Ti  [G]
Sempre que eu respirar            [D/F#]
Cada vez que eu acordar           [Am]
Faze o Teu quer[C]er em mim [C/D]           [G]$c$, tom = 'G', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Toma o meu coração';
-- Cânticos: Tu Sondas  (tom G, confiança média)
update louvor.musicas set cifra = $c$[Somente teclado, violão e baixo]
[Intro (2x)]
[D/F#] [C/E]   [D] [G/B]   [C]

Teus  olho[G]s  revelam  que  eu
[Em7]Nada  posso  esconder
Que  não  sou  nada  sem [C7+] ti           [Am]
oh,  fiel  Senhor    [D/F#]
[G]Tudo  tu  sabes  de  mim
Qu[Em7]ando  sondas  o  meu  coração
Eis  que  tudo[C7+]  podes  ver      [Am]
Bem  [Dsus]dentro  de[D]  mim

[Todos os instrumentos – dinâmica suave]
[G/B]Leva  minha  vida  [C7+]a  uma  só  verda[G/B]de       [C7+]
Pois  quand[G/B]o  me  sondas        [C7+]      [Am7]
Na[D/F#]da  posso  ocultar

[Todos os instrumentos – dinâmica forte]
[G]Sei  que  a  tua [D/F#] fidelidade [Em7] que  leva  minha  vida    [Em7/D]
Mais  além [C7+] do  que  eu  possa  ima[Am7]ginar               [D]     [C/E]      [D/F#]
[G]Sei  e  [D/F#]não  posso  negar   [Em7]
Que  os  teus  olhos  sobre  mim                  [C7+]
Me  ench[C/D]em  da  tua  paz   [G]
[→ Intro]

[Todos os instrumentos – dinâmica suave]
Teus  olho[G]s  revelam  que  eu
[Em7]Nada  posso  esconder
Que  não  sou  nada  sem [C7+] ti           [Am]
oh,  fiel  Senhor    [D/F#]

[G]Tudo  tu  sabes  de  mim
Qu[Em7]ando  sondas  o  meu  coração
Eis  que  tudo[C7+]  podes  ver      [Am]
Bem  [Dsus]dentro  de[D]  mim
[G/B]Leva  minha  vida  [C7+]a  uma  só  verda[G/B]de       [C7+]
Pois  quand[G/B]o  me  sondas        [C7+]      [Am7]
Na[D/F#]da  posso  ocultar

[Todos os instrumentos – dinâmica forte]
[G]Sei  que  a  tua [D/F#] fidelidade [Em7] que  leva  minha  vida    [Em7/D]
Mais  além [C7+] do  que  eu  possa  ima[Am7]ginar               [D]     [C/E]      [D/F#]
[G]Sei  e  [D/F#]não  posso  negar   [Em7]
Que  os  teus  olhos  sobre  mim                  [C7+]
Me  ench[C/D]em  da  tua  paz   [G]                [E]   [E/G#]

[A]Sei  que  a  tua [E/G#] fidelidad[F#m7]e  que  leva  minha  vida       [F#m7/E]
Mais  além [D7+] do  que  eu  possa  ima[Bm7]ginar            [E]     [D/F#]       [E/G#]
[A]Sei  e  nã[E/G#]o  posso  negar    [F#m7]
Que  os  teus  olhos [F#m7/E] sobre  mim     [D7+]
Me  enc[E]hem  da  tua  paz          [F#m]
  que  os  teus  olhos[F#m7/E]  sobre  mim      [D7+]
Me  ench[E]em  da  tua  paz      [F#m]
  que  os  teus  olhos[F#m7/E]  sobre  mim      [D7+]
Me  enc[E]hem  da  tua  paz       [A]$c$, tom = 'G', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Tu Sondas';
-- Cânticos: Tu és Bom  (tom E, confiança média)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica forte]
[Intro (2x)]
[E]   [B/E]   [D/E]   [A/E]

Senh[E]or, Tu és bom
Tua mis[B/D#]ericórdia é pra sempre    [D]       [A/C#]
Senho[E]r, Tu és bom
Tua mise[B/D#]ricórdia é pra sempre      [D]       [A/C#]

[A]Todos os povos te exaltarão  [B9]
[C]De geração em geraçã[D]o

Te adorar[E]ei  [B9]
Al[D]eluia! Al[A]eluia!
Te adorar[E]ei  [B9]
Por tudo que és        [D]   [A]
Te adora[E]rei [B9]
Aleluia! [D]Aleluia! [A]
Te ador[E/G#]arei [B9]
Por tudo que és       [C]   [D]
[→ [intro]]

Senh[E]or, Tu és bom
Tua mis[B/D#]ericórdia é pra sempre    [D]       [A/C#]
Senho[E]r, Tu és bom
Tua mise[B/D#]ricórdia é pra sempre      [D]       [A/C#]

[A]Todos os povos te exaltarão  [B9]
[C]De geração em geraçã[D]o

Te adorar[E]ei  [B9]
Al[D]eluia! Al[A]eluia!
Te adorar[E]ei  [B9]
Por tudo que és        [D]   [A]
Te adora[E]rei [B9]

Aleluia! [D]Aleluia! [A]
Te ador[E/G#]arei [B9]
Por tudo que és       [C]   [D]

Deus é bom...
[E]   [G]  [A]  [E]   [D]  [A/C#]

Deus é bom o [E]tempo todo [G]      [A]
O tempo [E]todo,  Deus é bom   [D]     (4x[A/C#])

[A]Todos os povos te exaltarão  [B9/A]
[C]De geração em geraçã[D]o

[Somente violão e teclado – bateria marcando]
Te adora[E]rei [B9]
[D]Aleluia! Ale[A]luia!
Te ador[E]arei [B9]
Por tudo que és        [D]   [A]

[Todos os instrumentos – dinâmica forte]
Te adora[E]rei [B9]
Aleluia! [D]Aleluia! [A]
Te adora[E/G#]rei    [B9]
Por tudo que és       [C]   [D]
Por tudo que és       [C]   [D]
Por tudo que és       [C/E]    [D/F#]
Deus[E] é bom!$c$, tom = 'E', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Tu és Bom';
-- Cânticos: Tu És o Meu Deus (B)  (tom G#m, confiança baixa)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica suave]
[Intro (2x)]
[G#m7]   [E]   [B]   [F#/A#]

[G#m7]Não há barreiras que possam ficar [E]
Entre mim Se[B]nhor e o teu amor       [F#/A#]
[G#m7]O meu pecado foi pago e apagad[E]o
Por teu [B]favor que me alcançou   [F#/A#]

[C#m7]     A  minha [B/D#]fé firma[F#]da está em ti Jesus   [G#m7]
[C#m7]Meu amanhã cont[B/D#]igo est[F#]á

[Todos os instrumentos – dinâmica forte]
Pois tu és [G#m7]o meu Deus
Meu Senh[E]or  refúgio na[B]s tribulações           [F#/A#]
Meu amigo[G#m7], soberano,        [E]
Para sempre[B/D#] eu te adoro, oh[F#/A#] Senhor
[→ Intro]

[Todos os instrumentos – dinâmica suave]
Eu Enc[G#m7]ontro vida eterna em ti [E]
És meu salva[B]dor e redentor    [F#/A#]
[G#m7]Livre eu sou através dess[E]e amor
Que me restaurou[B] me limpou     [F#/A#]

[C#m7]     A  minha [B/D#]fé firma[F#]da está em ti Jesus   [G#m7]
[C#m7]    Meu amanhã [B/D#]contigo[F#] está

[Todos os instrumentos – dinâmica forte]
Pois tu és [G#m7]o meu Deus
Meu Senh[E]or  refúgio na[B]s tribulações           [F#/A#]
Meu amigo[G#m7], soberano,        [E]
Para sempre[B/D#] eu te adoro, oh[F#/A#] Senhor
[→ Intro]

[Somente teclado e violão]
[C#m7]     A  minha [B/D#]fé firma[F#]da está em ti Jesus   [G#m7]
[C#m7]Meu amanhã cont[B/D#]igo est[F#]á

[Todos os instrumentos – dinâmica forte]
Pois tu és [G#m7]o meu Deus
Meu Senh[E]or  refúgio na[B]s tribulações           [F#/A#]
Meu amigo[G#m7], soberano,        [E]
Para sempre[B/D#] eu te adoro, oh[F#/A#] Senhor
[→ Intro]$c$, tom = 'G#m', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Tu És o Meu Deus (B)';
-- Cânticos: Tu És o Meu Deus (D)  (tom Bm, confiança baixa)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica suave]
[Intro (2x)]
[Bm]   [G]    [D/F#]   [A/C#]

[Bm]Não há barreiras que possam ficar[G]
Entre mim Se[D]nhor e o teu amor   [A/C#]
[Bm]O meu pecado foi pago e apagado [G]
Por teu[D] favor que me alcanço[A/C#]u

[Em]     A  minha [D/F#]fé firmad[A]a está em ti Jes[Bm]us
[Em]Meu amanh[D/F#]ã contigo [A]está

[Todos os instrumentos – dinâmica forte]
Pois tu és o meu Deus     [Bm]
Meu Senh[G]or  refúgio na[D/F#]s tribulações[A/C#]
Meu ami[Bm]go, soberano,   [G]
Para[D/F#] sempre eu te ador[A/C#]o, oh Senhor
[→ Intro]

[Todos os instrumentos – dinâmica suave]
Eu [Bm]Encontro vida eterna [G]em ti
És meu salva[D/F#]dor e redentor  [A/C#]
[Bm]Livre eu sou através [G]desse amor
Que me restaurou[D] me limpou[A/C#]

[Em]    A  minha [D/F#]fé     firma[A]da está em ti Jesu[Bm]s
[Em]    Meu amanh[D/F#]ã contigo es[A]tá

[Todos os instrumentos – dinâmica forte]
Pois tu és o meu [Bm]Deus
Meu Senh[G]or  re[D/F#]fúgio nas tri[A/C#]bulações
Meu am[Bm]igo, soberano,  [G]
Para[D/F#] sempre eu te ador[A/C#]o, oh Senhor
[→ Intro]

[Somente teclado e violão]
[Em]     A  minha [D/F#]fé firmad[A]a está em ti Jes[Bm]us
[Em]Meu amanh[D/F#]ã contigo [A]está

[Todos os instrumentos – dinâmica forte]
Pois tu és o meu Deus     [Bm]
Meu Senh[G]or  refúgio na[D/F#]s tribulações[A/C#]
Meu ami[Bm]go, soberano,   [G]
Para[D/F#] sempre eu te ador[A/C#]o, oh Senhor
[→ Intro]$c$, tom = 'Bm', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Tu És o Meu Deus (D)';
-- Cânticos: Tu és Santo  (tom G, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica forte]
[Intro]
[G]   [G]    [C]    [C]    [Am]    [Am]   [D]   [D]

[G]Tu és santo  (Tu és santo)
Poderos[C9]o   (Poderoso)
Tu és di[Am7]gno  (Tu és digno)
De todo o louvor  (de [D9]todo louvor)

Seguirei  [G](seguirei)
Teus caminho[C9]s  (Teus caminhos)
Te amarei [Am7] (Te amarei)
Pra sem [D/F#]- pre  [G] (pra sem - [D/F#]pre)   [G]

E eu cant[C9]o, e louvo,[D9] ao Rei que é[Em7] digno      [D/F#]
E eu cant[C9]o, me prostro,[D9] diante de Ti[Em7]         [D/F#]
E eu cant[C9]o, e louvo,[D9] ao Rei que é[Em7] digno      [D/F#]
E eu cant[C9]o, me prostro, [D]diante de [Em7]Ti         [A4]
Tu és meu Deus de pa[C9]z, quero viver                 [D9]
Minha vida em Ti!            [G]      [G]     [C]      [D]

[Somente violão – bateria marcando]
[G]Tu és santo  (Tu és santo)
Poderos[C9]o   (Poderoso)
Tu és di[Am7]gno  (Tu és digno)
De todo o louvor  (de [D9]todo louvor)

[Todos os instrumentos – dinâmica forte]
Seguirei  [G](seguirei)
Teus caminho[C9]s  (Teus caminhos)
Te amarei [Am7] (Te amarei)
Pra sem [D/F#]- pre  [G] (pra sem - [D/F#]pre)   [G]

E eu cant[C9]o, e louvo,[D9] ao Rei que é[Em7] digno      [D/F#]
E eu cant[C9]o, me prostro,[D9] diante de Ti[Em7]         [D/F#]
E eu cant[C9]o, e louvo,[D9] ao Rei que é[Em7] digno      [D/F#]
E eu cant[C9]o, me prostro, [D]diante de [Em7]Ti         [A4]

Tu és meu Deus de pa[C9]z, quero viver                 [D9]
Minha vida em Ti!           [G]

Tu és meu Deus de pa[C9]z, quero viver                 [D9]
Minha vida em Ti!           [G]

Tu és meu Deus de pa[C9]z, quero viver                 [D9]
Minha vida em Ti!           [G]$c$, tom = 'G', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Tu és Santo';
-- Cânticos: Tu és tremendo  (tom E, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos]
[Intro]
[E]   [G#m]   [C#m]   [G#m]   [A]   [B]    [E]   [B]

[E]TU ÉS SOBERANO SOBRE[G#m] A TERRA                [C#m]

SOBRE OS CÉUS TU ÉS SE[G#m]NHOR ABSOLUTO       [A]         [B]           [E]      [B]

[E]TUDO QUE EXISTE E [G#m]ACONTECE                [C#m]

TU O SABES [G#m]MUITO BEM            [A]

[B]TU ÉS TREMENDO       [E]

E [F#m]APESAR DESSA GL[A]ÓRIA QUE TE[E]NS

[F#m]TU TE IMPORTAS COMIG[A]O TAMBÉM   [E]

E ES[C#m]TE AMOR TÃO GRANDE       [G#m]

EL[A]EVA-ME AMARRA-ME A[Bdim] TI                   [B]

TU ÉS TREMENDO    [E]                   [B]

[Todos os instrumentos – dinâmica baixa]
[E]TU ÉS SOBERANO SOBRE[G#m] A TERRA                [C#m]

SOBRE OS CÉUS TU ÉS SE[G#m]NHOR ABSOLUTO       [A]         [B]           [E]      [B]

[Todos os instrumentos – dinâmica forte]
[E]TUDO QUE EXISTE E [G#m]ACONTECE                [C#m]

TU O SABES [G#m]MUITO BEM            [A]

[B]TU ÉS TREMENDO       [E]

E [F#m]APESAR DESSA GL[A]ÓRIA QUE TE[E]NS

[F#m]TU TE IMPORTAS COMIG[A]O TAMBÉM   [E]

E ES[C#m]TE AMOR TÃO GRANDE       [G#m]

EL[A]EVA-ME AMARRA-ME A[Bdim] TI                   [B]

TU ÉS TREMENDO    [E]

E [F#m]APESAR DESSA GL[A]ÓRIA QUE TE[E]NS

[F#m]TU TE IMPORTAS COMIG[A]O TAMBÉM   [E]

E ES[C#m]TE AMOR TÃO GRANDE       [G#m]

EL[A]EVA-ME AMARRA-ME A[Bdim] TI                   [B]

TU ÉS TREMENDO    [E]$c$, tom = 'E', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Tu és tremendo';
-- Cânticos: Tu és  (tom Bm, confiança baixa)
update louvor.musicas set cifra = $c$[Somente violão]
[Intro]
[Bm7]  [A/C#]  [G2]

[Bm7]    Junto ao poço estava [A/C#]eu
[G2]Quando um homem judeu
Viu a [Bm7]sede que hav[A/C#]ia em mim       [G2]
[Bm7]    Sem me ouvir
[A/C#]Conheceu [G2]e me ofereceu
Uma [Bm7]água que [A/C#]jorra sem fim [G2]

[Instrumentos - dinâmica suave - bateria marcando]

[Em7]Dá-me de beber pois tenho sede              [D/F#]
Não quero mais buscar em outr[G2]as fontes                     [D/F#]
[Em7]Não precisarei aqui voltar         [D/F#]
Pra minha sede saciar             [G2]
Uma vez que eu já ouvi teu falar       [A]

Tu [D]és, por quem a minh'alma esperou                   [G]
A fonte da vida que me encontrou[Em7]
És o Dom de Deus,[G] O Messias, o meu Salvador   [A]

  [Bm7]   [A/C#]    [G]

[Todos os instrumentos - dinâmica média]
[Bm7]    Junto ao poço estava [A/C#]eu
[G2]Quando um homem judeu
Viu a [Bm7]sede que hav[A/C#]ia em mim       [G2]
[Bm7]    Sem me ouvir
[A/C#]Conheceu [G2]e me ofereceu
Uma [Bm7]água que [A/C#]jorra sem fim [G2]

[Em7]Dá-me de beber pois tenho sede              [D/F#]
Não quero mais buscar em outr[G2]as fontes                     [D/F#]
[Em7]Não precisarei aqui voltar         [D/F#]
Pra minha sede saciar             [G2]
Uma vez que eu já ouvi teu falar       [A]

Tu [D]és, por quem a minh'alma esperou                   [G]
A fonte da vida que me encontrou[Em7]
És o Dom de Deus,[G] O Messias, o meu Salvador   [A]

[Em7]Dá-me de beber pois tenho sede              [D/F#]
Não quero mais buscar em outr[G2]as fontes                     [D/F#]
[Em7]Não precisarei aqui voltar         [D/F#]
Pra minha sede saciar             [G2]
Uma vez que eu já ouvi teu falar       [A]

[Somente violão]
Tu [D]és, por quem a minh'alma esperou                   [G]
A fonte da vida que me encontrou[Em7]
És o Dom de Deus,[G] O Messias, o meu Salvador   [A]

[Todos os instrumentos - dinâmica forte]
Tu [D]és, por quem a minh'alma esperou                   [G]
A fonte da vida que me encontrou[Em7]
És o Dom de Deus,[G] O Messias, o meu Salvador   [A]$c$, tom = 'Bm', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Tu és';
-- Cânticos: Tudo entrego a Ti  (tom F, confiança média)
update louvor.musicas set cifra = $c$[Intro (2x)]
[Bb7+]    [Am7]

[Bb7+]           Eu descobri que tudo aqui não vem de mim,
percebi que o mundo não sou eu
[Am7]        Olhos abri, melhor eu vi, reconheci
O propósito que Ele me deu
[Bb7+]       Não posso mais me ansiar, acumular,
Planejar tudo por mim e só
[Am7]         Existe um Pai que sabe mais, que vai guiar
No caminho melhor

De [Bb7+]Ti não posso me esconder
os olhos do Senhor[Am7] sobre mim estão
Meu tudo [Bb7+]quero oferecer
pois o pouco do que sou vem de Tuas mãos                           [Am7]

Tudo entrego a Ti, tudo[Bb7+] que há em mim,  todo meu viver
Cada pensamento meu, cada dia [Am7]aqui, todo o meu agir
Tudo entrego a Ti, não ma[Bb7+]is eu em mim,  nova vida, sim
Recebi do próprio Deus, quero[Am7] Te seguir, abro mão de mim
Tudo entrego a Ti            [Bb7+]         [Am7]

[Bb7+]      Quero entregar desde o primeiro passo meu,
Ao abrir os olhos e acordar
[Am7]        O meu futuro, até os sonhos que eu ainda vou sonhar
[Bb7+]       Tudo que um dia fui, sou e hei de ser,
Tudo aquilo que eu conquistei
[Am7]        O meu pecado no profundo do meu ser eu confessarei

Eu poss[Bb7+]o até tentar viver Por mim
E me frustrar com a ilusão      [Am7]

Meu tudo [Bb7+]quero oferecer pois o pouco do que sou
Vem de Tuas mãos     [Am7]

Tudo entrego a Ti, tudo[Bb7+] que há em mim, todo meu viver
Cada pensamento meu, cada dia[Am7] aqui, todo o meu agir
Tudo entrego a Ti, não ma[Bb7+]is eu em mim, nova vida, sim
Recebi do próprio Deus, quero[Am7] Te seguir, abro mão de mim
Tudo entrego a Ti            [Bb7+]         [Am7]

Vou resis[Bb7+]tir a tentação, vou segurar a Tua mão
Recon[Am7]hecer o Teu perdão que restaurou meu coração
Não pos[Bb7+]so mais viver sem Ti, meu ser entrego, usa-me
Minh[Am7]a vontade resistir, tudo por Ti

[Somente vozes]
Tudo entrego a Ti, tudo[Bb7+] que há em mim, todo meu viver
Cada pensamento meu, cada dia[Am7] aqui, todo o meu agir
Tudo entrego a Ti, não ma[Bb7+]is eu em mim, nova vida, sim
Recebi do próprio Deus, quero[Am7] Te seguir, abro mão de mim
Tudo entrego a Ti            [Bb7+]         [Am7]

Tudo entrego a Ti, tudo[Bb7+] que há em mim, todo meu viver
Cada pensamento meu, cada dia[Am7] aqui, todo o meu agir
Tudo entrego a Ti, não ma[Bb7+]is eu em mim, nova vida, sim
Recebi do próprio Deus, quero[Am7] Te seguir, abro mão de mim
Tudo entrego a Ti            [Bb7+]         [Am7]$c$, tom = 'F', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Tudo entrego a Ti';
-- Cânticos: Tudo Posso  (tom D, confiança alta)
update louvor.musicas set cifra = $c$[Somente teclado]
[D9]Te louvar, Te agradecer [Em7]
Há [D/F#]tantas formas e expressões          [G9]
[D/A]Para retribuir [Bm7]o amor [Em7]    [Asus]

[Todos os instrumentos - dinâmica suave]
Real[D]izar os sonhos   [Em7]
[D/F#]Teu amor me faz est[G9]ar
[D/A]Sempre de pé con[Bm7]tinuar     [Asus]

[Todos os instrumentos - dinâmica média]
[D]Tudo posso, Deus me forta[D/F#]lece             [G9]     [Asus]     [A]
[D]  As coisas velhas se for[D/F#]am
[G7+]Tudo novo fará      [C7(9-13)]
[Bm]    Descobri [F#m]o sentido de viver[Em9]    [Em7/D]      [C#dim]      [F#7(5+-#9)]
[Bm]  Esta [F#m]é a razão que me faz can[Em7]tar        [Asus]
Tudo posso em Deus que me fort[G9]alece                      [D/F#]
 A cada dia [Em7]tudo novo se fará   [Asus]        [D]   [Asus]

[D9]Te louvar, Te agradecer [Em7]
Há [D/F#]tantas formas e expressões          [G9]
[D/A]Para retribuir [Bm7]o amor [Em7]    [Asus]

Real[D]izar os sonhos   [Em7]
[D/F#]Teu amor me faz est[G9]ar
[D/A]Sempre de pé con[Bm7]tinuar     [Asus]

[Todos os instrumentos - dinâmica forte]
[D]Tudo posso, Deus me forta[D/F#]lece             [G9]     [Asus]     [A]
[D]  As coisas velhas se for[D/F#]am
[G7+]Tudo novo fará      [C7(9-13)]
[Bm]    Descobri [F#m]o sentido de viver[Em9]    [Em7/D]      [C#dim]      [F#7(5+-#9)]

[Bm]  Esta [F#m]é a razão que me faz can[Em7]tar        [Asus]

Tudo posso em Deus que me fort[G9]alece                      [D/F#]
 A cada dia [Em7]tudo novo se fará   [Asus]        [D]   [Bb7+]     [Asus]

[D]Tudo posso, Deus me forta[D/F#]lece             [G9]     [Asus]     [A]
[D]  As coisas velhas se for[D/F#]am
[G7+]Tudo novo fará      [C7(9-13)]
[Bm]    Descobri [F#m]o sentido de viver[Em9]    [Em7/D]      [C#dim]      [F#7(5+-#9)]
[Bm]  Esta [F#m]é a razão que me faz can[Em7]tar        [Asus]

Tudo posso em Deus que me fort[G9]alece                      [D/F#]
A cada dia tu[Em7]do novo se fará          [Asus]

[D/F#] Tudo posso em Deus que me [G9]fortalece                    [D/F#]
 A cada dia [Em7]tudo novo se fará           [Asus]

[Bsus] Tudo posso em Deus que me[Em7] fortalece                [D/F#]
 A cada dia tud[G9]o novo se           [Asus]

Se fará[Bm]   [F#m]    [Em7(9)]       [Asus]

 Tudo posso em Deus que me [Em7]fortalece                    [D/F#]
 A cada dia tudo[G] novo se fará       [Asus]      [D]$c$, tom = 'D', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Tudo Posso';
-- Cânticos: Vamos adorar a Deus  (tom C, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica suave]
[Intro]
[C]   [G/B]   [Am]   [Am]
             [F]    [C/E]   [Dm]   [Gsus]
             [C]   [G/B]   [Am]   [Am]
             [F]    [G]      [C]      [Gsus]

[C]Vamos adorar a Deu[G/B]s,       [Am]
[F]Vamos adorar a Deu[C/E]s       [Dm]      [Gsus]
[C]Vamos invocar teu [G/B]nome.     [Am]      [Am/G]
[F]Vamos adorar a Deus[G7]         [C]        [Gsus]

[C]Vamos adorar a Deu[G/B]s,       [Am]
[F]Vamos adorar a Deu[C/E]s       [Dm]      [Gsus]
[C]Vamos invocar teu [G/B]nome.     [Am]      [Am/G]
[F]Vamos adorar a Deus[G7]         [C]        [C7]

[Todos os instrumentos – dinâmica forte]
Ele veio[F] em minha vida num dia [G/F]especial,      [Em]            [Am]
Trocou [Dm]meu coração por um[G7] outro sem igual    [C]                      [C7]
E est[F]a é a razão porq[G/F]ue eu digo [Em]que                 [Bbsus]
[Dm]Vamos adorar a [G7]Deus     [C9]       [Gsus]

[Todos os instrumentos – dinâmica média]
[C]Vamos adorar a Deu[G/B]s,       [Am]
[F]Vamos adorar a Deu[C/E]s       [Dm]      [Gsus]
[C]Vamos invocar teu [G/B]nome.     [Am]      [Am/G]
[F]Vamos adorar a Deus[G7]         [C]        [C7]

[Todos os instrumentos – dinâmica forte]
Ele veio[F] em minha vida num dia [G/F]especial,      [Em]            [Am]
Trocou [Dm]meu coração por um[G7] outro sem igual    [C]                      [C7]
E est[F]a é a razão porq[G/F]ue eu digo [Em]que                 [Bbsus]
[Dm]Vamos adorar a [G7]Deus     [C9]       [C7]

Ele veio[F] em minha vida num dia [G/F]especial,      [Em]            [Am]
Trocou [Dm]meu coração por um[G7] outro sem igual    [C]                      [C7]
E est[F]a é a razão porq[G/F]ue eu digo [Em]que                 [Bbsus]
[Dm]Vamos adorar a [G7]Deus     [C9]       [Am]
[Dm]Vamos adorar a [G7]Deus     [C9]       [Am]
[Dm]Vamos adorar a [G7]Deus     [C9]$c$, tom = 'C', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Vamos adorar a Deus';
-- Cânticos: Vem de Ti, Senhor  (tom C, confiança média)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica suave]
[Intro]
[F]   [C/E]   [Dm7]   [Am7]   [Bb]     [C#7+(9)]  [Gsus]

[C]Não tenho palavras pra[F/C] agradecer Tua bondade     [G9/B]                   [C]

Dia após dia me [Dm7]cercas com [G]fidelidade                 [C]                [C/E]

Nunca me deixes esque[F]cer que tudo o [Dm7]que tenho                              [C]          [F]

tudo o que sou,     [C/G]    o [F/A]que vier a ser      [C/E]

Vem[F] de Ti, Senh[G]or          [F/C]     [C]

Dependo[F] de Ti,   Preci[G/B]so de Ti   [Em7]             [F]

Sozi[Dm7]nho     [Dm7/C]nada        [G9/B]pos---[Am7]so        [Bb]   fazer[Bb/C]           [C]

Descanso [F]em Ti           [G/B]

Espero[Em7] em  ti     [F]

Sozinh[Dm7]o      [C9/E]nada         pos[G9]----[Am7]so         faze[Bb]r      [C]        [C/E]

Nunca me deixes esque[F]cer que tudo o [Dm7]que tenho                              [C]        [F]

tudo o que sou,    [C/G]    o [F/A]que vier a ser  [C/E]

Vem[F] de Ti, Senh[G]or        [F/C]      [C]

[C]Não tenho palavras pra[F/C] agradecer Tua bondade     [G9/B]                   [C]

Dia após dia me [Dm7]cercas com [G]fidelidade                 [C]                [C/E]

Nunca me deixes esque[F]cer que tudo o [Dm7]que tenho                              [C]        [F]

tudo o que sou,     [C/G]       [F/A] o que vier a ser  [C/E]

Vem[F] de Ti, Senh[G]or          [F/C]     [C]

Dependo[F] de Ti,   Preci[G/B]so de Ti   [Em7]             [F]

Sozi[Dm7]nho     [Dm7/C]nada        [G9/B]pos---[Am7]so        [Bb]   fazer[Bb/C]           [C]

Descanso [F]em Ti           [G/B]

Espero[Em7] em  ti     [F]

Sozinh[Dm7]o      [C9/E]nada         pos[G9]----[Am7]so         faze[Bb]r      [C]        [C/E]

Nunca me deixes esque[F]cer que tudo o [Dm7]que tenho                              [C]        [F]

tudo o que sou,    [C/G]    o [F/A]que vier a ser  [C/E]

Vem[F] de Ti, Senh[G]or        [C]

[F/C]Tudo o que tenho,   [C]     tudo [F/C]o que sou               [C]            [F/C]

O que vier a se[C/E]r entrego a Ti ,[F] Senhor                    [G]          [Am]     [G/B]

[Dm7]Tudo o que tenho, [C]          tud[F/C]o o que sou              [C]                [F/C]

[Bb7]O que vier [Am7]a ser entrego [Dm7]a Ti , Senhor      [G]           [Am7]        [G/B]

[Todos os instrumentos – dinâmica forte]
[A/C#]Tudo o que tenho, [D]        tud[G/D]o o que sou                  [D]            [G/D]

[C7]O que vier a[Bm7] ser entrego a [Em7]Ti , Senhor               [A]         [D/F#]

Nunca me deixes esquec[G]er que tudo o que tenh[Em7]o                              [D]                   [G]

tudo o que sou,        [D/A] o que[G/B] vier a ser      [D/F#]

Vem[G] de ti Senhor[A]        [G]           [Em7]               [D]$c$, tom = 'C', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Vem de Ti, Senhor';
-- Cânticos: Vem derrama a paz  (tom F, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica suave]
[Intro]
[F]   [C/E]    [Bb/D]   [F/A]   [Bb]   [F/A]   [Gm7]   [C]   [C]

[F]Vem derrama a paz           [C/E]
[Bb/D]Vem derrama as bençãos    [F/A]
[Bb]Sobre este povo qu[F/A]e se chama povo Teu[Gm7]                   [Csus]

[F]Dá-nos teu amor        [C/E]
[Bb/D]Dá-nos tua força [F/A]
[Bb]Pra que tentações [F/A]não venham a nos desviar[Gm7]              [C7]

[Bb]E a  [C/Bb] glória seja [Am7]dada a[Dm7] Ti
[Bb]Pelo que tens feito [F/A]
[Am]Pelo que tens sido[Dm]
[Gm7]Pelo que fará[Csus]s  Em nós  [F]             [Csus]

[Dinâmica mais forte]
[F]Vem derrama a paz           [C/E]
[Bb/D]Vem derrama as bençãos    [F/A]
[Bb]Sobre este povo qu[F/A]e se chama povo Teu[Gm7]                   [Csus]

[F]Dá-nos teu amor        [C/E]
[Bb/D]Dá-nos tua força [F/A]
[Bb]Pra que tentações [F/A]não venham a nos desviar[Gm7]              [C7]

[Somente teclado]
[Bb]E a  [C/Bb] glória seja [Am7]dada a[Dm7] Ti
[Bb]Pelo que tens feito [F/A]
[Am]Pelo que tens sido[Dm]
[Gm7]Pelo que fará[Csus]s  Em nós  [F]

[Todos os intrumentos]
[Bb]E a  [C/Bb] glória seja [Am7]dada a[Dm7] Ti
[Bb]Pelo que tens feito [F/A]
[Am]Pelo que tens sido[Dm]

[Gm7]Pelo que fará[Csus]s  Em nós  [F]       [Dm]

[Gm7]Pelo que fará[Csus]s  Em nós  [F]       [Dm]

[Gm7]Pe---[F/A]---lo[Bb]   que fa[Csus]rás  Em nós[F]$c$, tom = 'F', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Vem derrama a paz';
-- Cânticos: Vem e Adoremos  (tom G, confiança média)
update louvor.musicas set cifra = $c$[Somente teclado e violão]
[Intro (2x)]
[G]     [C/G]     [G]     [C/G]

Declaram os Céus           [G]     [C/G]
A Glória de Deus           [G]     [C/G]
E todo o Universo Vem [Em]Louvar [D/F#]           [G]
Seus fei[Am]tos contar.     [D]

Os céus e mar        [G]     [C/G]
Levantam a Voz        [G]     [C/G]
e toda a criaç[Em]ão   [D/F#] exalta [G]
[Am]ao Rei dos Reis. [D]

Vem e adoremos,     [G]    [D/F#]
vem e adoremos    [Em]     [C]
Pois Jesus    [G]     [D/F#]     é Senhor.  [Em]      [C]

[Todos os instrumentos – dinâmica forte]
Eterno Senhor        [G]     [C/G]
Que em breve virá           [G]     [C/G]
A sua palavra [Em]ficar[D/F#]á       [G]
quando tudo pas[Am]sar.         [D]

Vem e adoremos,     [G]    [D/F#]
vem e adoremos    [Em]     [C]
Pois Jesus    [G]     [D/F#]     é Senhor.  [Em]      [C]

Vem contemplemos,       [G]      [D/F#]
e nos prostremos  [Em]     [C]
Pois Jesus    [G]     [D/F#]     é Senhor.  [Em]      [C]

[Interlúdio]
  [G]     [D/F#]    [Em]   [D]     [C]     [Em]    [D]

Ale[G]luia,  [D/F#]          Al[Em]eluia [D]
Ele é digno [C]     [Em]de Louvor        [D]

Ale[G]luia,  [D/F#]          Al[Em]eluia [D]
Ele é digno [C]     [Em]de Louvor        [D]

[Somente teclado]
Vem e adoremos,     [G]    [D/F#]
vem e adoremos    [Em]     [C]
Pois Jesus    [G]     [D/F#]     é Senhor.  [Em]      [C]

[Todos os instrumentos – dinâmica forte]
Vem contemplemos,       [G]    [D/F#]
e nos prostremos  [Em]     [C]
Pois Jesus    [G/B]       [D/F#]   é Senhor.    [Em]      [C]

Pois Jesus    [G/B]       [D/F#]   é Senhor.    [Em]      [C]

Pois Jesus    [G/B]       [D/F#]   é Senhor.    [Em]      [C]$c$, tom = 'G', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Vem e Adoremos';
-- Cânticos: Vem essa é a hora  (tom D, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica suave]
[Intro]
[D]   [D]   [Dsus]   [D]   [A]    [A9]   [Em] [D/F#]   [G]

[D]Vem, esta é a hora da adoração      [Dsus]      [D]

[A]Vem, da[A9]r a Ele teu co---ra[Em]---[D/F#]ção   [G]

[D]Vem, assim como estás para adorar            [Dsus]      [D]

[A]Vem, assi[A9]m como estás diante  do  Pai    [Em]   [D/F#]       [G]
Ve[D]m

[Todos os instrumentos – dinâmica forte]
[G]Toda língua confessará ao Senhor [D]

[G]Todo joelho se dobrará         [D]

[G]Mas aquele que a Ti escolher  [Bm]

O tes[Em]ouro maior [Asus]terá

[Todos os instrumentos – dinâmica média]
[D]Vem, esta é a hora da adoração      [Dsus]      [D]

[A]Vem, da[A9]r a Ele teu co---ra[Em]---[D/F#]ção   [G]

[D]Vem, assim como estás para adorar            [Dsus]      [D]

[A]Vem, assi[A9]m como estás diante  do  Pai    [Em]   [D/F#]       [G]
Ve[D]m

[Todos os instrumentos – dinâmica forte]
[G]Toda língua confessará ao Senhor [D]
[G]Todo joelho se dobrará         [D]

[G]Mas aquele que a Ti escolher  [Bm]

O tes[Em]ouro maior [Asus]terá

[G]Toda língua confessará ao Senhor [D]
[G]Todo joelho se dobrará         [D]

[G]Mas aquele que a Ti escolher  [Bm]

O tes[Em]ouro maior [Asus]terá

[Somente teclado e violão]
[D]Vem, esta é a hora da adoração      [Dsus]      [D]

[A]Vem, da[A9]r a Ele teu co---ra[Em]---[D/F#]ção   [G]

[D]Vem, assim como estás para adorar            [Dsus]      [D]

[A]Vem, assi[A9]m como estás diante  do  Pai    [Em]   [D/F#]       [G]
Ve[D]m
Ve[D]m
Ve[D]m$c$, tom = 'D', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Vem essa é a hora';
-- Cânticos: Vem louvar  (tom E, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos - dinâmica média]
[Intro (2x)]
[E]   [F#m/E]   [G#m/E]    [F#m/E]

[E]Hoje é tempo de [F#m/E]louvar a Deus    [G#m/E]        [F#m/E]
E em nós [E]agora habita teu espí[F#m/E]rito            [D]    [Bsus]
Então [A]é só[Bsus] cantar, e [E]a Cristo exal[A]tar     [Bsus]       [E]
e sua glóri[A]a encherá [F#m]este lugar         [D]     [Bsus]

[E]Hoje é tempo de [F#m/E]louvar a Deus    [G#m/E]        [F#m/E]
E em nós [E]agora habita teu espí[F#m/E]rito            [D]    [Bsus]
Então [A]é só[Bsus] cantar, e [E]a Cristo exal[A]tar     [Bsus]       [E]
e sua glóri[A]a encherá [F#m]este lugar         [D]     [Bsus]

Vem louvar (Vem[E] [F#m/E]louvar) [G#m/E]        [F#m/E]
Vem louvar (Vem[E] lou[F#m/E]var)   [G#m/E]        [F#m/E]

No meio do[E]s louvores De[F#m/E]us habita      [G#m/E]        [F#m/E]
É seu[E] prazer cumpri[F#m/E]r o que nos diz                [D]    [Bsus]
Então [A]é só [Bsus]cantar, e[E] a Cristo [A]exaltar  [Bsus]       [E]
e sua glóri[A]a encherá este lu[F#m]gar            [D]     [Bsus]

[Somente violão - bateria marcando]
Vem louvar (Vem[E] [F#m/E]louvar) [G#m/E]        [F#m/E]
Vem louvar (Vem[E] lou[F#m/E]var)   [G#m/E]        [F#m/E]

[Todos os instrumentos - dinâmica forte]
Vem louvar (Vem[E] lou[F#m/E]var)   [G#m/E]        [F#m/E]
Vem louvar (Vem[E] lou[F#m/E]var)   [G#m/E]        [F#m/E]

Vem louvar     [E]$c$, tom = 'E', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Vem louvar';
-- Cânticos: Venho Senhor  (tom A, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos - dinâmica suave]
[A]Venho Senhor minha vida oferec[E/G#]er,        [F#m]
[D]Como oferta de amor[A/C#] e sacrifício[Bm7],       [E]   [E7]
[A]Quero a minha vida  a[E/G#] ti entr[F#m]egar
[D]Como oferta viva em[Esus] teu altar       [A]           [E]

[A]Venho Senhor minha vida oferec[E/G#]er,        [F#m]
[D]Como oferta de amor[A/C#] e sacrifício[Bm7],       [E]   [E7]
[A]Quero a minha vida  a[E/G#] ti entr[F#m]egar
[D]Como oferta viva em[Esus] teu altar        [A]        [G/A]

[Todos os instrumentos - dinâmica forte]
[D]Pois pr[E/D]a te ado[C#m]rar, [F#m]
[D]foi qu[E]e eu nas[F#m]ci,
[C#m]Cumpra em mim,
O te[D]u querer,
[Bm7]Faça o que [Esus]está em teu coração [Asus]
[D]E que a cada dia eu [E/D]queira [C#m]mais e mais      [F#m]
[Bm]Esta[C#m]r ao[D]  te[E]u lado, Senho[A]r     [Esus]

[Todos os instrumentos - dinâmica média]
[A]Venho Senhor minha vida oferec[E/G#]er,        [F#m]
[D]Como oferta de amor[A/C#] e sacrifício[Bm7],       [E]   [E7]
[A]Quero a minha vida  a[E/G#] ti entr[F#m]egar
[D]Como oferta viva em[Esus] teu altar       [A]           [G/A]

[Todos os instrumentos - dinâmica forte]
[D]Pois pr[E/D]a te ado[C#m]rar, [F#m]
[D]foi qu[E]e eu nas[F#m]ci,
[C#m]Cumpra em mim,
O te[D]u querer,
[Bm7]Faça o que [Esus]está em teu coração [Asus]
[D]E que a cada dia eu [E/D]queira [C#m]mais e mais      [F#m]
[Bm]Esta[C#m]r ao[D]  te[E]u lado, Senho[A]r      [G/A]

[Somente teclado e violão]
[D]Pois pr[E/D]a te ado[C#m]rar, [F#m]
[D]foi qu[E]e eu nas[F#m]ci,

[Todos os instrumentos - dinâmica forte]
[C#m]Cumpra em mim,
O te[D]u querer,
[Bm7]Faça o que [Esus]está em teu coração [Asus]
[D]E que a cada dia eu [E/D]queira [C#m]mais e mais      [F#m]
[Bm]Esta[C#m]r ao[D]  te[E]u lado, Senho[A]r       [E/G#]      [F#m]
[Bm]Esta[C#m]r ao[D]  te[E]u lado, Senho[A]r       [E/G#]      [F#m]
[Bm]Esta[C#m]r ao[D]  te[E]u lado, Senho[A]r$c$, tom = 'A', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Venho Senhor';
-- Cânticos: Ventos de avivamento  (tom A, confiança alta)
update louvor.musicas set cifra = $c$[Todos os instrumentos – dinâmica suave]
O me[A9]u coração tem anseio de ver tu[E/G#]a glória,            [F#m7]
Enchen[D9]do a terra,
Como as águ[A/C#]as cobrem o mar          [G9]     [E]    [Fdim]
De ve[F#m7]r se cumprindo na igreja     [C#m7]
A prom[D7]essa quê diz:
Aq[Bm7]uele que crê, obras ainda ma[Bm7/A]iores fará.           [D/E]
O muit[A9]o que nós temos visto       [E/G#]
Não passam de gotas,     [F#m7]
Dian[D9]te daquilo que podes e [Bm7]queres fazer               [E4]    [E]

[Todos os instrumentos – dinâmica forte]
Oh, faz   cho - ver Senho[D9]r,  [E]  [F#m7]
[A9]Águas que reguem a terra        [E/G#]
E [Fdim]façam brotar a se[F#m7]mente
Dos frut[D]os de um avivamento       [E4]    [E]
Oh, faz   cho - ver Senhor[D9],   [E]  [F#m7]
Aten[A9]de teu povo que clama        [E/G#]
Que anseia [Fdim]por ver o teu braço       [F#m7]
Agin[Bm7]do com poder e graça em nossa [E4]nação.    [E]                [A9]     [F]   [E]

[Todos os instrumentos – dinâmica suave]
O me[A9]u coração tem anseio de ver tu[E/G#]a glória,            [F#m7]
Enchen[D9]do a terra,
Como as águ[A/C#]as cobrem o mar          [G9]     [E]    [Fdim]

De ve[F#m7]r se cumprindo na igreja     [C#m7]
A prom[D7]essa quê diz:
Aq[Bm7]uele que crê, obras ainda ma[Bm7/A]iores fará.           [D/E]
O muit[A9]o que nós temos visto       [E/G#]
Não passam de gotas,     [F#m7]
Dian[D9]te daquilo que podes e [Bm7]queres fazer               [E4]    [E]

[Todos os instrumentos – dinâmica forte]
Oh, faz   cho - ver Senho[D9]r,  [E]  [F#m7]
[A9]Águas que reguem a terra        [E/G#]
E [Fdim]façam brotar a se[F#m7]mente
Dos frut[D]os de um avivamento       [E4]    [E]
Oh, faz   cho - ver Senhor[D9],   [E]  [F#m7]
Aten[A9]de teu povo que clama        [E/G#]
Que anseia [Fdim]por ver o teu braço       [F#m7]
Agin[Bm7]do com poder e graça em nossa [E4]nação.    [E]                [A9]

Oh, faz   cho - ver Senho[D9]r,  [E]  [F#m7]
[A9]Águas que reguem a terra        [E/G#]
E [Fdim]façam brotar a se[F#m7]mente
Dos frut[D]os de um avivamento       [E4]    [E]
Oh, faz   cho - ver Senhor[D9],   [E]  [F#m7]
Aten[A9]de teu povo que clama        [E/G#]
Que anseia [Fdim]por ver o teu braço       [F#m7]
Agin[Bm7]do com poder e graça em nossa[A/C#] nação.                   [D9]        [A/C#]
Agin[Bm7]do com poder e graça em nossa[A/C#] nação.                   [D9]        [A/C#]
Agin[Bm7]do com poder e graça em nossa [E4]nação.    [E]                [A9]$c$, tom = 'A', tom_revisar = false where categoria = 'Cânticos' and titulo = 'Ventos de avivamento';
-- Cânticos: Vivo Em Nós  (tom Em, confiança baixa)
update louvor.musicas set cifra = $c$[Todos os instrumentos - dinâmica média]
[Intro]
[C]   [G]   [Em7]   [C]

[G]    Teu grande amor, Todos vão cantar                     [Em7]
Todos vão cantar,         [D]
[G]     Vieste aqui, esperança dar, Forças renova[Em7]r                         [D]

Só Tu, Senhor, És O [C]cami  nho           [Em7]     [D]
Só Tu, Senhor, És O [C]cami  nho        [Em7]      [D]

Tu és[C] Jesus, [G]o Salvado[Em7]r      [D]
És Rei,[C] Senhor, És [G]Venced or [Em7]        [D]
Teu nome [G]vamos exa[C]l  tar     [Em7]     [D]
[G]Cristo, Crist[C]o, Vivo [Em7]em nós        [D]

  [C]   [G]   [Em7]   [C]

[G]   Brilhas mais que o Sol, Glorioso És, Glorioso És       [Em7]                   [D]
[G]Senhor e Rei, Tudo vem de Ti, És nova vida em[Em7] mim                              [D]

Em tudo És exal[C]ta   do   [Em7]    [D]
Em tudo És exalta[C]    do  [Em7]     [D]

Tu és[C] Jesus, [G]o Salvado[Em7]r      [D]
És Rei,[C] Senhor, És [G]Venced or [Em7]        [D]
Teu nome [G]vamos exa[C]l  tar     [Em7]     [D]
[G]Cristo, Crist[C]o, Vivo [Em7]em nós        [D]

  [C]   [G]   [Em7]   [D/F#]

Viest[C]e o inimigo pisar         [G]
E nos livra[Em7]r, e nos livrar      [D]
O Amor [C]venceu a morte na cruz                      [G]
És Vencedor, és [Em7]Vencedor!  [D]

[Somente violão]
Tu és[C] Jesus, [G]o Salvado[Em7]r      [D]
És Rei,[C] Senhor, És [G]Venced or [Em7]        [D]
Teu nome [G]vamos exa[C]l  tar     [Em7]     [D]
[G]Cristo, Crist[C]o, Vivo [Em7]em nós        [D]

[Todos os instrumentos - dinâmica forte]
Tu és[C] Jesus, [G]o Salvado[Em7]r      [D]
És Rei,[C] Senhor, És [G]Venced or [Em7]        [D]
Teu nome [G]vamos exa[C]l  tar     [Em7]     [D]
[G]Cristo, Crist[C]o, Vivo [Em7]em nós        [D]
Cr[G]isto, Cristo  [C]
[Em7]Vivo em  nós   [D]     [C]     [G]   [Em]    [D]    [C]$c$, tom = 'Em', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Vivo Em Nós';
-- Cânticos: Vou seguir com fé  (tom G, confiança média)
update louvor.musicas set cifra = $c$[Todos os instrumentos - dinâmica forte]
[Intro]
[D#7+]   [Dm]   [G7+]   [D#7+]   [Dm]   [Bb7+]  [C7+] [D#7+]  [Dm7]   [G7+]   [D#7+]   [Dm7]   [C/D]

O meu Deus é[G7+] maior que os meus problemas                 [Bm7]
Eu não temere[C7+]i, com  Jesu[C/D]s eu vou além
Ain[G7+]da que a figueira não floresça, e não [Bm7]haja frutos na videira         [C7+]
[C/D]Eu  não temerei, não, não[B/D#]     [Em7]

Em7                                                    D/E                                     pois sei que para além das nuvens,
o sol não de[C/E]ixou de brilhar
Só porque a terra escureceu,oh! oh! oh!!       [G]      [G]    [D/F#]     [Em7]
A minha vida[D/E] está em Deus
     eu sei que tudo posso em Deus,                      [C/E]
É [C/D]ele quem me fortalece

[G7+]      Eu vou se[Bm7]guir com fé, com meu Deus eu vou         [C7+]
Para a rocha[C/D] mais alta que eu
[G7+]      Eu sei prá ond[Bm7]e vou, como águia vou    [C7+]
Nas alturas[C/D] sou filho de Deus
[→ Intro]

O meu Deus [G7+]sabe tudo que eu preciso, prá sentir a paz[Bm7]             [C7+]
[C/D]Dentro do meu coração
Ai[G7+]nda que a lua adormeça, e não[Bm7] haja o brilho das estrel[C7+]as
[C/D]Eu  não temerei, não, não[B/D#]     [Em7]

[Em7]  pois sei que para além das nuvens,                      [D/E]
O sol não deixou de brilhar          [C/E]

  só porque a terra escureceu,oh! oh! oh!!      [G]      [G]    [D/F#]     [Em7]

A minha vida está em Deus
[D/E]     eu sei que tudo posso em Deus,          [C/E]
É [C/D]ele quem me fortalece

[G7+]eu vou seguir[Bm7] com fé, com meu Deus eu vou  [C7+]
Para a rocha[C/D] mais alta que eu
[G7+]eu sei prá ond[Bm7]e vou, como águia vou [C7+]
Nas alturas[C/D] sou filho de Deus
[G7+]eu vou seguir[Bm7] com fé, com meu Deus eu vou  [C7+]
Para a rocha[C/D] mais alta que eu
[G7+]eu sei prá ond[Bm7]e vou, como águia vou [C7+]
Nas alturas[C/D] sou filho de Deus
[→ Passagem]

[Passagem]
[D#7+] [Dm] [G7+]  [D#7+] [Dm] [Bb7+] [C7+] [D#7+] [Dm7] [G7+] [D#7+] [Dm7] [C/D]   [D/E]

[A7+]Eu vou segu[C#m7]ir com fé, com meu Deus eu vou [D7+]
Para a rocha[D/E] mais alta que eu
[A7+]eu sei prá ond[C#m7]e vou, como águia vo[D7+]u
Nas altur[D/E]as sou filho de Deus

[A7+]Eu vou segu[C#m7]ir com fé, com meu Deus eu vou [D7+]
Para a rocha[D/E] mais alta que eu
[A7+]eu sei prá ond[C#m7]e vou, como águia vo[D7+]u
Nas altur[D/E]as sou filho de Deus
[A7+]     Nas alt[D/E]uras sou filho de Deus
[A7+]   Nas altu[D/E]ras sou filho de Deus               [F7+]    [G9]   [A7+]$c$, tom = 'G', tom_revisar = true where categoria = 'Cânticos' and titulo = 'Vou seguir com fé';
