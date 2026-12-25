// ============================================================
//  图：皮节（FoN_OER_24-3_Dermatomes，1281x~700）
//  左：人体正面与背面，按脊髓节段着色（颈段绿、胸段紫、腰段蓝、骶段橙）；
//  右：脑与脊髓侧面，分段括号标示 Cervical/Thoracic/Lumbar/Sacral。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 700 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 正面人体轮廓
#let human-front(cx) = {
  let oc = 1.8pt + black
  // 头
  draw.circle(P(cx, 110), radius: 42 * u, fill: white, stroke: oc)
  // 颈
  draw.line(P(cx - 18, 148), P(cx - 22, 180), stroke: oc)
  draw.line(P(cx + 18, 148), P(cx + 22, 180), stroke: oc)
  // 躯干
  draw.line(..(P(cx - 22, 180), P(cx - 70, 200), P(cx - 75, 320), P(cx - 70, 430), P(cx - 60, 500), P(cx, 510), P(cx + 60, 500), P(cx + 70, 430), P(cx + 75, 320), P(cx + 70, 200), P(cx + 22, 180)), close: true, fill: white, stroke: oc)
  // 手臂
  draw.line(..(P(cx - 70, 200), P(cx - 115, 280), P(cx - 130, 380), P(cx - 120, 440), P(cx - 98, 435), P(cx - 98, 380), P(cx - 82, 290), P(cx - 75, 320)), close: true, fill: white, stroke: oc)
  draw.line(..(P(cx + 70, 200), P(cx + 115, 280), P(cx + 130, 380), P(cx + 120, 440), P(cx + 98, 435), P(cx + 98, 380), P(cx + 82, 290), P(cx + 75, 320)), close: true, fill: white, stroke: oc)
  // 双腿
  draw.line(..(P(cx - 60, 500), P(cx - 72, 590), P(cx - 66, 670), P(cx - 40, 675), P(cx - 30, 590), P(cx - 4, 510)), close: true, fill: white, stroke: oc)
  draw.line(..(P(cx + 60, 500), P(cx + 72, 590), P(cx + 66, 670), P(cx + 40, 675), P(cx + 30, 590), P(cx + 4, 510)), close: true, fill: white, stroke: oc)
}
// 背面人体轮廓
#let human-back(cx) = {
  human-front(cx)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 700), fill: white, stroke: none)

  // ---------- 左：正面人体 ----------
  let f = 230
  human-front(f)
  // 着色：右侧头颈部绿色（C2-C3）
  draw.rect(P(f, 70), P(f + 42, 160), fill: rgb("#4faa4f").transparentize(30%), stroke: none)
  // 肩臂绿色（C5-T1）
  draw.line(..(P(f - 70, 200), P(f - 115, 280), P(f - 130, 380), P(f - 120, 440), P(f - 98, 435), P(f - 98, 380), P(f - 82, 290), P(f - 75, 320)), close: true, fill: rgb("#4faa4f").transparentize(30%), stroke: none)
  draw.line(..(P(f + 70, 200), P(f + 115, 280), P(f + 130, 380), P(f + 120, 440), P(f + 98, 435), P(f + 98, 380), P(f + 82, 290), P(f + 75, 320)), close: true, fill: rgb("#4faa4f").transparentize(30%), stroke: none)
  // 胸部紫色（T2-T12），横向分节条纹
  for i in range(7) {
    let y = 225 + i * 24
    draw.rect(P(f - 68 + i * 2, y), P(f + 68 - i * 2, y + 20), fill: rgb("#8a6aa8").transparentize(28%), stroke: 0.8pt + DGRAY, radius: 0.04)
  }
  // 腰腹蓝色（L1-L5）
  draw.line(..(P(f - 66, 405), P(f + 66, 405), P(f + 60, 500), P(f + 4, 510), P(f - 60, 500)), close: true, fill: rgb("#3f8fd0").transparentize(30%), stroke: none)
  // 臀部中央黄色与下肢蓝色、脚橙色
  draw.circle(P(f, 470), radius: 0.12, fill: rgb("#f0c040"), stroke: 0.8pt + DGRAY)
  for s in (-1, 1) {
    draw.line(..(P(f + s * 58, 500), P(f + s * 72, 590), P(f + s * 66, 670), P(f + s * 40, 675), P(f + s * 30, 590), P(f + s * 4, 510)), close: true, fill: rgb("#3f8fd0").transparentize(30%), stroke: none)
    draw.rect(P(f + s * 40 - 12, 640), P(f + s * 40 + 12, 678), fill: rgb("#f0a030").transparentize(25%), stroke: 0.8pt + DGRAY)
  }
  // 重描轮廓
  human-front(f)

  // ---------- 中：背面人体 ----------
  let b = 480
  human-back(b)
  // 后脑/颈绿色，背上部绿色，胸段紫、腰段蓝、脚橙
  draw.rect(P(b - 42, 70), P(b + 42, 160), fill: rgb("#4faa4f").transparentize(30%), stroke: none)
  draw.rect(P(b - 72, 180), P(b + 72, 300), fill: rgb("#a8c84f").transparentize(35%), stroke: none)
  for i in range(7) {
    let y = 300 + i * 20
    draw.rect(P(b - 68 + i, y), P(b + 68 - i, y + 17), fill: rgb("#8a6aa8").transparentize(28%), stroke: 0.8pt + DGRAY, radius: 0.04)
  }
  draw.line(..(P(b - 66, 450), P(b + 66, 450), P(b + 60, 500), P(b + 4, 510), P(b - 60, 500)), close: true, fill: rgb("#3f8fd0").transparentize(30%), stroke: none)
  for s in (-1, 1) {
    draw.line(..(P(b + s * 58, 500), P(b + s * 72, 590), P(b + s * 66, 670), P(b + s * 40, 675), P(b + s * 30, 590), P(b + s * 4, 510)), close: true, fill: rgb("#3f8fd0").transparentize(30%), stroke: none)
    draw.rect(P(b + s * 40 - 12, 640), P(b + s * 40 + 12, 678), fill: rgb("#f0a030").transparentize(25%), stroke: 0.8pt + DGRAY)
  }
  human-back(b)

  // ---------- 右：脑与脊髓 ----------
  draw.circle(P(760, 95), radius: (62 * u, 50 * u), fill: white, stroke: 2pt + black)
  draw.circle(P(795, 130), radius: 24 * u, fill: rgb("#c9c9c9"), stroke: 1.2pt + black)
  for i in range(4) {
    draw.bezier(P(715, 80 + i * 12), P(770, 72 + i * 12), P(735, 76 + i * 12), P(760, 70 + i * 12), stroke: 0.9pt + black)
  }
  // 脊髓弯曲向下
  draw.bezier(P(760, 145), P(790, 260), P(770, 200), P(800, 290), stroke: 18pt + rgb("#f0e6d2"))
  draw.bezier(P(790, 260), P(800, 420), P(800, 330), P(805, 380), stroke: 18pt + rgb("#f0e6d2"))
  draw.bezier(P(800, 420), P(770, 580), P(785, 500), P(775, 550), stroke: 18pt + rgb("#f0e6d2"))
  // 各段色块
  for i in range(7) {
    draw.rect(P(775 + i * 2 - 3, 175 + i * 20), P(775 + i * 2 + 22, 175 + i * 20 + 16), fill: rgb("#4faa4f"), stroke: 0.8pt + DGRAY, radius: 0.03)
  }
  for i in range(11) {
    draw.rect(P(792 + i * 1.2 - 3, 320 + i * 22), P(792 + i * 1.2 + 22, 320 + i * 22 + 18), fill: rgb("#8a7a9a"), stroke: 0.8pt + DGRAY, radius: 0.03)
  }
  for i in range(5) {
    draw.rect(P(800 - i * 3 - 3, 565 + i * 20), P(800 - i * 3 + 24, 565 + i * 20 + 17), fill: rgb("#4a9fd8"), stroke: 0.8pt + DGRAY, radius: 0.03)
  }
  for i in range(4) {
    draw.rect(P(788 - i * 3 - 3, 668 + i * 12), P(788 - i * 3 + 20, 668 + i * 12 + 10), fill: rgb("#e8a03a"), stroke: 0.8pt + DGRAY, radius: 0.02)
  }
  // 分段括号与标签
  let br(x, y1, y2, lbl, sub) = {
    draw.line(P(x, y1), P(x + 26, y1), stroke: 1.4pt + black)
    draw.line(P(x, y1), P(x, y2), stroke: 1.4pt + black)
    draw.line(P(x, y2), P(x + 26, y2), stroke: 1.4pt + black)
    T(P(x + 40, (y1 + y2) / 2), lbl, size: 11.5pt, anchor: "start")
    T(P(x + 40, (y1 + y2) / 2 + 30), sub, size: 11.5pt, anchor: "start")
  }
  br(840, 175, 300, [颈段], [(C1-C8)])
  br(850, 320, 515, [胸段], [(T1-T12)])
  br(850, 560, 660, [腰段], [(L1-L5)])
  br(830, 665, 720, [骶段], [(S1-S5)])
})
