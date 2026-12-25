// 图 4.6　Ralph A. Alpher 1989 年 11 月 27 日致 Haubold 的信（两页原稿合并）
// 手写 Typst/CeTZ 矢量重绘：纯打字机字体书信，保留换行、下划线与手写签名。
#set page(width: 15cm, height: 27.25cm, margin: 0pt, fill: white)
#set text(font: ("Courier New", "Noto Serif SC"), size: 10.2pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#111111")
#place(top + left, context canvas({
  draw.rect((0cm, 0cm), (15cm, 27.25cm), fill: none, stroke: none)
  // 手写签名的花体底线
  draw.line((0.35cm, 2.97cm), (4.05cm, 3.30cm), stroke: 1.1pt + ink)
}))

// ---------- 第一页 ----------
#place(dx: 0.10cm, dy: 0.10cm, block(width: 14.8cm)[
#set par(leading: 0.30em, justify: false, first-line-indent: 0pt)
November 27, 1989

Dr. Hans Joachim Haubold \
United Nations \
United Nations, NY 10017

Dear Dr. Haubold:

This is in response to your letter of November 14, 1989.  I am \
sorry to have been so long in responding but I have been away.

Since you have seen our first chapter in the Gamow memorial \
volume, you are already aware that Gamow made a very simple \
calculation, using the Jeans' criterion, to obtain a value for \
the diameter of a typical galaxy based on fundamental constants. \
Robert Herman and I corrected some minor errors in his \
formulation which we also published in Nature, and which is \
referred to in the memorial volume.

We later attempted to carry the discussion based on the Jeans' \
criterion a bit further in a paper we wrote in 1967, but which we \
never published.  Perhaps it will be of some interest to you, and \
I therefore enclose a copy.

Considerations such as your mass scale formula have been made by \
several investigators, starting, I believe, with Chandrasekhar, \
as early as 1937.  You will find such matters quite adequately \
reviewed in the book #underline[The Anthropic Cosmological Principle] by \
Barrow and Tipler (Oxford University Press 1988 - paperback \
edition).  On page 234 a mass scale formula is given with the \
exponent zeta instead of your exponent (n/Z).  This formula does \
give a typical mass figure for a protogalaxy.

If you have read my paper with Gamow on the fundamental constants \
or my American Scientist article on the subject, you will realize \
that I believe the Dirac LNH is really based on dimensional \
considerations in which he used the age of the universe as a
])

// ---------- 第二页 ----------
#place(dx: 0.10cm, dy: 20.75cm, block(width: 14.8cm)[
#set par(leading: 0.30em, justify: false, first-line-indent: 0pt)
characteristic time.  It follows then that to form dimensionless \
ratios one must have some other dimensional constant also vary \
with the epoch.  We now know that the variation of G with the \
epoch is observationally unacceptable (work of Canuto, Goldberg, \
Shapiro, etc.).  One can use other characteristic times, such as \
the time of decoupling, which is a number unique to a particular \
cosmological model.  This yields Dirac-like ratios, without the \
problem of a dependence of anything on the epoch.

I have no problem in using the results of dimensional analysis in \
the absence of a theory, but feel that one has to be careful not \
to read too much into the results.  For example, over the years \
people seem to have forgotten the origin of the Planck time, so \
that it achieves enormous importance in analyses of the early \
universe.

I do not want to analyze the reprint you sent me in detail, but \
do note with some surprise that you have not used the \
temperature-time relation determined by the dominant radiation \
field, which seems to me to be appropriate for the temperature in \
the expanding universe during the time prior to radiation \
decoupling.  (See the paper by Alpher and Herman in Physics \
Today.)  This will surely affect your result.

Sincerely,
])

#place(dx: 0.55cm, dy: 23.55cm, text(font: ("Segoe Script", "Lucida Handwriting"), size: 14pt)[Ralph A. Alpher])
#place(dx: 0.10cm, dy: 24.55cm, block(width: 13cm)[
#set par(leading: 0.28em, justify: false, first-line-indent: 0pt)
Ralph A. Alpher \
Department of Physics \
Union College \
Schenectady, NY 12308
])
#place(dx: 0.10cm, dy: 26.65cm, text(size: 10.2pt)[CC:Dr. Robert Herman])
