// 图 4.3　Charles Critchfield 1985 年 5 月 22 日所致书信（两页手稿合并）
// 手写 Typst/CeTZ 矢量重绘：手写体（Segoe Script）逐行摹写，保留公式、删改与署名。
#set page(width: 15cm, height: 38.98cm, margin: 0pt, fill: white)
#set text(font: ("Segoe Script", "Lucida Handwriting", "Times New Roman"), size: 11pt, lang: "en", fill: rgb("#1a1a1a"))
#import "@preview/cetz:0.5.3": canvas, draw

#place(top + left, context canvas({
  draw.rect((0cm, 0cm), (15cm, 38.98cm), fill: white, stroke: none)
}))

// ---------- 第一页 ----------
#place(dx: 0.25cm, dy: 0.25cm, block(width: 14.5cm)[
#set par(leading: 0.48em, justify: false, first-line-indent: 0pt)
#align(right)[May 22, 1985]

#v(0.35cm)
Dear Dr. Haubold:

#h(1.6em) Thank you for your recent letter and for the \
reprints. The preprint for "Fortschritte" has not arrived \
at this time.

#h(1.6em) The only "simple" derivatives I have found for \
bipolar functions are those in eqs (9.9) and (9.10) of my lecture \
notes. In generic terms

#h(2.2em) $(P'_u)^2 = [P'^2_u + (p s k_g + p s k_n)^2] [P'^2_u + (p s k_g - p s k_n)^2]$

where $p, q, r$ is any permutation of $2, 3, n$.

#h(1.6em) I am enclosing copies of page-proofs that I have \
of Gamow's autobiography #underline[My World Line] which Viking \
Press published in 1970. They tell about the early days \
of nuclear astrophysics.

#h(1.6em) In 1938 Bengt Stromgren was at the Carnegie \
Institution of Washington (Department of Terrestrial \
Magnetism) and they and the George Washington University \
devoted their annual conference on theoretical physics to
])

// ---------- 第二页 ----------
#place(dx: 0.25cm, dy: 20.35cm, block(width: 14.5cm)[
#set par(leading: 0.48em, justify: false, first-line-indent: 0pt)
stellar problems. As an authority on nuclear physics \
Bethe was invited to attend although Hans did not \
take astrophysics seriously at that time. Some months \
prior to the meeting I (as graduate student at G.W.U.) had \
suggested that a deuteron could be formed in the collision \
between protons in stars in accordance with the Gamow- \
Teller selection rule for beta-decay. They (Gamow and Teller \
were my supervisors) told me to forget it because von \
Weizsacker had decided that the idea was not worth \
pursuing.

#h(1.6em) During the conference Bethe made that same \
suggestion whereupon Gamow and Teller told him that \
they had discouraged me from working on it. Hans \
then proposed that he and I develop the theory and \
publish together. That we did, independently, he in Cornell \
and I in Washington. A few months later Hans wrote \
to us saying that he thought we should collaborate \
only on the p-p reaction. We could discern that he \
had discovered something although he did not tell us \
what it was. It was the carbon-cycle, of course. Our \
results on the p-p reaction agreed, even to the detail \
that we both forgot the factor two that allows for \
either proton to become a neutron. After publication \
Robert Oppenheimer wrote to Hans reminding him \
that we had ignored the "matrix element of isotopic \
spin". I hope you will find these notes of interest.

#h(1.6em) Currently I am writing up my notes on \
elliptic functions and extending them into transformation \
theory (and perhaps the elliptic modular functions) with \
the thought of possible publication. The theorists at LANL \
have urged me to do that and I enjoy it.

#h(1.6em) With very best regards, \
#h(4.5em) Sincerely yours, \
#h(4.5em) Charles L. Critchfield
])
