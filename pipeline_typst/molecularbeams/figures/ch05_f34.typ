// 图 5.34：拉比（Rabi）实验室来宾留言簿/签名页（手写德文短文与众多签名）
// 原图 887×784 px；手写体以斜体排版近似，签名按原图列阵排列。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 887
#let H = 784
#let w-cm = 12
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let ink = rgb("#222222")

// 手写风格的文字行
#let hand(txt, x, y, size: 8pt, rot: 0deg) = draw.content(
  P(x, y), text(size: size, font: "Times New Roman", style: "italic", fill: ink, rotate(rot, reflow: true)[#txt])
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#fbfbfa"), stroke: none)

  // ---- 顶部标题与德文短文（手写体近似） ----
  hand("Hans C. Bloch", 505, 34, size: 15pt, rot: -3deg)
  hand("Entstanden anlässlich einer Feier bei", 72, 86, size: 12.5pt, rot: 1deg)
  hand("den Rabi's bei der sie alle an die Achtung", 20, 128, size: 12pt, rot: 1.2deg)
  hand("ihre herrliche Gastfreundschaft danken.", 12, 168, size: 12.5pt, rot: 1deg)
  hand("F. Bloch", 730, 152, size: 14pt, rot: -2deg)
  hand("Und den vielen bei kongenialen", 30, 210, size: 9.5pt, rot: 2deg)
  hand("Mitarbeitern.   Ihre Mitarbeiter.", 95, 250, size: 11pt, rot: 1.5deg)

  // ---- 底部三列签名 ----
  let col1 = (
    ("I. I. Rabi", 40, 355, 13pt),
    ("George E. Uhlenbeck", 42, 410, 12pt),
    ("Felix Bloch", 52, 455, 13pt),
    ("Jerrold Zacharias", 30, 500, 12pt),
    ("Rog. ... (?)", 78, 548, 11pt),
    ("Theodor ...", 68, 590, 11pt),
    ("Walter M. Welch", 62, 635, 11pt),
    ("...", 40, 678, 10pt),
  )
  let col2 = (
    ("H. A. Bethe", 325, 330, 11pt),
    ("J. H. Van Vleck", 360, 378, 12pt),
    ("...", 350, 430, 11pt),
    ("L. J. ...", 360, 472, 10pt),
    ("...", 355, 520, 11pt),
    ("...", 355, 568, 10pt),
    ("E. M. Purcell", 330, 628, 13pt),
  )
  let col3 = (
    ("James R. Lawson", 640, 330, 11pt),
    ("J. R. Lawson", 655, 375, 10pt),
    ("Ruth Purcell", 680, 418, 11pt),
    ("...", 660, 462, 10pt),
    ("...", 640, 505, 10pt),
    ("...", 620, 548, 10pt),
    ("...", 650, 590, 10pt),
    ("...", 630, 632, 10pt),
    ("...", 640, 675, 10pt),
    ("...", 620, 715, 10pt),
  )
  for col in (col1, col2, col3) {
    for (name, x, y, sz) in col {
      hand(name, x, y, size: sz, rot: 0deg)
    }
  }
})
