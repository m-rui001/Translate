// =====================================================================
// 图 3.33 —— 干细胞中端粒酶介导的端粒维持与不对称分裂
// 原图：pipeline_typst/radiobiology/figures/fig_3.33.png（1248×631 px）
// 上部：端粒缩短的染色体（左上）与端粒较短的染色体（右上）；
// 中央：干细胞（Stem cell）与端粒酶（Telomerase）；
// 下部：不对称分裂（保留端粒模板）与分化（端粒缩短）两条路径。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1248
#set page(width: W * 1cm, height: 631 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-blue = rgb(35, 105, 160)
#let c-orange = rgb(240, 160, 40)
#let c-red = rgb(190, 40, 40)
#let c-green = rgb(80, 150, 70)
#let c-pink = rgb(245, 215, 225)

// 染色体：两条蓝色染色单体 + 橙色端粒帽
#let chrom(cx, cy, cap: c-orange, caplen: 26) = {
  draw.line(P(cx - 22, cy - 70), P(cx - 6, cy - 10), P(cx + 26, cy + 70), stroke: 11pt + c-blue, line-cap: "round")
  draw.line(P(cx + 22, cy - 70), P(cx + 6, cy - 10), P(cx - 26, cy + 70), stroke: 11pt + c-blue, line-cap: "round")
  draw.circle(P(cx, cy), radius: 12 * u, fill: rgb(120, 175, 210), stroke: none)
  draw.circle(P(cx - 13, cy), radius: 10 * u, fill: rgb(70, 140, 185), stroke: none)
  draw.circle(P(cx + 13, cy), radius: 10 * u, fill: rgb(70, 140, 185), stroke: none)
  for (ex, ey, dir) in ((cx - 22, cy - 70, -1), (cx + 22, cy - 70, -1), (cx + 26, cy + 70, 1), (cx - 26, cy + 70, 1)) {
    draw.rect(P(ex - 8, ey - caplen * 0.4), P(ex + 8, ey + caplen * 0.4), fill: cap, stroke: none, radius: 3pt)
  }
}
// 水平 DNA 链（波浪线）
#let strand(x0, x1, y, col, amp: 8, wl: 26, thick: 2.2pt) = {
  let pts = ()
  for i in range(101) {
    let t = i / 100
    let x = x0 + (x1 - x0) * t
    pts.push(P(x, y + amp * calc.sin(360deg * (x - x0) / wl)))
  }
  draw.line(..pts, stroke: thick + col)
}

#context canvas({
  draw.rect(P(0, 0), P(1248, 631), fill: white, stroke: none)

  // ================= 上部两侧染色体 =================
  chrom(250, 175, caplen: 30)
  chrom(1000, 160, caplen: 12)
  // 端粒缩短示意文字与引线
  draw.content(P(505, 35), text(size: 12pt)[端粒缩短], anchor: "center")
  draw.line(P(430, 45), P(330, 75), stroke: 1.5pt + black)
  draw.line(P(330, 75), P(342, 68), stroke: 1.5pt + black)
  draw.line(P(330, 75), P(340, 84), stroke: 1.5pt + black)

  // ================= 中央：干细胞 + 端粒酶 =================
  draw.circle(P(560, 190), radius: 92 * u, fill: c-pink, stroke: rgb(220, 180, 200) + 0.8pt)
  draw.content(P(560, 190), text(size: 12pt)[干细胞], anchor: "center")
  // 端粒酶（橙色粗箭头向左）
  draw.content(P(560, 238), text(size: 10pt)[端粒酶], anchor: "center")
  draw.line(P(690, 275), P(500, 275), stroke: 9pt + c-orange, line-cap: "round")
  draw.line(P(500, 275), P(528, 258), stroke: 9pt + c-orange, line-cap: "round")
  draw.line(P(500, 275), P(528, 292), stroke: 9pt + c-orange, line-cap: "round")

  // ================= 左下：不对称分裂（保留长端粒） =================
  // 模板链（绿色）与粉色互补区
  strand(110, 470, 320, c-green, amp: 0, thick: 4pt)
  draw.rect(P(180, 290), P(405, 332), fill: c-pink, stroke: rgb(220, 170, 190) + 0.5pt, radius: 6pt)
  draw.content(P(292, 311), text(size: 10pt, fill: rgb(200, 70, 100))[AATCCCAATCCC], anchor: "center")
  // 上方红字端粒重复序列
  draw.content(P(160, 270), text(size: 9pt, fill: c-red)[TTAGGGTTAGGGTTAGGGTTAGGGTTAGGGTTAGGGTTAGGGTTAGGGTTAGGG], anchor: "mid-west")
  // 下方红字
  draw.content(P(115, 365), text(size: 9pt, fill: c-red)[TTAGGGTTAGGGTTAGGGTTAGGGTTAGGGTTAGGGTTAGGG], anchor: "mid-west")
  // 不对称分裂文字与蓝色箭头
  draw.content(P(120, 430), text(size: 11pt)[不对称分裂], anchor: "mid-west")
  draw.line(P(150, 445), P(270, 500), stroke: 7pt + rgb(100, 170, 220), line-cap: "round")
  draw.line(P(270, 500), P(245, 494), stroke: 7pt + rgb(100, 170, 220), line-cap: "round")
  draw.line(P(270, 500), P(252, 478), stroke: 7pt + rgb(100, 170, 220), line-cap: "round")

  // ================= 右下：分化（端粒缩短） =================
  draw.content(P(880, 110), text(size: 11pt)[分化], anchor: "center")
  draw.line(P(880, 130), P(880, 180), P(795, 230), stroke: 7pt + c-orange, line-cap: "round")
  draw.line(P(795, 230), P(818, 222), stroke: 7pt + c-orange, line-cap: "round")
  draw.line(P(795, 230), P(814, 244), stroke: 7pt + c-orange, line-cap: "round")
  // 单链端粒 DNA（红色序列）
  let pts = ()
  for i in range(101) {
    let t = i / 100
    let x = 600 + t * 460
    let y = 320 + 16 * calc.sin(360deg * t * 6)
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: 2.2pt + c-red)
  draw.content(P(705, 300), text(size: 9pt, fill: c-red)[TTAGGGTTAGGGTTAGGGTTAGGGTTAGGG], anchor: "mid-west")
  draw.content(P(575, 300), text(size: 10pt)[5'], anchor: "center")
})
