// =====================================================================
// 图 2.5 —— 极坐标与球坐标中的微分控制体
// 原图：figures/fig02-05.png（1137×2149 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11
#let Hpx = 2149
#let u = W / 1137
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 15.82cm, height: 20.81cm, margin: (left: 0.36cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

// 小立方体（斜视）辅助：中心(cx,cy)，尺寸 s
#let cube(cx, cy, s, dashed: false) = {
  let st = if dashed { (paint: black, thickness: 1.4pt, dash: "dashed") } else { 1.6pt }
  // 正面
  draw.line(P(cx - s / 2, cy - s / 2), P(cx + s / 2, cy - s / 2), P(cx + s / 2, cy + s / 2), P(cx - s / 2, cy + s / 2), close: true, fill: white, stroke: st)
  // 顶面与右侧面
  let d = s * 0.42
  draw.line(P(cx - s / 2, cy - s / 2), P(cx - s / 2 + d, cy - s / 2 - d), P(cx + s / 2 + d, cy - s / 2 - d), P(cx + s / 2, cy - s / 2), stroke: st)
  draw.line(P(cx + s / 2, cy - s / 2), P(cx + s / 2 + d, cy - s / 2 - d), P(cx + s / 2 + d, cy + s / 2 - d), P(cx + s / 2, cy + s / 2), stroke: st)
}

#context canvas({
  draw.rect(P(0, 0), P(1137, 2149), fill: white, stroke: none)

  // =================== 上：极坐标（柱坐标的横截面） ===================
  // 坐标轴 z 向上、r 向右
  draw.line(P(300, 460), P(300, 160), stroke: 2pt)
  draw.line(P(300, 160), P(288, 190), stroke: 2pt)
  draw.line(P(300, 160), P(312, 190), stroke: 2pt)
  draw.content(P(270, 145), text(size: fs(22))[$z$], anchor: "center")
  draw.line(P(300, 460), P(720, 700), stroke: 2pt)
  draw.line(P(720, 700), P(685, 690), stroke: 2pt)
  draw.line(P(720, 700), P(692, 675), stroke: 2pt)
  draw.content(P(750, 710), text(size: fs(22))[$r$], anchor: "center")

  // 中心线
  draw.line(P(120, 610), P(720, 610), stroke: 1.6pt)
  draw.line(P(300, 460), P(300, 880), stroke: 1.6pt)

  // 扇形区域与角度 theta
  draw.line(P(300, 610), P(640, 610), stroke: 1.4pt)
  draw.line(P(300, 610), P(590, 790), stroke: 1.4pt)
  draw.arc(P(300, 610), radius: 380 * u * 1cm, start: 0deg, stop: 330deg, stroke: 1.4pt)
  draw.content(P(470, 700), text(size: fs(24))[$theta$], anchor: "center")

  // 微分控制体（带放射线）
  cube(440, 330, 46)
  // 从原点发出的放射线穿过控制体
  draw.line(P(300, 460), P(470, 300), stroke: 1.2pt)
  draw.line(P(300, 460), P(450, 345), stroke: 1.2pt)
  draw.line(P(300, 460), P(410, 250), stroke: 1.2pt)
  // 尺寸 δr, δθ, δz 标注
  draw.content(P(485, 300), text(size: fs(20))[$delta r$], anchor: "west")
  draw.content(P(470, 430), text(size: fs(20))[$delta theta$], anchor: "west")
  draw.line(P(455, 370), P(540, 310), stroke: 1.2pt)
  // 下方尺寸线与 δr
  draw.line(P(370, 760), P(450, 840), stroke: 1.4pt)
  draw.line(P(370, 745), P(355, 775), stroke: 1.4pt)
  draw.line(P(465, 855), P(480, 825), stroke: 1.4pt)
  draw.content(P(400, 820), text(size: fs(20))[$delta r$], anchor: "center")
  draw.content(P(510, 810), text(size: fs(20))[$delta theta$], anchor: "center")
  draw.line(P(430, 770), P(505, 840), stroke: 1.2pt)

  // 子图题
  draw.content(P(250, 990), text(size: fs(22))[极坐标], anchor: "west")

  // =================== 下：球坐标 ===================
  // 坐标轴
  draw.line(P(370, 1460), P(370, 1130), stroke: 2pt)
  draw.line(P(370, 1130), P(358, 1160), stroke: 2pt)
  draw.line(P(370, 1130), P(382, 1160), stroke: 2pt)
  draw.content(P(340, 1115), text(size: fs(22))[$z$], anchor: "center")

  // 球面弧线
  draw.arc(P(400, 1650), radius: 360 * u * 1cm, start: 30deg, stop: 150deg, stroke: 1.4pt)
  draw.arc(P(400, 1650), radius: 360 * u * 1cm, start: -150deg, stop: -30deg, stroke: 1.4pt)
  draw.arc(P(400, 1650), radius: 250 * u * 1cm, start: 0deg, stop: 180deg, stroke: 1.4pt)
  // 径向线
  draw.line(P(400, 1650), P(640, 1300), stroke: 1.4pt)
  draw.line(P(400, 1650), P(700, 1780), stroke: 1.4pt)
  draw.line(P(400, 1650), P(370, 1460), stroke: 1.2pt)
  draw.line(P(370, 1340), P(400, 1650), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))

  // 角度 theta（天顶角）与 phi（方位角）
  draw.arc(P(370, 1460), radius: 80 * u * 1cm, start: -90deg, stop: -35deg, stroke: 1.4pt)
  draw.content(P(415, 1365), text(size: fs(20))[$theta$], anchor: "center")
  draw.arc(P(400, 1650), radius: 150 * u * 1cm, start: -20deg, stop: 25deg, stroke: 1.4pt)
  draw.content(P(560, 1630), text(size: fs(20))[$phi$], anchor: "center")

  // 微分控制体（在球面上）
  cube(590, 1330, 42)
  // 尺寸标注
  draw.content(P(660, 1300), text(size: fs(20))[$delta r$], anchor: "west")
  draw.content(P(520, 1280), text(size: fs(20))[$r sin theta$], anchor: "east")
  draw.content(P(680, 1350), text(size: fs(20))[$r delta theta$], anchor: "west")
  draw.content(P(620, 1420), text(size: fs(20))[$r sin theta delta phi$], anchor: "west")
  draw.line(P(620, 1390), P(650, 1390), stroke: 1.2pt)
  draw.line(P(560, 1300), P(520, 1290), stroke: 1.2pt)

  // 子图题
  draw.content(P(250, 1990), text(size: fs(22))[球坐标], anchor: "west")
})
