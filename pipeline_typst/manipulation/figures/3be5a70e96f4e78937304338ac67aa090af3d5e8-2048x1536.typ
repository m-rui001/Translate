// =====================================================================
// 插图 3be5a70e —— 协作机械臂（KUKA LBR iiwa 风格）外观照片的简化矢量示意
// 原图：figures/3be5a70e96f4e78937304338ac67aa090af3d5e8-2048x1536.jpg
//       （2048×1536 px，白底产品照）
// 语义：银灰弧形连杆 + 橙色关节端盖 + 腕部圆形法兰；底座四脚带安装槽。
//   以分层色带与圆角描边近似金属高光/阴影，保留整体姿态与比例；无文字。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 2048
#let H = 1536
#let u = 14.0 / W
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let silver = rgb("#cdd2d6")
#let silver-d = rgb("#8a9096")
#let silver-l = rgb("#eef1f3")
#let orange = rgb("#f08a24")
#let orange-d = rgb("#c96a12")
#let outline = rgb("#55595d")

#let circ(x, y, rx, ry: 0, fill: none, stroke: none, t: 1.2pt) = {
  draw.circle(P(x, y), radius: if ry == 0 { rx * u } else { (rx * u, ry * u) }, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: t) })
}
#let capsule(pts, w: 70pt, fill: silver, stroke: outline, t: 1.4pt) = {
  // 外层描边
  draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: stroke, thickness: w + 2.4pt))
  // 主体
  draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: fill, thickness: w))
  // 顶部高光
  draw.catmull(..pts.map(p => P(p.at(0) - 8, p.at(1) - 12)), stroke: (paint: silver-l, thickness: w * 0.32))
  // 底部暗边
  draw.catmull(..pts.map(p => P(p.at(0) + 8, p.at(1) + 14)), stroke: (paint: silver-d, thickness: w * 0.20))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 底座：梯形圆柱脚 ----------
  draw.line(P(525, 1425), P(575, 1225), P(800, 1225), P(840, 1425), close: true, fill: silver, stroke: (paint: outline, thickness: 1.4pt))
  draw.line(P(540, 1415), P(585, 1235), P(680, 1235), P(640, 1415), close: true, fill: silver-l, stroke: none)
  // 底座安装槽（黑孔）
  for cx in (620, 770) {
    draw.circle(P(cx, 1330), radius: (22 * u, 42 * u), fill: rgb("#2a2d30"), stroke: none)
  }
  // 底座接缝线
  draw.line(P(560, 1245), P(805, 1245), stroke: (paint: silver-d, thickness: 2pt))

  // ---------- 下段立柱与肘部（S 形弯曲） ----------
  capsule(((650, 1235), (630, 1080), (615, 950), (650, 855), (730, 800)), w: 95pt)
  // 肘部鼓包
  circ(680, 800, 105, fill: silver, stroke: outline, t: 1.6pt)
  circ(680, 800, 92, fill: silver-l, stroke: none)
  // 肘部右侧橙色端盖
  draw.circle(P(759, 816), radius: (38 * u, 78 * u), fill: orange, stroke: (paint: orange-d, thickness: 1.2pt))
  draw.circle(P(752, 806), radius: (24 * u, 56 * u), fill: rgb("#f7a347"), stroke: none)

  // ---------- 中段弯臂：由肘部向右上 ----------
  capsule(((690, 760), (720, 650), (770, 560), (840, 470)), w: 86pt)
  circ(745, 640, 66, fill: silver, stroke: outline, t: 1.4pt)
  circ(745, 640, 54, fill: silver-l, stroke: none)
  // 弯臂上的环形接缝
  draw.arc(P(770, 560), start: 140deg, stop: 40deg, radius: 48 * u, stroke: (paint: silver-d, thickness: 2pt))

  // ---------- 上段横臂：左端橙盖 + 右端大关节 ----------
  // 横臂主体（左粗右细的圆筒）
  draw.circle(P(730, 230), radius: (195 * u, 120 * u), fill: silver, stroke: (paint: outline, thickness: 1.6pt))
  draw.circle(P(730, 230), radius: (175 * u, 102 * u), fill: silver-l, stroke: none)
  draw.circle(P(740, 250), radius: (150 * u, 80 * u), fill: silver, stroke: none)
  // 左端橙色端盖
  draw.circle(P(720, 170), radius: (72 * u, 62 * u), fill: orange, stroke: (paint: orange-d, thickness: 1.4pt))
  draw.circle(P(708, 163), radius: (46 * u, 38 * u), fill: rgb("#f7a347"), stroke: none)
  // 横臂中间接缝环
  draw.arc(P(1000, 230), start: 110deg, stop: 70deg, radius: 104 * u, stroke: (paint: silver-d, thickness: 3pt))

  // ---------- 右端大关节（斜置圆筒 + 橙色端盖） ----------
  // 斜置圆筒主体
  draw.line(P(980, 210), P(1260, 300), P(1420, 470), P(1340, 590), P(1060, 420), P(960, 300), close: true, fill: silver, stroke: (paint: outline, thickness: 1.6pt))
  draw.line(P(1000, 235), P(1255, 320), P(1385, 465), P(1320, 555), P(1080, 400), P(985, 305), close: true, fill: silver-l, stroke: none)
  // 右端橙色大端盖
  draw.line(P(1355, 420), P(1425, 420), P(1455, 500), P(1400, 575), P(1330, 555), P(1350, 480), close: true, fill: orange, stroke: (paint: orange-d, thickness: 1.4pt))
  draw.line(P(1375, 440), P(1425, 445), P(1440, 500), P(1400, 550), P(1350, 540), close: true, fill: rgb("#f7a347"), stroke: none)

  // ---------- 腕部法兰（正面朝左下的圆形安装盘） ----------
  draw.circle(P(1120, 505), radius: 108 * u, fill: silver-d, stroke: (paint: outline, thickness: 2pt))
  draw.circle(P(1120, 505), radius: 96 * u, fill: silver, stroke: none)
  draw.circle(P(1120, 505), radius: 70 * u, fill: rgb("#a9afb4"), stroke: none)
  draw.circle(P(1112, 498), radius: 58 * u, fill: silver-l, stroke: none)
  // 中心孔
  draw.circle(P(1108, 495), radius: 30 * u, fill: rgb("#5a5f63"), stroke: none)
  draw.circle(P(1108, 495), radius: 18 * u, fill: rgb("#2b2e31"), stroke: none)
  // 法兰螺栓孔（环形均匀分布 8 个）
  for k in range(8) {
    let a = k * 45deg + 10deg
    let bx = 1120 + 84 * calc.cos(a)
    let by = 505 + 84 * calc.sin(a)
    draw.circle(P(bx, by), radius: 11 * u, fill: rgb("#3a3e42"), stroke: none)
  }
})
