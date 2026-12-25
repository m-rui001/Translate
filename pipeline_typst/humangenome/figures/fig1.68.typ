// 图 1.68 —— CpG 甲基化：胞嘧啶甲基化生成 5-甲基胞嘧啶，易脱氨基为胸腺嘧啶
// 原图 3668×1564；分子结构用 typed-smiles 绘制
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz
#import "_kit.typ": kit, ink, st
#let W = 3668
#let H = 1564
#let wcm = 14.0
#let bp = 128
#let u = wcm / W
#let P(x, y) = (x / bp, -y / bp)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt)
#context canvas(length: bp * u * 1cm, {
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let red = rgb("#d9382b")
  let green = rgb("#2f9b4a")
  let tx(x, y, t, size: 8pt, fill: ink, weight: "regular", anchor: "center") = draw.content(P(x, y), anchor: anchor, text(size: size, fill: fill, weight: weight, t))
  // 左侧双链 DNA
  draw.line(P(60, 430), P(1230, 430), stroke: st(rgb("#2b34c9"), 4pt))
  draw.line(P(60, 510), P(1230, 510), stroke: st(rgb("#2b34c9"), 4pt))
  tx(120, 330, "5′", size: 9pt, fill: rgb("#2b34c9"))
  tx(1180, 330, "3′", size: 9pt, fill: rgb("#2b34c9"))
  tx(120, 610, "3′", size: 9pt, fill: rgb("#2b34c9"))
  tx(1180, 610, "5′", size: 9pt, fill: rgb("#2b34c9"))
  let s1 = "ACGTCCGACGTAGCTAGCTAGCTCGATCGATCGATCGATCGATCGATCGATCGATCG"
  let s2 = "TGCAGGCTGCATCGATCGATCGAGCTAGCTAGCTAGCTAGCTAGCTAGCTAGCTAGC"
  let letters(x, y, s, size: 5.4pt) = {
    for (i, ch) in s.codepoints().enumerate() {
      draw.content(P(x + i * 17.5, y), text(size: size, fill: rgb("#2b34c9"), ch))
    }
  }
  letters(80, 405, s1, size: 5.4pt)
  letters(80, 545, s2, size: 5.4pt)
  // CpG 位点与甲基化标记
  for i in range(0, 60, step: 6) {
    let x = 80 + i * 17.5
    if calc.rem(i, 12) == 0 {
      // me 圆点
      draw.circle(P(x + 15, 350), radius: 12 * u / bp, fill: white, stroke: st(red, 1.2pt))
      tx(x + 15, 352, "me", size: 6pt, fill: red)
    }
  }
  // 右侧分子 A/B/C
  smiles-cetz("Nc1cc[nH]c(=O)n1", origin: P(1670, 800), color: false, font-size: 13pt, bond-stroke: 1.8pt)
  smiles-cetz("NC1=NC(=O)NC=C1C", origin: P(2420, 800), color: false, font-size: 13pt, bond-stroke: 1.8pt)
  smiles-cetz("Cc1c[nH]c(=O)[nH]c1=O", origin: P(3200, 800), color: false, font-size: 13pt, bond-stroke: 1.8pt)
  tx(1670, 280, "A. 胞嘧啶", size: 11pt, fill: rgb("#222222"), weight: "bold")
  tx(2420, 280, "B. 5-甲基", size: 11pt, fill: rgb("#222222"), weight: "bold")
  tx(2420, 400, "胞嘧啶", size: 11pt, fill: rgb("#222222"), weight: "bold")
  tx(3200, 280, "C. 胸腺嘧啶", size: 11pt, fill: rgb("#222222"), weight: "bold")
  // 甲基标注（红色）
  tx(2210, 600, "CH₃", size: 11pt, fill: red)
  tx(2950, 600, "CH₃", size: 11pt, fill: red)
  tx(3300, 470, "O", size: 12pt, fill: red)
  // 反应箭头与标注
  draw.line(P(1930, 800), P(2210, 800), stroke: st(rgb("#222222"), 2.4pt), mark: (end: "stealth", scale: 0.7, fill: rgb("#222222")))
  tx(2070, 1040, "甲基化", size: 9pt, fill: red)
  draw.line(P(2680, 800), P(2960, 800), stroke: st(rgb("#222222"), 2.4pt), mark: (end: "stealth", scale: 0.7, fill: rgb("#222222")))
  tx(2820, 1040, "脱氨基", size: 9pt, fill: red)
  // 底部说明文字
  tx(720, 1180, "甲基化的 CpG 是 C→T 突变的易发位点。", size: 10pt, fill: rgb("#333333"))
})
