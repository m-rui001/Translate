// 图 8.2：正常与 BWS 患者（KvDMR1 低甲基化 / H19-DMR 高甲基化）的 11p15.5 印记区域
#set page(width: 13cm, height: (13 * 1526 / 1511) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1511
#let H = 1526
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let pink-f = rgb("#e8b0c8")
#let pink-s = rgb("#5a5a8a")
#let blue-f = rgb("#3a6ab0")
#let blue-s = rgb("#8a4a20")
#let red = rgb("#d82020")

// 性别符号（♀ 粉 / ♂ 蓝）
#let sexsym(x, y, female: true) = {
  let col = if female { rgb("#d060a0") } else { rgb("#3a5aa8") }
  draw.circle(P(x, y), radius: 22 * u, stroke: 4.5pt + col, fill: none)
  if female {
    draw.line(P(x, y + 22), P(x, y + 52), stroke: 4.5pt + col)
    draw.line(P(x - 16, y + 36), P(x + 16, y + 36), stroke: 4.5pt + col)
  } else {
    draw.line(P(x + 16, y - 16), P(x + 42, y - 42), stroke: 4.5pt + col)
    draw.line(P(x + 42, y - 42), P(x + 24, y - 42), stroke: 4.5pt + col)
    draw.line(P(x + 42, y - 42), P(x + 42, y - 24), stroke: 4.5pt + col)
  }
}

// 基因盒
#let gene(x1, x2, y, fill-col, stroke-col, label) = {
  draw.rect(P(x1, y - 23), P(x2, y + 23), fill: fill-col, stroke: 2pt + stroke-col)
  draw.content(P((x1 + x2) / 2, y), text(size: 7.9pt, style: "italic", label), anchor: "center")
}

// 小棒棒糖（DMR 甲基化标记，filled 为甲基化）
#let mini(x, y, filled, r: 8) = {
  draw.line(P(x, y), P(x, y + 22), stroke: 2pt + ink)
  draw.circle(P(x, y), radius: r * u, fill: if filled { ink } else { white }, stroke: 2pt + ink)
}

// 红色 T 形（甲基化） — down=true 表示向下
#let rT(x, ycap, ystem) = {
  draw.line(P(x, ycap), P(x, ystem), stroke: 4pt + red)
  draw.line(P(x - 14, ycap), P(x + 14, ycap), stroke: 4pt + red)
}

// 启动子箭头（dir = "left" 或 "right"）
#let prom(x, ybase, ytop, dir) = {
  let x2 = if dir == "right" { x + 55 } else { x - 55 }
  draw.line(P(x, ybase), P(x, ytop), P(x2, ytop), stroke: (paint: ink, thickness: 2.8pt), mark: (end: "stealth", scale: 1.0, fill: ink))
}

// 一行的基因座结构
// cfg: (y, female, kv-filled, red-top: [x...], red-bot: bool, cdkn: bool, kcnq: bool, ot1: bool, igf2: bool, h19: bool, dmr-filled, red-igf2: bool, red-h19: bool)
#let locus(cfg) = {
  let y = cfg.at(0)
  sexsym(205, y, female: cfg.at(1))
  draw.line(P(252, y), P(1455, y), stroke: 2.8pt + ink)
  gene(300, 480, y, pink-f, pink-s, "CDKN1C")
  gene(520, 695, y, pink-f, pink-s, "KCNQ1")
  // KCNQ1OT1（位于 KCNQ1 下方）
  draw.rect(P(565, y + 28), P(695, y + 62), fill: blue-f, stroke: 2pt + blue-s)
  draw.content(P(630, y + 45), text(size: 6.4pt, style: "italic", fill: white, "KCNQ1OT1"), anchor: "center")
  gene(955, 1078, y, blue-f, blue-s, "IGF2")
  gene(1150, 1295, y, pink-f, pink-s, "H19")
  // KvDMR1 棒棒糖与标签
  for k in range(3) {
    mini(575 + k * 20, y - 42, cfg.at(2))
  }
  draw.content(P(598, y - 74), text(size: 6.8pt, style: "italic", "KvDMR1"), anchor: "center")
  // H19-DMR 棒棒糖
  for k in range(3) {
    mini(1178 + k * 19, y - 42, cfg.at(10))
  }
  draw.content(P(1200, y + 78), text(size: 6.8pt, style: "italic", "H19-DMR"), anchor: "center")
  // 上方红色 T 形
  for x in cfg.at(3) {
    rT(x, y - 82, y - 25)
  }
  if cfg.at(4) {
    // KCNQ1OT1 下方红色 T 形
    draw.line(P(610, y + 64), P(610, y + 105), stroke: 4pt + red)
    draw.line(P(596, y + 105), P(624, y + 105), stroke: 4pt + red)
  }
  if cfg.at(5) { prom(468, y - 25, y - 70, "left") }
  if cfg.at(6) { prom(642, y - 25, y - 70, "left") }
  if cfg.at(7) {
    // KCNQ1OT1 向右转录箭头
    draw.line(P(630, y + 62), P(630, y + 98), P(685, y + 98), stroke: (paint: ink, thickness: 2.8pt), mark: (end: "stealth", scale: 1.0, fill: ink))
  }
  if cfg.at(8) { prom(957, y - 25, y - 70, "right") }
  if cfg.at(9) { prom(1188, y - 25, y - 70, "right") }
  if cfg.at(11) { rT(1050, y - 82, y - 25) }
  if cfg.at(12) { rT(1230, y - 82, y - 25) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 正常细胞 =================
  draw.content(P(210, 38), text(size: 9.4pt, weight: "bold", "正常细胞"), anchor: "center")
  locus((115, true,  false, (478, 665), true,  true,  true,  false, false, true,  false, true,  false))
  locus((315, false, false, (478, 665), false, false, false, false, true,  false, true,  false, true))
  draw.line(P(118, 435), P(1455, 435), stroke: (paint: ink, thickness: 3pt, dash: "dashed"))

  // ================= BWS：KvDMR1 低甲基化 =================
  draw.content(P(140, 492), text(size: 9.4pt, weight: "bold", "BWS 患者：KvDMR1 低甲基化"), anchor: "west")
  locus((650, true,  false, (478, 665), false, false, false, false, false, true,  false, true,  false))
  locus((850, false, false, (478, 665), false, false, false, false, true,  false, true,  false, true))
  draw.line(P(118, 975), P(1455, 975), stroke: (paint: ink, thickness: 3pt, dash: "dashed"))

  // ================= BWS：H19-DMR 高甲基化 =================
  draw.content(P(140, 1032), text(size: 9.4pt, weight: "bold", "BWS 患者：H19-DMR 高甲基化"), anchor: "west")
  locus((1170, true,  true,  (610,),     true,  true,  true,  false, true,  false, true,  false, true))
  locus((1370, false, false, (478, 665), false, false, false, true,  true,  false, true,  false, true))
})
