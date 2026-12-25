// =====================================================================
// 图 15.2 —— 2020 年大堡礁生态系统近岸状况（专栏 15.1）
// 原图：figures/fig15.2.jpg（912×767 px，书内中文版）
// 环形图：水质（绿，左上）、珊瑚（橙，右上）、海草（橙，下方），
// 中心黄色圆 C 与箭头；下方“神深>>”与数据信心（4 实 1 空）；底部图例。
// 全部用 CeTZ 手绘，坐标取原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let px-w = 912
#let px-h = 767
#let u = W / px-w
#let P(x, y) = (x * u, -y * u)
#let L(v) = v * u * 1cm

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let c-ink = rgb("#222222")
#let c-green = rgb("#70ad47")
#let c-orange = rgb("#ed7d31")
#let c-yellow = rgb("#f4c21e")

// 扇形环段（极坐标采样，角度为屏幕坐标：0° 向右，顺时针）
#let ring-seg(cx, cy, r1, r2, a1, a2, col) = {
  let pts = ()
  let n = 48
  for i in range(n + 1) {
    let a = (a1 + (a2 - a1) * i / n) * 1deg
    pts.push(P(cx + r2 * calc.cos(a), cy + r2 * calc.sin(a)))
  }
  for i in range(n + 1) {
    let a = (a2 + (a1 - a2) * i / n) * 1deg
    pts.push(P(cx + r1 * calc.cos(a), cy + r1 * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: col, stroke: none)
}

// 实心三角箭头
#let tri(cx, cy, ang, size, col) = {
  let a = ang * 1deg
  let tip = (cx + size * calc.cos(a), cy + size * calc.sin(a))
  let p1 = (cx - size * 0.7 * calc.cos(a) + size * 0.7 * calc.sin(a),
            cy - size * 0.7 * calc.sin(a) - size * 0.7 * calc.cos(a))
  let p2 = (cx - size * 0.7 * calc.cos(a) - size * 0.7 * calc.sin(a),
            cy - size * 0.7 * calc.sin(a) + size * 0.7 * calc.cos(a))
  draw.line(P(tip.at(0), tip.at(1)), P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)),
    close: true, fill: col, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)

  // 环形三段（圆心 520,230，外半径 200，内半径 112）
  ring-seg(520, 230, 112, 200, 150, 270, c-green)     // 左上 水质
  ring-seg(520, 230, 112, 200, 270, 330, c-orange)    // 右上 珊瑚
  ring-seg(520, 230, 112, 200, 330, 510, c-orange)    // 底部 海草
  // 分隔白线
  for ang in (150, 270, 330) {
    let a = ang * 1deg
    draw.line(P(520 + 112 * calc.cos(a), 230 + 112 * calc.sin(a)),
      P(520 + 200 * calc.cos(a), 230 + 200 * calc.sin(a)),
      stroke: (paint: white, thickness: 3pt))
  }
  // 中心黄色圆
  draw.circle(P(520, 230), radius: L(116), fill: c-yellow, stroke: (paint: rgb("#e0a800"), thickness: 2pt))
  draw.content(P(520, 224), anchor: "center",
    text(size: 46pt, fill: white)[C])

  // 环内标签与箭头
  draw.content(P(392, 150), anchor: "center",
    text(size: 13pt, fill: white)[水质])
  tri(350, 220, -55, 11, white)
  draw.content(P(635, 205), anchor: "center", text(size: 15pt, fill: white)[珊瑚])
  tri(586, 220, -10, 8, white)
  draw.content(P(520, 356), anchor: "center", text(size: 15pt, fill: white)[海草])
  tri(500, 356, 180, 8, white)
  tri(520, 282, -90, 11, white)

  // 标题与下方
  draw.content(P(512, 24), anchor: "center", text(size: 12pt, fill: c-ink)[近岸海洋条件])
  draw.content(P(520, 548), anchor: "center", text(size: 14pt, fill: c-ink)[信心 >>])
  draw.content(P(470, 588), anchor: "center", text(size: 10pt, fill: c-ink)[数据信心])
  // 4 个实心点 + 1 个空心点
  for i in range(5) {
    let cx = 660 + i * 22
    if i < 4 {
      draw.circle(P(cx, 588), radius: L(8), fill: rgb("#222222"), stroke: none)
    } else {
      draw.circle(P(cx, 588), radius: L(8), fill: white, stroke: (paint: rgb("#222222"), thickness: 2pt))
    }
  }
  // 底部图例
  draw.content(P(8, 748), anchor: "west", text(size: 10pt, fill: c-ink)[自上次报告以来的变化:])
  draw.content(P(398, 744), anchor: "west", text(size: 10pt, fill: c-ink)[→无变化])
  draw.content(P(615, 744), anchor: "west", text(size: 10pt, fill: c-ink)[+改进])
  draw.content(P(760, 744), anchor: "west", text(size: 10pt, fill: c-ink)[+恶化])
})
