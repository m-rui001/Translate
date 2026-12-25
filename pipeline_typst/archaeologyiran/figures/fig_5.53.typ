// =====================================================================
// 图 5.53 —— 窑址（Kiln）及周边遗迹出土植物遗存组成平面图
// 原图：figures/fig_5.53.jpg（537×382）
// 说明：各采样点以饼图显示植物组合（作物、野生/杂草、野芥、茎秆），
//       旁标样本号（5013、5015…）及鼠粪/木炭/动物粪含量；虚线椭圆为窑，
//       底部为遗迹图例与 0–1 m 比例尺；左侧为植物组成图例。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 537
#let H = 382
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.6pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let gray = rgb("#b5b5b5")
#let lgray = rgb("#dddddd")
#let ln = (paint: ink, thickness: 0.55pt)
#let thin = (paint: rgb("#555555"), thickness: 0.4pt)
#let dashed = (paint: ink, thickness: 0.7pt, dash: (4pt, 2.5pt))

// 饼图：各扇区比例与填色（白/灰/黑/横条纹近似）
#let pie(cx, cy, r, parts) = {
  let acc = -calc.pi / 2
  for p in parts {
    let (f, col) = p
    let sw = 2 * calc.pi * f
    let n = 12
    let pts = (P(cx, cy),)
    for k in range(0, n + 1) {
      let a = acc + sw * k / n
      pts.push(P(cx + r * calc.cos(a), cy + r * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: col, stroke: (paint: ink, thickness: 0.5pt))
    acc += sw
  }
}
// 编号小圆（白底黑框）
#let tag(cx, cy, r, s) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: (paint: ink, thickness: 0.5pt))
  draw.content(P(cx, cy), text(size: 6.6pt)[#s], anchor: "center")
}
// 小灰圆（鼠粪/粪粒）
#let gdot(cx, cy, r, s: none) = {
  draw.circle(P(cx, cy), radius: r * u, fill: rgb("#8a8a8a"), stroke: (paint: ink, thickness: 0.4pt))
  if s != none {
    draw.content(P(cx, cy), text(size: 5.6pt, fill: white)[#s], anchor: "center")
  }
}
// 不规则石块/泥砖
#let stone(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: gray, stroke: thin)
// 砖纹填充小块
#let brick(x1, y1, x2, y2) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: rgb("#efefef"), stroke: thin)
  for k in range(0, 5) {
    draw.line(P(x1, y1 + k * (y2 - y1) / 5 + 2), P(x2, y1 + k * (y2 - y1) / 5 + 2), stroke: (paint: rgb("#666666"), thickness: 0.35pt))
  }
}
// 斜线填充不规则区（灰烬）
#let ashblob(pts) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#e8e8e8"), stroke: thin)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 外框与顶部剖面线 ----------------
  draw.rect(P(105, 20), P(530, 340), stroke: ln)
  draw.line(P(105, 20), P(530, 20), stroke: ln)
  // 顶部双箭头
  draw.line(P(105, 8), P(530, 8), stroke: ln)
  draw.line(P(105, 8), P(116, 4), stroke: ln)
  draw.line(P(105, 8), P(116, 12), stroke: ln)
  draw.line(P(530, 8), P(519, 4), stroke: ln)
  draw.line(P(530, 8), P(519, 12), stroke: ln)
  draw.content(P(322, 7), text(size: 8pt)[内部   外部], anchor: "center")
  // 指北针
  draw.line(P(514, 62), P(514, 30), stroke: (paint: ink, thickness: 1.6pt))
  draw.line(P(514, 30), P(508, 42), stroke: (paint: ink, thickness: 1.6pt))
  draw.line(P(514, 30), P(520, 42), stroke: (paint: ink, thickness: 1.6pt))

  // ---------------- 左：泥砖/灰坑大区 ----------------
  let mb = ((108, 20), (205, 20), (200, 40), (190, 80), (195, 120), (185, 160),
    (190, 200), (180, 230), (150, 235), (140, 260), (110, 270))
  draw.line(..mb.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#9e9e9e"), stroke: thin)
  // 土丘/散落石块
  stone(((110, 100), (120, 96), (124, 112), (114, 118)))
  stone(((116, 235), (124, 228), (128, 250), (118, 256)))
  stone(((140, 230), (152, 222), (156, 240), (144, 246)))
  stone(((160, 100), (175, 94), (190, 100), (184, 120), (168, 118)))
  stone(((168, 150), (180, 142), (186, 160), (174, 168)))
  stone(((176, 132), (190, 130), (192, 142), (180, 146)))
  stone(((250, 108), (262, 100), (272, 112), (262, 124), (248, 120)))
  stone(((270, 100), (280, 98), (282, 110), (272, 112)))
  stone(((290, 105), (306, 100), (310, 116), (294, 122)))
  stone(((280, 240), (294, 234), (300, 250), (288, 258)))
  stone(((296, 262), (306, 256), (310, 272), (298, 278)))
  // 砖纹块
  brick(215, 50, 262, 90)
  brick(232, 86, 276, 104)
  // 灰烬斑块（中部）
  ashblob(((245, 150), (260, 142), (278, 148), (282, 160), (268, 168), (248, 164)))
  ashblob(((330, 245), (342, 238), (352, 248), (346, 260), (334, 260)))
  // 右侧石墙/坍塌石块群
  let stonesR = ((430, 85, 10, 8), (455, 90, 12, 9), (480, 95, 9, 7), (500, 100, 11, 8),
    (465, 115, 10, 7), (490, 122, 12, 8), (512, 118, 9, 7), (448, 140, 10, 8),
    (470, 150, 12, 7), (505, 150, 11, 9), (482, 168, 10, 8), (460, 185, 12, 9),
    (430, 200, 10, 8), (500, 185, 9, 8), (510, 205, 10, 7))
  for s in stonesR {
    draw.circle(P(s.at(0), s.at(1)), radius: s.at(2) * u, fill: rgb("#e0e0e0"), stroke: thin)
  }
  // 右侧砖块
  brick(508, 58, 532, 86)
  brick(495, 70, 512, 98)

  // ---------------- 窑（Kiln）虚线椭圆 ----------------
  let kp = ()
  for k in range(0, 41) {
    let a = k / 40 * 2 * calc.pi
    kp.push(P(428 + 68 * calc.cos(a), 96 + 40 * calc.sin(a)))
  }
  draw.line(..kp, stroke: dashed)
  draw.content(P(480, 172), text(size: 9pt)[窑], anchor: "center")
  draw.line(P(478, 164), P(452, 132), stroke: ln)
  draw.line(P(452, 132), P(460, 134), stroke: ln)
  draw.line(P(452, 132), P(456, 142), stroke: ln)

  // ---------------- 各采样点饼图 ----------------
  let white = rgb("#ffffff")
  let blk = rgb("#111111")
  let gry = rgb("#9e9e9e")
  let hatch = rgb("#cccccc")
  // 5959
  pie(384, 86, 27, ((0.62, blk), (0.30, white), (0.08, gry)))
  draw.content(P(404, 62), text(size: 7pt)[5959], anchor: "center")
  // 5026
  pie(448, 130, 28, ((0.42, blk), (0.50, white), (0.08, gry)))
  draw.content(P(452, 86), text(size: 7pt)[5026], anchor: "center")
  // 5017
  pie(318, 160, 27, ((0.12, blk), (0.78, white), (0.10, gry)))
  draw.content(P(322, 118), text(size: 7pt)[5017], anchor: "center")
  // 5022
  pie(236, 220, 29, ((0.20, blk), (0.20, white), (0.60, gry)))
  draw.content(P(258, 183), text(size: 7pt)[5022], anchor: "center")
  // 5045
  pie(150, 292, 27, ((0.12, blk), (0.50, white), (0.38, gry)))
  draw.content(P(178, 252), text(size: 7pt)[5045], anchor: "center")
  // 5013
  pie(396, 218, 28, ((0.42, blk), (0.20, white), (0.38, gry)))
  draw.content(P(440, 264), text(size: 7pt)[5013], anchor: "center")
  // 5016
  pie(400, 316, 27, ((0.72, blk), (0.28, gry)))
  draw.content(P(448, 300), text(size: 7pt)[5016], anchor: "center")
  // 5015
  pie(496, 302, 30, ((0.60, blk), (0.30, white), (0.10, gry)))
  draw.content(P(492, 268), text(size: 7pt)[5015], anchor: "center")

  // 小圆含量标注
  tag(342, 112, 14, "3.8")
  gdot(406, 96, 8)
  gdot(412, 100, 4, s: "6")
  gdot(456, 132, 8, s: "14")
  tag(460, 150, 9, "4")
  tag(414, 136, 9, "0.5")
  tag(286, 188, 10, "0.2")
  tag(206, 236, 10, "0.3")
  tag(132, 300, 9, "0.1")
  gdot(404, 228, 8, s: "1.6")
  tag(388, 300, 9, "5")
  tag(452, 332, 11, "6.5")
  gdot(488, 322, 10, s: "19")
  tag(470, 334, 8, "0.8")
  gdot(420, 278, 8)

  // 右下小石块群
  for c in ((442, 240, 8), (456, 246, 9), (470, 256, 7), (444, 262, 8), (460, 268, 8)) {
    draw.circle(P(c.at(0), c.at(1)), radius: c.at(2) * u, fill: white, stroke: thin)
  }
  stone(((486, 268), (500, 262), (506, 276), (492, 282)))

  // ---------------- 左侧植物组成图例 ----------------
  draw.rect(P(4, 60), P(100, 316), fill: white, stroke: (paint: ink, thickness: 0.6pt))
  draw.content(P(52, 76), text(size: 7.6pt)[Botanical], anchor: "center")
  draw.content(P(52, 86), text(size: 7.6pt)[构成], anchor: "center")
  let lx = 12
  let lg = (
    ("Crops", "white"), ("野生/杂草", "gray"), ("(non-mustard)", ""), ("野芥", "black"),
    ("茎秆", "条纹"), ("啮齿动物 pellets", "点"), ("(N)", ""), ("木炭", "white"), ("(ml/l)", ""),
    ("动物粪便", "black"), ("(数量 的", ""), ("pellets)", ""),
  )
  let yy = 96
  for it in lg {
    let (nm, kind) = it
    if kind == "white" {
      draw.rect(P(lx, yy - 4), P(lx + 12, yy + 5), fill: white, stroke: thin)
    } else if kind == "gray" {
      draw.rect(P(lx, yy - 4), P(lx + 12, yy + 5), fill: gray, stroke: thin)
    } else if kind == "black" {
      draw.rect(P(lx, yy - 4), P(lx + 12, yy + 5), fill: ink, stroke: thin)
    } else if kind == "条纹" {
      draw.rect(P(lx, yy - 4), P(lx + 12, yy + 5), fill: white, stroke: thin)
      for k in range(0, 3) {
        draw.line(P(lx + 1, yy - 2 + k * 3), P(lx + 11, yy - 2 + k * 3), stroke: (paint: ink, thickness: 0.5pt))
      }
    } else if kind == "点" {
      draw.circle(P(lx + 6, yy), radius: 5 * u, fill: gray, stroke: thin)
    }
    if nm != "" {
      draw.content(P(lx + 17, yy), text(size: 6.8pt)[#nm], anchor: "west")
    }
    yy += 14.5
  }

  // ---------------- 底部遗迹图例与比例尺 ----------------
  let by = 358
  let swatch = ((6, "Burn", "砖"), (44, "堆积", "砖"), (90, "坍塌", "circle"),
    (148, "陶器", "陶罐"), (200, "泥砖", "solid"))
  draw.rect(P(6, by), P(18, by + 12), fill: rgb("#dddddd"), stroke: thin)
  draw.content(P(22, by + 5), text(size: 6.8pt)[Burn], anchor: "west")
  draw.content(P(48, by + 5), text(size: 6.8pt)[堆积], anchor: "west")
  draw.circle(P(96, by + 6), radius: 6 * u, fill: white, stroke: thin)
  draw.content(P(105, by + 5), text(size: 6.8pt)[坍塌], anchor: "west")
  draw.line(P(152, by + 1), P(160, by + 1), P(162, by + 6), P(158, by + 11), P(150, by + 11), P(146, by + 6), close: true, stroke: thin)
  draw.content(P(166, by + 5), text(size: 6.8pt)[陶器], anchor: "west")
  draw.rect(P(206, by), P(218, by + 12), fill: rgb("#8a8a8a"), stroke: thin)
  draw.content(P(222, by + 5), text(size: 6.8pt)[泥砖], anchor: "west")
  // 比例尺
  let sx = 430
  let sy = 350
  for k in range(0, 6) {
    let fc = if calc.rem(k, 2) == 0 { ink } else { white }
    draw.rect(P(sx + k * 16, sy), P(sx + (k + 1) * 16, sy + 7), fill: fc, stroke: (paint: ink, thickness: 0.4pt))
  }
  draw.content(P(sx, sy + 16), text(size: 7pt)[0], anchor: "center")
  draw.content(P(sx + 96, sy + 16), text(size: 7pt)[1m], anchor: "center")
})