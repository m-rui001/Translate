// 图 4.1：哺乳动物/有袋类/单孔类 X 与 Y 染色体及 Xist/RSX 长非编码 RNA
#set page(width: 13cm, height: (13 * 970 / 1405) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1405
#let H = 970
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#222222")

// 染色体竖条：x 为左边缘，宽 28，y 从 110 到 450
#let chrom(x, ytop: 110, ybot: 450, band: true) = {
  draw.rect(P(x, ytop), P(x + 28, ybot), radius: 8 * u, fill: white, stroke: 2.2pt + ink)
  if band {
    draw.rect(P(x - 1, 146), P(x + 29, 164), fill: ink, stroke: 1.8pt + ink)
  }
}

// 下游斜箭头（平行四边形+三角头）
#let diag-arrow(x1, x2, ytop, tipx, tipy, fill-col) = {
  draw.line(
    P(x1, ytop), P(x2, ytop), P(tipx, tipy), P(x1 + 45, tipy - 35), P((x1 + x2) / 2 - 25, ytop + 78),
    close: true, fill: fill-col, stroke: 1.8pt + ink,
  )
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部：常染色体对与 X/Y 对 =================
  draw.content(P(120, 52), text(size: 8pt)[常染色体\ 对], anchor: "center")

  chrom(52)
  chrom(112)
  // X/Y 各列
  let cols = ((343, 407), (638, 702), (934, 998), (1230, 1294))
  let yblack = (215, 305, 390, 425)
  for i in range(4) {
    let (xcol, ycol) = cols.at(i)
    draw.content(P(xcol + 14, 55), text(size: 8.5pt, "X"), anchor: "center")
    draw.content(P(ycol + 14, 55), text(size: 8.5pt, "Y"), anchor: "center")
    chrom(xcol)
    // Y 染色体：外框 + 黑色填充（长度递增）+ Sry 白色带
    draw.rect(P(ycol, 110), P(ycol + 28, 450), radius: 8 * u, fill: white, stroke: 2.2pt + ink)
    draw.rect(P(ycol + 1, 111), P(ycol + 27, yblack.at(i)), fill: ink, stroke: none)
    draw.rect(P(ycol, 111), P(ycol + 28, 450), radius: 8 * u, fill: none, stroke: 2.2pt + ink)
    draw.rect(P(ycol - 1, 148), P(ycol + 29, 164), fill: white, stroke: 1.8pt + ink)
    draw.content(P(ycol + 42, 150), text(size: 8pt, style: "italic", "Sry"), anchor: "west")
  }

  // ================= Xist 长条带（渐变） =================
  // 左侧浅棕→右侧红色渐变
  draw.line(P(0, 500), P(1360, 500), P(1396, 529), P(1360, 558), P(0, 558), close: true,
    fill: gradient.linear(rgb("#efe6d6"), rgb("#e8b09a"), rgb("#e02820"), angle: 0deg),
    stroke: 2.4pt + ink)
  draw.content(P(1010, 530), text(size: 10pt, weight: "bold", style: "italic", fill: white, "Xist"), anchor: "center")
  draw.content(P(1265, 595), text(size: 8.5pt, fill: rgb("#c02020"), "灵长类"), anchor: "center")

  // ================= 三个分支箭头 =================
  diag-arrow(160, 242, 558, 378, 748, gradient.linear(rgb("#e8dcc4"), rgb("#c8b090"), angle: 90deg))
  draw.content(P(110, 660), text(size: 9pt, rotate(-55deg, reflow: true)[XXXXX\ YYYYY\ 系统]), anchor: "center")

  diag-arrow(556, 640, 558, 790, 750, gradient.linear(rgb("#8ab48a"), rgb("#2e7a2e"), angle: 90deg))
  draw.content(P(692, 640), text(size: 9.5pt, weight: "bold", fill: white, rotate(-48deg, reflow: true)[RSX]), anchor: "center")

  diag-arrow(1012, 1098, 558, 1240, 748, gradient.linear(rgb("#f2c0b0"), rgb("#d83020"), angle: 90deg))

  // ================= 下方三列物种文字 =================
  let tan-t = rgb("#6a6055")
  let grn-t = rgb("#1e7a2e")
  let red-t = rgb("#c02020")
  for (i, s) in ("单孔目", "原兽亚纲").enumerate() {
    draw.content(P(370, 775 + i * 34), text(size: 9pt, fill: tan-t, s), anchor: "center")
  }
  for (i, s) in ("鸭嘴兽", "针鼹").enumerate() {
    draw.content(P(370, 888 + i * 34), text(size: 9pt, fill: tan-t, s), anchor: "center")
  }
  for (i, s) in ("有袋类", "后兽亚纲").enumerate() {
    draw.content(P(765, 775 + i * 34), text(size: 9pt, fill: grn-t, s), anchor: "center")
  }
  for (i, s) in ("袋鼠", "沙袋鼠").enumerate() {
    draw.content(P(765, 888 + i * 34), text(size: 9pt, fill: grn-t, s), anchor: "center")
  }
  for (i, s) in ("胎盘哺乳动物", "真兽亚纲").enumerate() {
    draw.content(P(1220, 775 + i * 34), text(size: 9pt, fill: red-t, s), anchor: "center")
  }
  for (i, s) in ("小鼠", "大象").enumerate() {
    draw.content(P(1220, 888 + i * 34), text(size: 9pt, fill: red-t, s), anchor: "center")
  }
})
