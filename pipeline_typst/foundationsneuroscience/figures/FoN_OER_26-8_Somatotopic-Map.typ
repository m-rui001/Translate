// ============================================================
//  图：躯体感觉皮层上的躯体定位图（FoN_OER_26-8_Somatotopic-Map，1281x~650）
//  冠状半脑切面：皮质表面按身体部位排列（面部、手、躯干、下肢），
//  斜向标注 Somatosensory Cortex。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 650 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 650), fill: white, stroke: none)

  let oc = 2.2pt + black
  // 半脑切面轮廓（左侧为外侧裂，中央为皮质带，右侧为中线）
  // 外轮廓自左上沿皮质褶皱向下至底部中线
  draw.bezier(P(300, 300), P(330, 200), P(305, 250), P(315, 220), stroke: oc)
  draw.bezier(P(330, 200), P(450, 110), P(380, 140), P(420, 115), stroke: oc)
  draw.bezier(P(450, 110), P(600, 90), P(520, 95), P(565, 85), stroke: oc)
  draw.bezier(P(600, 90), P(760, 100), P(680, 90), P(730, 95), stroke: oc)
  draw.bezier(P(760, 100), P(900, 150), P(840, 120), P(875, 135), stroke: oc)
  draw.bezier(P(900, 150), P(990, 250), P(960, 190), P(985, 220), stroke: oc)
  draw.bezier(P(990, 250), P(1020, 400), P(1010, 320), P(1020, 360), stroke: oc)
  draw.bezier(P(1020, 400), P(1000, 560), P(1015, 480), P(1008, 530), stroke: oc)
  draw.bezier(P(1000, 560), P(960, 630), P(985, 600), P(970, 620), stroke: oc)
  // 底部内边（水平）
  draw.line(P(960, 630), P(400, 630), stroke: oc)
  // 内轮廓（皮质深面）：沿褶皱
  draw.bezier(P(400, 630), P(420, 520), P(405, 580), P(410, 545), stroke: oc)
  draw.bezier(P(420, 520), P(470, 470), P(440, 495), P(455, 480), stroke: oc)
  draw.bezier(P(470, 470), P(430, 400), P(455, 440), P(440, 420), stroke: oc)
  draw.bezier(P(430, 400), P(470, 330), P(445, 365), P(460, 345), stroke: oc)
  draw.bezier(P(470, 330), P(430, 250), P(455, 295), P(440, 270), stroke: oc)
  draw.bezier(P(430, 250), P(380, 190), P(410, 220), P(395, 205), stroke: oc)
  draw.bezier(P(380, 190), P(300, 300), P(330, 250), P(315, 280), stroke: oc)
  // 内部脑回褶皱线
  for i in range(7) {
    let y = 150 + i * 62
    draw.bezier(P(520 + i * 10, y), P(680 + i * 12, y + 22), P(590 + i * 11, y + 18), P(640 + i * 12, y + 8), stroke: 1.6pt + black)
    draw.bezier(P(720 + i * 12, y + 10), P(900 + i * 6, y + 40), P(800 + i * 9, y + 30), P(860 + i * 8, y + 24), stroke: 1.6pt + black)
  }
  // 外侧裂（左侧深沟）
  draw.line(P(330, 320), P(430, 400), stroke: 2.4pt + black)

  // 沿脑回排列的躯体定位小图（简化：头/手/躯干/下肢的轮廓）
  // 面部（左下）：小椭圆 + 眼睛
  draw.circle(P(430, 480), radius: (40 * u, 56 * u), fill: rgb("#f2d8c8"), stroke: 1.4pt + black)
  draw.circle(P(445, 475), radius: 4 * u, fill: black, stroke: none)
  draw.line(P(455, 505), P(480, 500), stroke: 1.2pt + black)
  // 手（左下偏上）
  draw.circle(P(500, 380), radius: (34 * u, 42 * u), fill: rgb("#f2d8c8"), stroke: 1.4pt + black)
  for i in range(4) {
    draw.line(P(480 + i * 12, 345), P(475 + i * 12, 310), stroke: 6pt + rgb("#f2d8c8"))
    draw.line(P(480 + i * 12, 345), P(475 + i * 12, 310), stroke: 1pt + black)
  }
  // 躯干（中部）
  draw.line(..(P(460, 250), P(500, 230), P(520, 290), P(480, 320)), close: true, fill: rgb("#f2d8c8"), stroke: 1.4pt + black)
  // 下肢（右上）
  draw.bezier(P(600, 160), P(680, 130), P(640, 140), P(670, 130), stroke: 20pt + rgb("#f2d8c8"))
  draw.bezier(P(600, 160), P(680, 130), P(640, 140), P(670, 130), stroke: 1.4pt + black)

  // 斜向标签
  T(P(760, 430), [躯体感觉皮层], size: 11pt)
})
