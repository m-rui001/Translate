// =====================================================================
// 图 11.24 —— 竖直管壳式设备（管束、折流板与壳程进出口）剖视示意
// 原图：figures/fig11-24.png（412×1814）
// 说明：原图为窄条裁切图，保留可见的壳体、管板、管束、折流板、
//       进出口箭头及边缘被裁切的文字片段。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 412
#let H = 1814
#let wcm = 6.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.4pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部封头与管箱 =================
  curve(((50, 110), (55, 75), (90, 42), (150, 28), (230, 28), (290, 42), (325, 75), (330, 110)),
    stroke: st(ink, 3.0pt))
  // 管箱侧壁
  draw.line(P(50, 110), P(50, 275), stroke: st(ink, 3.0pt))
  draw.line(P(330, 110), P(330, 275), stroke: st(ink, 3.0pt))
  // 管箱进出口接管（右侧）
  rect(330, 60, 390, 125, fill: white, stroke: st(ink, 3.0pt))
  rect(330, 180, 380, 245, fill: white, stroke: st(ink, 3.0pt))
  // 接管箭头
  arr((410, 170), (345, 170), t: 2.0pt, scale: 0.7)
  // 管箱下法兰（管板）
  rect(42, 270, 338, 300, fill: white, stroke: st(ink, 3.2pt))
  for i in range(0, 24) {
    draw.circle(P(60 + i * 11.5, 285), radius: 3.2 * u, fill: ink, stroke: none)
  }

  // ================= 管束与折流板 =================
  // 壳体两侧
  draw.line(P(42, 300), P(42, 1330), stroke: st(ink, 3.4pt))
  draw.line(P(338, 300), P(338, 1330), stroke: st(ink, 3.4pt))
  // 管子（竖直细线）
  for i in range(0, 13) {
    let xx = 62 + i * 22
    draw.line(P(xx, 300), P(xx, 1290), stroke: st(ink, 1.6pt))
  }
  // 折流板（横向短粗线，交错布置）
  let baf = ((400, 0, 6), (500, 1, 5), (600, 0, 6), (690, 1, 7), (820, 0, 8), (900, 1, 7),
    (1010, 0, 9), (1110, 1, 8), (1280, 0, 9))
  for (yy, side, cnt) in baf {
    let xs = ()
    if side == 0 {
      // 折流板从左侧伸入
      for j in range(0, cnt) {
        xs.push(62 + j * 22)
      }
      for xx in xs {
        pl(((xx - 4, yy), (xx + 18, yy)), stroke: st(ink, 4.6pt))
      }
    } else {
      for j in range(cnt - 1, -1, step: -1) {
        let xx = 62 + j * 22 + 180
        // 从右侧伸入（示意右侧若干管）
        if xx < 335 {
          pl(((xx - 4, yy), (xx + 18, yy)), stroke: st(ink, 4.6pt))
        }
      }
      // 至少画右侧短段
      pl(((250, yy), (338, yy)), stroke: st(ink, 4.6pt))
    }
  }

  // 右侧接管（壳程）
  rect(338, 330, 385, 390, fill: white, stroke: st(ink, 3.0pt))
  rect(338, 440, 390, 500, fill: white, stroke: st(ink, 3.0pt))
  // 左侧接管
  rect(25, 1155, 42, 1225, fill: white, stroke: st(ink, 3.0pt))
  arr((5, 1190), (70, 1190), t: 2.2pt, scale: 0.7)
  // 下法兰
  rect(42, 1290, 338, 1340, fill: white, stroke: st(ink, 3.2pt))
  for i in range(0, 24) {
    draw.circle(P(60 + i * 11.5, 1315), radius: 3.2 * u, fill: ink, stroke: none)
  }

  // ================= 下部腔体 =================
  draw.line(P(50, 1340), P(50, 1650), stroke: st(ink, 3.0pt))
  draw.line(P(330, 1340), P(330, 1650), stroke: st(ink, 3.0pt))
  curve(((50, 1650), (60, 1720), (110, 1765), (190, 1780), (270, 1765), (320, 1720), (330, 1650)),
    stroke: st(ink, 3.0pt))
  // 底部支座与接管
  rect(100, 1780, 130, 1810, fill: white, stroke: st(ink, 2.6pt))
  rect(250, 1780, 280, 1810, fill: white, stroke: st(ink, 2.6pt))
  // 内部斜线
  draw.line(P(70, 1450), P(250, 1610), stroke: st(ink, 2.6pt))
  // 手孔/人孔（左侧）
  rect(25, 1490, 50, 1530, fill: white, stroke: st(ink, 2.6pt))

  // ================= 被裁切的文字片段 =================
  txt(5, 1435, [ce], size: 8pt, anchor: "west")
  txt(365, 1345, [$P$], size: 8pt)
  txt(365, 1435, [$f$], size: 8pt)
})
