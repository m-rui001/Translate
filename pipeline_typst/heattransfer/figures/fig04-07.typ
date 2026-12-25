// =====================================================================
// 图 4.7 —— 剑龙（Stegosaurus）背板：自然系统中的扩展表面（肋片）
// 原图：figures/fig04-07.png（908×1417 px）
// 说明：版画风格恐龙用灰阶矢量线条/块面示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 10
#let Hpx = 1417
#let u = W / 908
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(908, 1417), fill: white, stroke: none)

  // 地面阴影
  for i in range(40) {
    let x = 180 + i * 14
    draw.line(P(x, 1300 + calc.rem(i, 3) * 4), P(x + 10, 1310 + calc.rem(i, 2) * 3), stroke: 1pt)
  }

  // ---------- 背板（两排三角形板） ----------
  // 轮廓为三角形，内部排线
  let plates = (
    (150, 420, 120, 190), (230, 380, 110, 180), (320, 350, 100, 170),
    (420, 330, 100, 160), (520, 310, 90, 150), (620, 300, 80, 140),
  )
  for p in plates {
    let x = p.at(0)
    let y = p.at(1)
    let w = p.at(2)
    let h = p.at(3)
    draw.line(P(x - w / 2, y), P(x + w / 2, y), P(x - w * 0.15, y - h), close: true, fill: rgb("#dcdcdc"), stroke: 1.8pt)
    // 内部纹理线
    for k in range(6) {
      draw.line(P(x - w * 0.35 + k * w * 0.12, y - h * 0.15), P(x - w * 0.1 + k * w * 0.1, y - h * 0.8), stroke: 0.8pt)
    }
  }

  // ---------- 身体（大椭圆团块 + 排线阴影） ----------
  let body = (
    P(190, 620), P(240, 520), P(360, 480), P(520, 490), P(620, 560),
    P(660, 680), P(640, 820), P(560, 900), P(420, 920), P(280, 880), P(200, 760),
  )
  draw.line(..body, close: true, fill: rgb("#bdbdbd"), stroke: 2pt, curve: "catmull-rom")
  // 身体鳞片排线
  for i in range(18) {
    let x = 230 + i * 22
    draw.line(P(x, 550), P(x + 35, 880), stroke: 0.8pt)
  }
  for j in range(8) {
    draw.line(P(220, 600 + j * 35), P(630, 560 + j * 30), stroke: 0.8pt)
  }

  // ---------- 头（左下） ----------
  draw.line(..(P(170, 1010), P(240, 960), P(330, 980), P(360, 1060), P(320, 1140), P(230, 1170), P(150, 1120), P(120, 1060)), close: true, fill: rgb("#e0e0e0"), stroke: 2pt, curve: "catmull-rom")
  // 嘴线与眼
  draw.line(P(130, 1100), P(250, 1120), stroke: 1.8pt)
  draw.circle(P(250, 1040), radius: 8 * u * 1cm, fill: black, stroke: none)
  draw.circle(P(250, 1040), radius: 16 * u * 1cm, fill: none, stroke: 1.2pt)
  // 颈部连接
  draw.line(..(P(300, 980), P(330, 900), P(300, 860)), stroke: 2pt, curve: "catmull-rom")
  draw.line(..(P(360, 1060), P(400, 920), P(380, 880)), stroke: 2pt, curve: "catmull-rom")
  // 颈部横纹
  for i in range(5) {
    draw.line(P(310 + i * 6, 920 - i * 12), P(360 + i * 5, 930 - i * 12), stroke: 1pt)
  }

  // ---------- 腿（4 条柱状） ----------
  let leg(x, y0, y1, w) = {
    draw.line(..(P(x - w / 2, y0), P(x - w / 2 - 10, y1 - 60), P(x - w / 2 - 5, y1)), stroke: 2pt)
    draw.line(..(P(x + w / 2, y0), P(x + w / 2 + 10, y1 - 60), P(x + w / 2 + 5, y1)), stroke: 2pt)
    // 脚趾
    for k in range(3) {
      draw.line(P(x - w / 2 + k * w / 3, y1), P(x - w / 2 + k * w / 3 - 6, y1 + 18), stroke: 1.6pt)
    }
  }
  leg(240, 860, 1260, 55)
  leg(360, 880, 1280, 60)
  leg(520, 900, 1270, 58)
  leg(620, 820, 1240, 55)
  // 腿排线
  for i in range(6) {
    draw.line(P(230 + i * 6, 950 + i * 40), P(270 + i * 5, 940 + i * 40), stroke: 0.8pt)
    draw.line(P(500 + i * 6, 980 + i * 40), P(540 + i * 5, 970 + i * 40), stroke: 0.8pt)
  }

  // ---------- 尾巴（右侧上翘，带尖刺） ----------
  draw.line(..(P(650, 760), P(760, 700), P(850, 640), P(880, 560), P(850, 500)), stroke: 3pt, curve: "catmull-rom")
  draw.line(..(P(660, 840), P(770, 780), P(870, 700), P(900, 610), P(880, 540)), stroke: 3pt, curve: "catmull-rom")
  // 尾刺
  for i in range(4) {
    let x = 820 + i * 16
    let y = 560 - i * 40
    draw.line(P(x, y), P(x + 55, y - 30), stroke: 2.4pt)
  }
})
