// 图 2.14：四联频率响应图（相对功率、相对速度响应与相位随频率比 f/f_o 的变化）
#set page(width: 14cm, height: 15.2cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1080
#let H = 1010
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 左上：相对功率 =====
  draw.line(P(105, 1000), P(105, 385), stroke: 1.6pt + ink)
  draw.line(P(240, 1000), P(240, 385), stroke: 1.4pt + ink)
  // 曲线
  let pw = range(0, 351).map(i => {
    let x = 100 + i
    let yv = 400 + 600 * (1 - calc.exp(-calc.pow((x - 240) / 120, 2)))
    P(x, yv)
  })
  draw.line(..pw, stroke: 2.4pt + ink)
  // 水平参考线与虚线
  for (y, lab) in ((400, "1.0"), (700, "0.5"), (1000, "0.0")) {
    draw.line(P(105, y), P(440, y), stroke: 0.9pt + luma(150))
    draw.content(P(248, if lab == "0.0" { 964 } else { y }), anchor: "west", text(size: 15pt, fill: ink)[#lab])
  }
  draw.line(P(130, 700), P(130, 1000), stroke: (paint: ink, thickness: 1.4pt, dash: (5pt, 4pt)))
  draw.line(P(350, 700), P(350, 1000), stroke: (paint: ink, thickness: 1.4pt, dash: (5pt, 4pt)))
  draw.content(P(130, 1050), anchor: "center", text(size: 16pt, style: "italic", fill: ink)[$f_-$])
  draw.content(P(240, 1050), anchor: "center", text(size: 16pt, style: "italic", fill: ink)[$f_o$])
  draw.content(P(350, 1050), anchor: "center", text(size: 16pt, style: "italic", fill: ink)[$f_+$])
  draw.content(P(30, 650), anchor: "center", text(size: 16pt, fill: ink, rotate(-90deg, reflow: true)[相对功率]))
  draw.content(P(240, 1104), anchor: "center", text(size: 16pt, fill: ink)[频率比（$f \/ f_o$）])

  // ===== 右上：相对速度响应 =====
  draw.line(P(530, 305), P(1060, 305), stroke: 1.6pt + ink)
  draw.line(P(828, 305), P(828, 50), stroke: 1.2pt + luma(150))
  // 三条共振曲线
  let resp(x0, amp, gam) = range(0, 501).map(i => {
    let x = 540 + i
    let yv = 305 - amp / (1 + calc.pow((x - x0) / gam, 2))
    P(x, yv)
  })
  draw.line(..resp(828, 230, 16), stroke: (paint: ink, thickness: 1.6pt, dash: (3pt, 3pt)))
  draw.line(..resp(828, 160, 34), stroke: 2.2pt + ink)
  draw.line(..resp(828, 100, 62), stroke: (paint: ink, thickness: 2pt, dash: (9pt, 6pt)))
  // 纵轴标签（与原图一致：1、5、25 三个刻度）
  draw.content(P(800, 300), anchor: "east", text(size: 14pt, fill: ink)[1])
  draw.content(P(800, 155), anchor: "east", text(size: 14pt, fill: ink)[5])
  draw.content(P(800, 82), anchor: "east", text(size: 14pt, fill: ink)[25])
  draw.content(P(505, 185), anchor: "center", text(size: 16pt, fill: ink, rotate(-90deg, reflow: true)[相对速度响应]))
  draw.content(P(540, 330), anchor: "center", text(size: 16pt, fill: ink)[0.3])
  draw.content(P(1035, 330), anchor: "center", text(size: 16pt, fill: ink)[3.0])
  draw.content(P(820, 362), anchor: "center", text(size: 16pt, fill: ink)[频率比（$f \/ f_o$）])

  // ===== 右下：相位响应 =====
  let y0 = 745
  draw.line(P(500, y0), P(1078, y0), stroke: 1.2pt + luma(150))
  draw.line(P(800, 1005), P(800, 475), stroke: 1.2pt + luma(150))
  for v in (-100, -80, -60, -40, -20, 0, 20, 40, 60, 80, 100) {
    let y = y0 - v * 2.6
    draw.line(P(792, y), P(808, y), stroke: 1.2pt + ink)
    draw.content(P(780, y), anchor: "east", text(size: 14pt, fill: ink)[#v])
  }
  // 三种 Q 值的相位曲线
  let phase(Q, dash) = {
    let pts = range(0, 576).map(i => {
      let x = 500 + i
      let r = 0.3 + (x - 500) / 575 * 2.7
      let zeta = 1 / (2 * Q)
      // 相位约定：r<1 时为负，共振处为 0，r>1 时为正（与原图一致）
      let dval = -calc.atan(2 * zeta * r / (1 - r * r)) / 1deg
      P(x, y0 - dval * 2.6)
    })
    draw.line(..pts, stroke: (paint: ink, thickness: 2pt, dash: dash))
  }
  phase(30, (3pt, 3pt))
  phase(6, none)
  phase(1.3, (9pt, 6pt))
  draw.content(P(690, 768), anchor: "center", text(size: 14pt, fill: ink)[0.3])
  draw.content(P(1045, 768), anchor: "center", text(size: 14pt, fill: ink)[3.0])
  draw.content(P(690, 520), anchor: "center", text(size: 14pt, fill: ink, rotate(-90deg, reflow: true)[相位（度）]))
  draw.content(P(940, 840), anchor: "center", text(size: 15pt, fill: ink)[频率比（$f \/ f_o$）])
})
