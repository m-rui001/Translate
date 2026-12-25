// 图 21.3 森林景观干扰的时空累积示意（四层透视平面：时间 1、2、3 与累积干扰）
// 原图 1083×1274 px；各层斑块为按原图位置/颜色重绘的矢量示意
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1083
#let PH = 1274
#let W = 11cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 12pt, lang: "zh", region: "cn")

// 斑块：不规则椭圆多边形
#let blob(cx, cy, rx, ry, fill, seed: 0, hatch: false) = {
  let pts = ()
  for k in range(28) {
    let a = 2 * calc.pi * k / 28
    let wob = 1 + 0.16 * calc.sin(a * 3 + seed) + 0.08 * calc.cos(a * 5 + seed * 2)
    pts.push(P(cx + rx * wob * calc.cos(a), cy + ry * wob * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: if hatch { 0.8pt + rgb("#333333") } else { none })
  if hatch {
    // 简单斜线纹：在斑块内画若干短线
    let n = 14
    for i in range(n) {
      let t = -ry + 2 * ry * (i + 0.5) / n
      if calc.abs(t) < ry * 0.86 {
        let hw = rx * calc.sqrt(1 - (t / ry) * (t / ry)) * 0.8
        draw.line(P(cx - hw, cy + t), P(cx + hw, cy + t - hw * 0.2),
          stroke: 0.7pt + rgb("#333333"))
      }
    }
  }
}

// 一层平面：四角 + 白色底 + 黑边
#let plane(y0) = {
  // 角点 (TL, TR, BR, BL)
  let tl = (300, y0)
  let tr = (990, y0 - 90)
  let br = (1075, y0 - 5)
  let bl = (385, y0 + 85)
  draw.line(P(tl.at(0), tl.at(1)), P(tr.at(0), tr.at(1)), P(br.at(0), br.at(1)),
    P(bl.at(0), bl.at(1)), close: true, fill: white, stroke: 1.8pt + rgb("#111111"))
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  let ys = (130, 405, 680, 1035)

  // 竖向点划线（连接各层角点）
  let dashdot = (paint: rgb("#222222"), thickness: 1.4pt, dash: "dash-dotted")
  draw.line(P(300, ys.at(0)), P(300, ys.at(3)), stroke: dashdot)
  draw.line(P(668, ys.at(0) + 45), P(668, ys.at(3) + 70), stroke: dashdot)
  draw.line(P(1075, ys.at(0)), P(1075, ys.at(3)), stroke: dashdot)

  // ---- 第 1 层：时间 1 ----
  plane(ys.at(0))
  blob(590, 108, 130, 52, rgb("#39558C"), seed: 1)
  blob(965, 88, 45, 22, rgb("#5A7F34"), seed: 2)

  // ---- 第 2 层：时间 2 ----
  plane(ys.at(1))
  blob(540, 330, 95, 32, rgb("#B9B9B9"), seed: 3, hatch: true)
  blob(705, 388, 120, 70, rgb("#39558C"), seed: 4)
  blob(720, 328, 45, 20, rgb("#39558C"), seed: 5)
  blob(615, 448, 115, 35, rgb("#5A7F34"), seed: 6)

  // ---- 第 3 层：时间 3 ----
  plane(ys.at(2))
  blob(420, 648, 130, 50, rgb("#5A7F34"), seed: 7)
  blob(840, 620, 110, 52, rgb("#B9B9B9"), seed: 8, hatch: true)
  blob(700, 738, 58, 28, rgb("#39558C"), seed: 9)
  blob(1015, 680, 42, 24, rgb("#5A7F34"), seed: 10)

  // ---- 第 4 层：累积干扰 ----
  plane(ys.at(3))
  // 底层绿色基底
  let base = ((370, 1120), (1000, 1050), (1060, 1075), (390, 1140))
  draw.line(..base.map(p => P(p.at(0), p.at(1))), close: true,
    fill: rgb("#7FA85A"), stroke: none)
  // 浅蓝大斑块
  blob(760, 1090, 150, 55, rgb("#A9BEE8"), seed: 11)
  blob(620, 1080, 100, 45, rgb("#C4D4F0"), seed: 12)
  // 浅绿斑块
  blob(520, 1095, 110, 40, rgb("#B4D28C"), seed: 13)
  blob(900, 1090, 65, 30, rgb("#C6DDA4"), seed: 14)
  // 深蓝与深绿
  blob(570, 1120, 62, 28, rgb("#39558C"), seed: 15)
  blob(995, 1075, 45, 24, rgb("#5A7F34"), seed: 16)
  // 灰色斜线斑块（累积干扰）
  blob(790, 1058, 105, 42, rgb("#C9C9C9"), seed: 17, hatch: true)
  blob(790, 1040, 85, 30, rgb("#8C8C8C"), seed: 18, hatch: true)
  // 斜线圆斑（左下绿色斜线）
  blob(490, 1110, 42, 32, rgb("#8CBA6A"), seed: 19, hatch: true)

  // ---- 左侧文字标签 ----
  draw.content(P(150, 105), anchor: "center", text(size: 19pt)[时间 1])
  draw.content(P(150, 385), anchor: "center", text(size: 19pt)[时间 2])
  draw.content(P(150, 665), anchor: "center", text(size: 19pt)[时间 3])
  draw.content(P(110, 1000), anchor: "center", text(size: 19pt)[累积])
  draw.content(P(110, 1052), anchor: "center", text(size: 19pt)[干扰])
})
