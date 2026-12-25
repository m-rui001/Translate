// 图 8.3：DNMT3A 野生型与敲除 HSC 中自我更新/分化基因表达的平衡模型
#set page(width: 13cm, height: (13 * 895 / 1510) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1510
#let H = 895
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")

// 秤盘：彩色标签面板 + 黑色半圆碗 + 吊线
#let pan(kx, ky, cx, cy, fill-col, label) = {
  // 吊线
  draw.line(P(kx, ky), P(cx - 82, cy - 55), stroke: 1.8pt + ink)
  draw.line(P(kx, ky), P(cx + 82, cy - 55), stroke: 1.8pt + ink)
  // 标签面板（仅上边圆角）
  draw.rect(P(cx - 82, cy - 58), P(cx + 82, cy), radius: 8 * u, fill: fill-col, stroke: 1.4pt + rgb("#888888"))
  draw.content(P(cx, cy - 30), text(size: 8.5pt, label), anchor: "center")
  // 黑色碗（下半椭圆）
  let pts = ()
  for i in range(31) {
    let a = 3.14159 * i / 30
    pts.push(P(cx - 84 * calc.cos(a), cy + 34 * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: ink, stroke: none)
}

// 黑色柱子与底座
#let pillar(cx, ytop, ybot) = {
  draw.line(P(cx - 7, ytop), P(cx + 7, ytop), P(cx + 30, ybot), P(cx - 30, ybot), close: true, fill: ink, stroke: none)
  draw.circle(P(cx, ybot), radius: (125 * u, 25 * u), fill: ink, stroke: none)
}

// 小圆顶钮
#let knob(x, y) = {
  draw.circle(P(x, y), radius: 9 * u, fill: ink, stroke: none)
}

// 杆上支点圆
#let pivot(x, y) = {
  draw.circle(P(x, y), radius: 20 * u, fill: ink, stroke: none)
}

// 棒棒糖
#let lolli(x, ybase, filled) = {
  draw.line(P(x, ybase), P(x, ybase - 48), stroke: 2.4pt + ink)
  draw.circle(P(x, ybase - 48), radius: 12 * u, fill: if filled { ink } else { white }, stroke: 2.4pt + ink)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：HSC - DNMT3A-wt =================
  draw.content(P(430, 38), text(size: 9.1pt, "HSC–DNMT3A 野生型"), anchor: "center")
  pillar(430, 168, 620)
  // 水平秤杆（中间粗两端细）
  draw.line(P(205, 160), P(660, 160), stroke: 8pt + ink)
  knob(205, 160)
  knob(660, 160)
  pivot(430, 148)
  // 秤盘
  pan(205, 160, 205, 370, rgb("#dce8f8"), "自我更新")
  pan(660, 160, 650, 370, rgb("#f7dcb0"), "分化")
  // 下方基因座（DNMT3A-wt：3 个位点，中间 1 个甲基化）
  draw.line(P(315, 730), P(670, 730), stroke: 2.4pt + ink)
  lolli(350, 730, true)
  lolli(460, 730, false)
  lolli(548, 730, false)
  // 橙色 T 形（阻遏）
  draw.line(P(405, 668), P(405, 730), stroke: 4pt + rgb("#e8902a"))
  draw.line(P(385, 668), P(425, 668), stroke: 4pt + rgb("#e8902a"))

  // ================= 右：HSC - DNMT3A-KO =================
  draw.content(P(1150, 38), text(size: 9.1pt, "HSC–DNMT3A 敲除"), anchor: "center")
  pillar(1180, 168, 620)
  // 倾斜秤杆（左低右高）
  draw.line(P(980, 295), P(1400, 55), stroke: 8pt + ink)
  knob(980, 295)
  knob(1400, 55)
  pivot(1180, 148)
  // 秤盘
  pan(980, 295, 980, 545, rgb("#dce8f8"), "自我更新")
  pan(1400, 55, 1400, 295, rgb("#f7dcb0"), "分化")
  // 下方基因座（DNMT3A-KO：全部未甲基化 + 转录箭头）
  draw.line(P(1045, 730), P(1400, 730), stroke: 2.4pt + ink)
  lolli(1080, 730, false)
  lolli(1100, 730, false)
  lolli(1180, 730, false)
  // 黑色启动子箭头（激活）
  draw.line(P(1140, 730), P(1140, 690), P(1235, 690), stroke: (paint: ink, thickness: 3pt), mark: (end: "stealth", scale: 1.2, fill: ink))

  // 底部说明
  draw.content(P(760, 852), text(size: 9.1pt, "自我更新基因与分化基因的负调控因子"), anchor: "center")
})
