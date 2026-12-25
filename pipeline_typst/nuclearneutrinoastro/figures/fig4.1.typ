// 图 4.1　A. M. Mathai 1982 年 9 月 2 日自麦吉尔大学致 Haubold 的信
// 手写 Typst/CeTZ 矢量重绘：打字机字体书信 + 麦吉尔大学校徽/信头 + 手写签名与箭头。
#set page(width: 15cm, height: 18.93cm, margin: 0pt, fill: white)
#set text(font: ("Courier New", "Noto Serif SC"), size: 6.9pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#111111")
// 信纸底板与校徽（CeTZ）
#place(top + left, context canvas({
  draw.rect((0cm, 0cm), (15cm, 18.93cm), fill: white, stroke: none)
  // 盾形校徽
  let sh(x, y) = (x, y)
  let pts = ((0.52, 18.35), (1.18, 18.35), (1.18, 17.88), (1.12, 17.73), (0.96, 17.66), (0.86, 17.66), (0.70, 17.71), (0.60, 17.82), (0.52, 18.02))
  let poly = ()
  for p in pts { poly.push((p.at(0), p.at(1))) }
  // 白色盾底 + 黑边
  for i in range(poly.len()) {
    draw.line(poly.at(i), poly.at(calc.rem(i + 1, poly.len())), stroke: 0.9pt + ink)
  }
  // 盾内三只黑鸟（简化剪影）
  for k in range(3) {
    let cx = 0.72 + k * 0.18
    let cy = 18.08 - k * 0.08
    draw.line((cx - 0.07, cy), (cx + 0.07, cy), stroke: 1.4pt + ink)
    draw.line((cx, cy - 0.04), (cx + 0.03, cy + 0.07), stroke: 1.2pt + ink)
  }
  // 盾顶三个小王冠
  for k in range(3) {
    let cx = 0.68 + k * 0.16
    draw.rect((cx - 0.04, 18.44), (cx + 0.04, 18.49), stroke: 0.7pt + ink, fill: white)
  }
}))

// 信头文字
#place(dx: 3.45cm, dy: 0.10cm, text(font: ("Arial", "Noto Sans SC"), size: 17pt, weight: "bold", fill: ink)[McGill])
#place(dx: 3.45cm, dy: 0.73cm, text(font: ("Arial", "Noto Sans SC"), size: 17pt, fill: ink)[University])
#place(dx: 1.25cm, dy: 1.62cm, text(size: 7.2pt)[Department of Mathematics])
#place(dx: 1.25cm, dy: 2.02cm, text(size: 7.2pt)[Burnside Hall])
#place(dx: 10.45cm, dy: 0.46cm, block(width: 4.2cm)[Montreal \ 2 September 1982])

// 收信人地址（打字机字体）
#place(dx: 1.22cm, dy: 2.82cm, block(width: 12cm, par(leading: 0.32em, justify: false)[
  Dr. H.J. Haubold \
  Zentralinstitut für Astrophysik \
  Akademie der Wissenschaften der DDR \
  DDR- 1500 Potsdam, Telegrafenberg \
  German Democratic Republic
]))

// 称呼
#place(dx: 1.22cm, dy: 6.22cm, text(size: 7.4pt)[Dear Dr. Haubold,])

// 正文（按原信逐行排版，保留缩进）
#place(dx: 1.22cm, dy: 6.90cm, block(width: 14.05cm)[
#set par(leading: 0.30em, justify: false, first-line-indent: 0pt)
#h(0.9em) Thanks for your letter dated 14 August 1982 which reached me \
here just now. I am enclosing two copies of the corrected bibliography \
of our book.

#h(0.9em) I do not have ready references for integrals involving functions \
of the type $G_(p,q)^(0,p)$ . One way of talking this type of integral is to \
replace the G-function by its Mellin - Barnes representation and then \
interchange the integral. The conditions are to be checked. In our \
book we did not work out the conditions in detail. Luke :The Special \
Functions and Their Approximations:, (Academic Press) Vol.I & II  have \
lots of conditions worked out in detail.

#h(0.9em) Another way of tackling is to expand the gammas in the G-function \
by using any one of the asymptotic expansions and then integrate term \
by term which will also yield computable series representation for the \
integral.

#h(0.9em) The postal address of our university has changed. Please use \
the address given below for fast delivery of mail coming to our \
university.

#h(0.9em) If you would like to visit our university and spend a few days \
here then I can arrange some funds to meet part of your expenses. If \
you are interested please let me know about the items that you will \
need such as letters etc from me.
]))

// 结尾与签名
#place(dx: 8.55cm, dy: 14.02cm, block(width: 6cm)[
#set par(leading: 0.4em, justify: false, first-line-indent: 0pt)
  With best wishes \
  #h(1.1em) yours sincerely \
  #h(1.4em) #text(font: ("Segoe Script", "Lucida Handwriting", "Times New Roman"), size: 9pt)[A. M. Mathai] \
  #h(1.15em) Dr. A.M. Mathai \
  #h(1.15em) Professor
]))

// 左下角箭头与页脚地址
#place(top + left, context canvas({
  draw.rect((0cm, 0cm), (15cm, 18.93cm), fill: none, stroke: none)
  draw.line((8.95cm, 2.38cm), (8.45cm, 1.58cm), stroke: 1pt + ink)
  draw.line((8.45cm, 1.58cm), (8.62cm, 1.69cm), stroke: 1pt + ink)
  draw.line((8.45cm, 1.58cm), (8.60cm, 1.79cm), stroke: 1pt + ink)
}))
#place(dx: 1.30cm, dy: 18.42cm, text(size: 6.8pt)[Postal address:  805 Sherbrooke Street West, Montreal, PQ, Canada  H3A 2K6])
