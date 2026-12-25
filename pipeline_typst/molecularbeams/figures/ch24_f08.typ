// 图 24.08　不同偏转角下分子束横向位移与飞行时间的二维分布
// 五个并列面板：−1.0、−0.5、0、+0.5、+1.0 mrad。
// 原图为二维热图（蓝—绿—黄），此处以矢量色带 + 黄绿色亮斑作示意性重绘，
// 坐标轴、刻度、标题与原图一致；原图 1461×326 px。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1461
#let H = 326
#let w-cm = 14.6
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.4pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

// 五个面板的左右边界（像素）
#let panels = ((99, 322), (374, 602), (654, 880), (932, 1159), (1212, 1433))
// 标题与亮斑条纹斜率（y 随 x 的变化）
#let titles = ("−1.0 mrad", "−0.5 mrad", "0 mrad", "+0.5 mrad", "+1.0 mrad")
#let slopes = (0.0068, 0.0063, -0.0091, -0.0061, -0.0073)
// 各面板亮斑中心的相对 x 位置（约每 58 px 一个）
#let blobs = (
  (28, 85, 142, 199),
  (28, 85, 142, 199),
  (28, 85, 142, 199),
  (28, 85, 142, 199),
  (28, 85, 142, 199),
)

// 以多边形折线逼近椭圆（CeTZ 0.5.3 无 draw.ellipse）
#let ell(cx, cy, rx, ry, fill) = {
  let pts = ()
  for k in range(0, 36) {
    let a = k * 10deg
    pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: none)
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 逐面板绘制示意热图
  for i in range(0, 5) {
    let (x0, x1) = panels.at(i)
    let sl = slopes.at(i)
    let yc = 158 // 亮带中心基线（绝对 y）
    // 裁剪到面板的矩形：直接用分层色带并限制在面板内
    draw.rect(P(x0, 50), P(x1, 70), fill: rgb("#31579f"), stroke: none)
    draw.rect(P(x0, 70), P(x1, 86), fill: rgb("#2e6fb3"), stroke: none)
    draw.rect(P(x0, 86), P(x1, 104), fill: rgb("#2e8dc8"), stroke: none)
    draw.rect(P(x0, 104), P(x1, 126), fill: rgb("#2aa2c4"), stroke: none)
    // 中间黄绿色带（亮斑所在层次）
    draw.rect(P(x0, 126), P(x1, 190), fill: rgb("#c7c969"), stroke: none)
    // 黄绿色带上下缘过渡
    draw.rect(P(x0, 126), P(x1, 132), fill: rgb("#6db68b"), stroke: none)
    draw.rect(P(x0, 184), P(x1, 190), fill: rgb("#69b58d"), stroke: none)
    draw.rect(P(x0, 190), P(x1, 206), fill: rgb("#2e8dc8"), stroke: none)
    draw.rect(P(x0, 206), P(x1, 224), fill: rgb("#2e6ab0"), stroke: none)
    draw.rect(P(x0, 224), P(x1, 242), fill: rgb("#2f539e"), stroke: none)

    // 亮斑：外层绿色晕、黄色亮区、中心橙黄热斑
    for bx in blobs.at(i) {
      let cx = x0 + bx
      let cy = yc + sl * (bx - 110) + calc.rem(bx * 0.7, 3) - 1.5
      // 最右/最左的亮斑按面板边界收窄，保证不越界
      let rx = calc.min(27, calc.min(bx - 1, (x1 - x0) - bx - 1))
      ell(cx, cy, rx, 22, rgb("#79c179"))
      ell(cx, cy + 1, rx - 5, 15, rgb("#ecd148"))
      ell(cx, cy + 1, rx - 16, 7, rgb("#f7b934"))
    }

    // 细微纹理：沿条纹方向的短线段，模拟探测器噪声
    for k in range(0, 46) {
      let rx = x0 + 6 + calc.rem(k * 37.7 + i * 13.1, 205)
      let ry = 56 + calc.rem(k * 53.3 + i * 29.7, 180)
      draw.line(P(rx, ry), P(rx + 3, ry + 0.5), stroke: 0.35pt + rgb("#ffffff30"))
      draw.line(P(rx + 5, ry + 9), P(rx + 8, ry + 9.5), stroke: 0.35pt + rgb("#00000030"))
    }

    // 底部横轴、刻度与刻度标签
    draw.line(P(x0, 242), P(x1, 242), stroke: 0.8pt + rgb("#222222"))
    for (lx, s) in ((0, "0"), (400, "400"), (800, "800")) {
      let tx = x0 + lx * (x1 - x0) / 1000
      draw.line(P(tx, 242), P(tx, 252), stroke: 0.7pt + rgb("#222222"))
      draw.content(P(tx, 264), text(size: 8.4pt)[#s])
    }
    // 左侧 y 轴刻度（仅第一个面板画数字与刻度）
    if i == 0 {
      for (ty, s) in ((242, "0"), (184, "10"), (126, "20"), (68, "30")) {
        draw.line(P(x0, ty), P(x0 - 10, ty), stroke: 0.7pt + rgb("#222222"))
        draw.content(P(72, ty + 1), text(size: 8.4pt)[#s])
      }
    }
    // 面板标题
    draw.content(P((x0 + x1) / 2, 23), text(size: 9.8pt, weight: "bold")[#titles.at(i)])
  }

  // 公共坐标轴标题
  draw.content(P(700, 300), text(size: 8.8pt, weight: "bold")[横向位移 [nm]])
  draw.content(P(16, 146), text(size: 8.8pt, weight: "bold", rotate(-90deg, reflow: true)[飞行时间 [ms]]))
})
