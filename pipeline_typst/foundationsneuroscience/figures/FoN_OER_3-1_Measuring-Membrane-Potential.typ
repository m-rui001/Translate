// ============================================================
//  图：测量膜电位（FoN_OER_3-1_Measuring-Membrane-Potential，1281x~700）
//  神经元轮廓：树突、胞体（含细胞核）、有髓鞘轴突与轴突末梢；
//  顶部为皮肤表面，参考电极置于胞外，记录电极插入胞体。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 700 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 700), fill: white, stroke: none)

  // ---------- 皮肤/组织表面（顶部波浪线） ----------
  let n = 14
  let pts = (P(160, 130),)
  for i in range(n) {
    let x = 160 + i * 70
    pts.push(P(x + 35, 100))
    pts.push(P(x + 70, 130))
  }
  draw.line(..pts, stroke: 2pt + black)

  // ---------- 神经元 ----------
  let oc = 2.2pt + black
  // 胞体（不规则圆形）
  draw.bezier(P(460, 340), P(520, 290), P(480, 300), P(500, 292), stroke: oc)
  draw.bezier(P(520, 290), P(600, 330), P(570, 295), P(590, 310), stroke: oc)
  draw.bezier(P(600, 330), P(610, 420), P(612, 370), P(614, 400), stroke: oc)
  draw.bezier(P(610, 420), P(560, 490), P(595, 460), P(580, 480), stroke: oc)
  draw.bezier(P(560, 490), P(470, 480), P(520, 495), P(495, 490), stroke: oc)
  draw.bezier(P(470, 480), P(440, 400), P(450, 450), P(442, 425), stroke: oc)
  draw.bezier(P(440, 400), P(460, 340), P(445, 370), P(450, 350), stroke: oc)
  // 细胞核
  draw.circle(P(525, 395), radius: (38 * u, 32 * u), fill: white, stroke: 2pt + black)
  // 树突（自胞体向外放射的分支）
  let dend = (
    ((470, 330), (420, 260), (380, 200), (330, 160)),
    ((485, 310), (470, 230), (450, 180), (420, 130)),
    ((520, 295), (530, 220), (540, 170), (560, 120)),
    ((560, 300), (600, 240), (640, 200), (690, 170)),
    ((595, 340), (650, 310), (700, 290), (760, 270)),
    ((455, 370), (380, 350), (320, 330), (260, 310)),
    ((450, 410), (380, 440), (330, 470), (280, 510)),
    ((470, 470), (420, 530), (390, 580), (370, 640)),
    ((520, 488), (530, 550), (540, 600), (560, 650)),
    ((570, 480), (610, 530), (650, 560), (680, 600)),
    ((605, 440), (670, 460), (730, 480), (790, 500)),
  )
  for d in dend {
    draw.bezier(P(d.at(0).at(0), d.at(0).at(1)), P(d.at(1).at(0), d.at(1).at(1)),
                P(d.at(2).at(0), d.at(2).at(1)), P(d.at(3).at(0), d.at(3).at(1)), stroke: 2.4pt + black)
    // 末端小分支
    let (x, y) = d.at(3)
    let (px, py) = d.at(2)
    let dx = x - px
    let dy = y - py
    draw.line(P(x, y), P(x + dx * 0.4 + dy * 0.35, y + dy * 0.4 - dx * 0.35), stroke: 2pt + black)
    draw.line(P(x, y), P(x + dx * 0.4 - dy * 0.35, y + dy * 0.4 + dx * 0.35), stroke: 2pt + black)
  }
  // 轴突（自胞体右侧向右下延伸）+ 髓鞘节段
  draw.bezier(P(605, 380), P(680, 470), P(640, 430), P(665, 465), stroke: 2.6pt + black)
  let ax = ((680, 470), (740, 500), (800, 520), (860, 530), (920, 535))
  let ax2 = ((680, 500), (740, 535), (800, 555), (860, 565), (920, 570))
  draw.line(P(655, 435), P(700, 500), stroke: 2.6pt + black)
  draw.line(P(700, 500), P(760, 530), P(820, 550), P(880, 560), P(940, 565), stroke: 2.6pt + black)
  // 髓鞘节段（灰色圆角块，沿轴突曲线放置）
  let segs = ((690, 480), (750, 520), (810, 545), (870, 558))
  for (sx, sy) in segs {
    draw.rect(P(sx, sy - 24), P(sx + 44, sy + 32), radius: 0.16, fill: rgb("#b9b9b9"), stroke: 1.6pt + black)
  }
  // 轴突末梢（右侧分支）
  for (dx, dy) in ((30, -40), (50, -60), (60, -10), (70, 20), (55, 55), (25, 65)) {
    draw.bezier(P(920, 565), P(960, 560), P(940, 555), P(955, 555), stroke: 2pt + black)
    draw.line(P(965, 560), P(990 + dx, 560 + dy), stroke: 1.9pt + black)
    draw.line(P(990 + dx, 560 + dy), P(1010 + dx, 560 + dy - 12), stroke: 1.6pt + black)
    draw.line(P(990 + dx, 560 + dy), P(1005 + dx, 560 + dy + 14), stroke: 1.6pt + black)
  }

  // ---------- 电极 ----------
  // 参考电极（黑色锥形，左侧，插入组织）
  draw.line(..(P(300, 160), P(345, 160), P(350, 320), P(335, 320)), close: true, fill: black, stroke: 1pt + black)
  // 记录电极（右侧，插入胞体）
  draw.line(..(P(560, 160), P(605, 160), P(580, 420), P(565, 420)), close: true, fill: black, stroke: 1pt + black)

  // ---------- 标签 ----------
  T(P(210, 40), [参考], size: 12pt)
  T(P(210, 68), [电极], size: 12pt)
  T(P(700, 40), [记录], size: 12pt)
  T(P(700, 68), [电极], size: 12pt)
})
