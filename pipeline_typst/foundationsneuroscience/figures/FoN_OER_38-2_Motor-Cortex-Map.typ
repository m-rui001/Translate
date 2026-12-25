// ============================================================
//  图：运动皮层躯体定位图（FoN_OER_38-2_Motor-Cortex-Map，1281x~560）
//  中央前回（运动皮层）冠状切面：自内侧到外侧依次为足/腿、躯干、
//  手臂/手、面部。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 560 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 560), fill: white, stroke: none)

  let oc = 2.6pt + black
  // ---------- 运动皮层冠状轮廓（右侧大脑半球，内侧在左上） ----------
  draw.bezier(P(560, 130), P(610, 90), P(575, 105), P(595, 95), stroke: oc)
  draw.bezier(P(610, 90), P(650, 100), P(625, 90), P(640, 95), stroke: oc)
  draw.bezier(P(650, 100), P(690, 75), P(665, 88), P(680, 80), stroke: oc)
  draw.bezier(P(690, 75), P(740, 85), P(715, 75), P(730, 78), stroke: oc)
  draw.bezier(P(740, 85), P(780, 120), P(760, 95), P(775, 108), stroke: oc)
  draw.bezier(P(780, 120), P(790, 180), P(790, 145), P(792, 165), stroke: oc)
  draw.bezier(P(790, 180), P(800, 310), P(795, 240), P(800, 280), stroke: oc)
  draw.bezier(P(800, 310), P(800, 480), P(805, 390), P(800, 450), stroke: oc)
  draw.line(P(800, 480), P(520, 480), stroke: oc)
  draw.bezier(P(520, 480), P(520, 420), P(515, 455), P(518, 440), stroke: oc)
  draw.bezier(P(520, 420), P(490, 400), P(505, 412), P(495, 405), stroke: oc)
  draw.bezier(P(490, 400), P(460, 380), P(480, 395), P(468, 386), stroke: oc)
  draw.bezier(P(460, 380), P(480, 330), P(465, 355), P(472, 342), stroke: oc)
  draw.bezier(P(480, 330), P(490, 270), P(472, 300), P(478, 285), stroke: oc)
  draw.bezier(P(490, 270), P(465, 230), P(482, 250), P(472, 240), stroke: oc)
  draw.bezier(P(465, 230), P(510, 220), P(485, 225), P(498, 220), stroke: oc)
  draw.bezier(P(510, 220), P(520, 180), P(512, 200), P(518, 190), stroke: oc)
  draw.bezier(P(520, 180), P(560, 130), P(540, 160), P(550, 145), stroke: oc)

  // 括号（头足/手/躯干/腿）
  draw.line(P(520, 130), P(510, 130), P(510, 200), P(520, 200), stroke: 2pt + black)
  draw.line(P(690, 80), P(680, 80), P(680, 110), P(690, 110), stroke: 2pt + black)
  draw.line(P(760, 95), P(760, 70), P(790, 70), P(790, 110), stroke: 2pt + black)

  // 运动皮层标注（斜排）
  draw.content(P(700, 300), stack(dir: ttb, .."运动皮层".clusters().map(c => text(size: 15pt, c))))

  // 标签与引线
  T(P(300, 240), [面部], size: 15pt, anchor: "end")
  draw.line(P(310, 250), P(490, 300), stroke: 2pt + black)
  draw.line(P(490, 300), P(475, 360), stroke: 2pt + black)
  T(P(460, 80), [臂 与], size: 15pt, anchor: "end")
  T(P(460, 108), [手], size: 15pt, anchor: "end")
  draw.line(P(470, 95), P(520, 150), stroke: 2pt + black)
  T(P(650, 40), [躯干], size: 15pt)
  draw.line(P(650, 55), P(660, 85), stroke: 2pt + black)
  T(P(1080, 40), [腿 与], size: 15pt, anchor: "start")
  T(P(1080, 68), [足], size: 15pt, anchor: "start")
  draw.line(P(1075, 50), P(795, 95), stroke: 2pt + black)
})
