// =====================================================================
// 图 1.15 —— 黑体单色辐射力随波长与温度的变化（实测与计算对比）
// 原图：figures/fig01-15.png（908×1536 px）
// 说明：多条温度曲线为按原图峰位/形状的示意重绘；标注点交替使用
//       “×”实测与“⊙”计算记号。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 10
#let Hpx = 1536
#let u = W / 908
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

// 绘图区：波长 λ∈[0.8,6.6] → x∈[185,760]；辐射力 ∈[0,140] → y∈[1330,70]
#let xl(l) = 185 + (l - 0.8) / 5.8 * 575
#let yp(v) = 1330 - v / 140 * 1260

// 绘制一条黑体谱线（给定峰值波长 lm 与峰值强度 pm）
#let spectrum(lm, pm) = {
  let pts = ()
  for i in range(41) {
    let l = 0.85 + i / 40 * 5.6
    // 经验谱形：短波陡升、长波缓慢下降
    let v = pm * (calc.pow(l / lm, -5)) * calc.exp(4.965 * (1 - lm / l))
    if v > 140 { v = 140 }
    pts.push(P(xl(l), yp(v)))
  }
  draw.line(..pts, stroke: 1.8pt)
}

// 在谱线上点缀实测(×)与计算(⊙)标记
#let marks(lm, pm) = {
  for i in range(6) {
    let l = lm * (0.72 + i * 0.22)
    let v = pm * (calc.pow(l / lm, -5)) * calc.exp(4.965 * (1 - lm / l))
    if v < 0 { v = 0 }
    let x = xl(calc.min(l, 6.4))
    let y = yp(calc.min(v, 138))
    if i == 0 {
      draw.content(P(x, y), text(size: fs(18))[×], anchor: "center")
    } else if i == 1 {
      draw.circle(P(x, y), radius: 5.5 * u * 1cm, stroke: 1.2pt)
      draw.circle(P(x, y), radius: 2 * u * 1cm, fill: black, stroke: none)
    } else {
      draw.content(P(x, y), text(size: fs(18))[×], anchor: "center")
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(908, 1536), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(185, 1330), P(185, 70), stroke: 2pt)
  draw.line(P(185, 1330), P(780, 1330), stroke: 2pt)
  draw.line(P(185, 70), P(177, 88), stroke: 2pt)
  draw.line(P(185, 70), P(193, 88), stroke: 2pt)
  draw.line(P(780, 1330), P(760, 1322), stroke: 2pt)
  draw.line(P(780, 1330), P(760, 1338), stroke: 2pt)

  // 纵轴刻度 10..130
  for vi in range(13) {
    let v = (vi + 1) * 10
    draw.line(P(175, yp(v)), P(190, yp(v)), stroke: 1.2pt)
    draw.content(P(165, yp(v)), text(size: fs(21))[#v], anchor: "east")
  }
  // 横轴刻度 1..6
  for l in range(1, 7) {
    draw.line(P(xl(l), 1330), P(xl(l), 1315), stroke: 1.2pt)
    draw.content(P(xl(l), 1355), text(size: fs(22))[#l], anchor: "center")
  }

  // 纵轴标题（旋转）
  draw.content(P(55, 620), rotate(-90deg, reflow: true, text(size: fs(33))[单色辐射力]), anchor: "center")
  draw.content(P(555, 1385), text(size: fs(33))[波长（μm）], anchor: "center")

  // 各温度谱线
  spectrum(2.05, 135)
  spectrum(2.35, 72)
  spectrum(2.75, 34)
  spectrum(2.90, 17)
  spectrum(3.05, 10.5)
  spectrum(3.25, 6.5)
  spectrum(3.65, 4.0)
  marks(2.05, 135)
  marks(2.35, 72)
  marks(2.75, 34)
  marks(2.90, 17)

  // 温度标签
  draw.content(P(360, 445), text(size: fs(22))[1646°], anchor: "west")
  draw.content(P(360, 480), text(size: fs(19))[(1653°)], anchor: "west")
  draw.content(P(395, 830), text(size: fs(22))[1449°], anchor: "west")
  draw.content(P(430, 1095), text(size: fs(22))[1259°], anchor: "west")
  draw.content(P(490, 1205), text(size: fs(22))[1095°], anchor: "west")
  draw.content(P(530, 1250), text(size: fs(22))[998°], anchor: "west")
  draw.content(P(560, 1290), text(size: fs(20))[904°], anchor: "west")
  draw.content(P(620, 1320), text(size: fs(20))[723°], anchor: "west")

  // 标题与图例
  draw.content(P(620, 415), text(size: fs(36))[黑体], anchor: "center")
  draw.content(P(600, 640), text(size: fs(28))[× × ×  Observed data], anchor: "west")
  draw.content(P(600, 675), text(size: fs(28))[⊙ ⊙ ⊙ 计算值], anchor: "west")

  // 可见光范围标注（左下角）
  draw.line(P(185, 1415), P(205, 1415), stroke: 1.6pt)
  draw.line(P(185, 1375), P(185, 1450), stroke: 1.6pt)
  draw.line(P(205, 1375), P(205, 1450), stroke: 1.6pt)
  draw.line(P(205, 1415), P(240, 1415), stroke: 1.6pt)
  draw.line(P(240, 1415), P(222, 1408), stroke: 1.6pt)
  draw.line(P(240, 1415), P(222, 1422), stroke: 1.6pt)
  draw.content(P(250, 1415), text(size: fs(29))[可见光大致范围], anchor: "west")
})
