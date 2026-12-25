// =====================================================================
// 图 3.44 —— 原癌基因与抑癌基因失调导致肿瘤发生
// 原图：pipeline_typst/radiobiology/figures/fig_3.44.png（934×506 px）
// 左：原癌基因功能 → 突变/表观遗传激活 → 癌基因上调；
// 右：抑癌基因功能 → 突变/表观遗传沉默 → 抑癌基因下调；
// 两条通路最终汇聚为 CANCER（肿瘤）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 934
#set page(width: W * 1cm, height: 506 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-dark = rgb(88, 48, 130)
#let c-mid = rgb(152, 90, 160)
#let c-blue = rgb(35, 105, 170)

// 紫色块（白字居中）
#let block(x0, y0, x1, y1, col, lines, bold_first: false) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: col, stroke: none)
  let n = lines.len()
  let lh = 24
  let ystart = (y0 + y1) / 2 - (n - 1) * lh / 2
  for (i, l) in lines.enumerate() {
    draw.content(P((x0 + x1) / 2, ystart + i * lh),
      text(size: 10.5pt, fill: white, weight: if bold_first and i == 0 { "bold" } else { "regular" })[#l], anchor: "center")
  }
}
// 蓝色粗箭头
#let barrow(x0, y0, x1, y1, w: 13pt) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: w + c-blue)
  let ang = calc.atan2(y1 - y0, x1 - x0)
  for da in (150deg, -150deg) {
    let a = ang + da
    draw.line(P(x1, y1), P(x1 + 24 * calc.cos(a), y1 + 24 * calc.sin(a)), stroke: w + c-blue, line-cap: "round")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(934, 506), fill: white, stroke: none)

  // ================= 左列：原癌基因 =================
  block(12, 10, 430, 52, c-dark, ([原癌基因],), bold_first: true)
  block(12, 62, 430, 172, c-mid, ([主要功能], [激活细胞增殖与], [分化]), bold_first: true)
  barrow(220, 174, 220, 236)
  block(12, 240, 430, 282, c-mid, ([突变或表观遗传激活],))
  barrow(220, 284, 220, 300)
  block(12, 300, 430, 372, c-dark, ([癌基因], [上调]))
  barrow(300, 376, 372, 420)

  // ================= 右列：抑癌基因 =================
  block(502, 10, 918, 52, c-dark, ([抑癌基因],), bold_first: true)
  block(502, 62, 918, 182, c-mid, ([主要功能], [调控细胞增殖，在 DNA 修复], [中起重要作用，并激活], [细胞死亡通路]), bold_first: true)
  barrow(710, 184, 710, 236)
  block(502, 240, 918, 282, c-mid, ([突变或表观遗传沉默],))
  barrow(710, 284, 710, 300)
  block(502, 300, 918, 360, c-dark, ([抑癌基因], [下调]))
  barrow(620, 364, 552, 420)

  // ================= 底部：CANCER =================
  draw.rect(P(343, 404), P(613, 466), fill: c-dark, stroke: none, radius: 4pt)
  draw.content(P(478, 435), text(size: 17pt, fill: white, weight: "bold")[癌症], anchor: "center")
})
