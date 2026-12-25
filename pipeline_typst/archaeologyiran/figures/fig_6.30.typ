// =====================================================================
// 图 6.30 —— 建筑遗迹平面图（墙体与房间分布）
// 原图：figures/fig_6.30.jpg（420×382）
// 说明：灰色粗带为土坯墙体，白色为房间/院落，右上角小砾石为地面铺石；
//       外围点划线为发掘区/探方边界，下方 0–10 m 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 420
#let H = 382
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let gcol = rgb("#b9b9b9")
#let gst = (paint: rgb("#666666"), thickness: 0.5pt)

// 灰色墙带（双描边）
#let wall(pts) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#6e6e6e"), thickness: 8pt))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: gcol, thickness: 6.8pt))
}
// 斜线填充小圆（铺石）
#let cobble(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, fill: rgb("#e8e8e8"), stroke: (paint: rgb("#555555"), thickness: 0.5pt))
  draw.line(P(cx - r * 0.6, cy - r * 0.3), P(cx + r * 0.5, cy + r * 0.4), stroke: (paint: rgb("#555555"), thickness: 0.4pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 探方边界（点划线） ----------------
  let bd = ((2, 180), (58, 132), (96, 222))
  let bd2 = ((2, 180), (72, 238), (96, 222))
  let bd3 = ((360, 156), (384, 178), (340, 216))
  draw.line(..bd.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#444444"), thickness: 0.5pt, dash: (4pt, 2.5pt)))
  draw.line(..bd2.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#444444"), thickness: 0.5pt, dash: (4pt, 2.5pt)))
  draw.line(..bd3.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#444444"), thickness: 0.5pt, dash: (4pt, 2.5pt)))
  draw.line(P(8, 172), P(56, 139), stroke: (paint: rgb("#444444"), thickness: 0.5pt, dash: (4pt, 2.5pt)))
  draw.line(P(10, 190), P(68, 230), stroke: (paint: rgb("#444444"), thickness: 0.5pt, dash: (4pt, 2.5pt)))

  // ---------------- 墙体网络 ----------------
  // 上方小室与斜向主墙
  wall(((98, 62), (112, 38), (140, 54), (152, 44)))
  wall(((112, 38), (122, 14), (166, 30), (160, 44)))
  wall(((152, 44), (166, 30)))
  // 斜向走廊（左上→右下）
  wall(((46, 128), (120, 148), (150, 162), (188, 112), (214, 128)))
  wall(((44, 128), (66, 116), (132, 134), (170, 150)))
  // 右上臂
  wall(((214, 128), (260, 106), (306, 96), (300, 122), (258, 132)))
  // 右室
  wall(((300, 122), (328, 140), (400, 160), (360, 232), (300, 200)))
  wall(((360, 232), (340, 262), (300, 222)))
  // 中央室
  wall(((150, 188), (168, 172), (214, 196), (204, 226)))
  wall(((168, 172), (180, 160)))
  wall(((204, 226), (252, 208), (270, 240), (216, 260)))
  wall(((214, 196), (258, 180)))
  // 下方室
  wall(((216, 260), (230, 248), (302, 280), (288, 306)))
  wall(((252, 208), (302, 244)))
  wall(((140, 236), (160, 250), (150, 292), (130, 286)))
  wall(((100, 230), (92, 262), (150, 292)))
  wall(((150, 292), (164, 280)))
  // 小隔墙
  wall(((170, 250), (190, 232)))
  wall(((200, 290), (214, 276)))
  wall(((300, 200), (330, 190)))
  wall(((310, 156), (330, 170)))
  // 右侧折墙
  wall(((340, 122), (356, 142)))
  wall(((300, 122), (310, 96)))

  // 房间内小圆（柱洞/灶）
  draw.circle(P(176, 148), radius: 7 * u, stroke: (paint: ink, thickness: 0.6pt))
  draw.circle(P(250, 220), radius: 5 * u, stroke: (paint: ink, thickness: 0.6pt))
  draw.circle(P(190, 240), radius: 4 * u, stroke: (paint: ink, thickness: 0.6pt))

  // ---------------- 右上角砾石铺面 ----------------
  for c in ((304, 152, 7), (320, 148, 8), (336, 156, 7), (348, 164, 8), (312, 166, 6),
            (328, 172, 7), (342, 180, 6), (302, 138, 6), (318, 134, 7)) {
    cobble(c.at(0), c.at(1), c.at(2))
  }

  // ---------------- 比例尺 ----------------
  let sx = 18
  let sy = 354
  draw.line(P(sx, sy), P(sx + 206, sy), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(sx, sy), P(sx + 103, sy + 4), stroke: (paint: ink, thickness: 0.5pt))
  for k in range(0, 11, step: 2) {
    let x = sx + k * 20.6
    draw.line(P(x, sy - 3), P(x, sy + 3), stroke: (paint: ink, thickness: 0.5pt))
  }
  draw.content(P(sx, sy - 12), text(size: 7.4pt)[0], anchor: "center")
  draw.content(P(sx + 103, sy - 12), text(size: 7.4pt)[5], anchor: "center")
  draw.content(P(sx + 206, sy - 12), text(size: 7.4pt)[10], anchor: "center")
  draw.content(P(sx + 230, sy - 12), text(size: 7.4pt)[m], anchor: "center")
})