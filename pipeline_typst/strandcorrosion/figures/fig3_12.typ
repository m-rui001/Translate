// 图 3.12 不同预应力水平试件的 TG-DTG 曲线（0、0.25f_p、0.5f_p、0.75f_p）
#set page(width: 12.2cm, height: 9.45cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(12.2, 9.45)
  let m = mapper(1.45, 1.1, 9.9, 7.65, (0, 1000), (70, 100))
  axes(1.45, 1.1, 9.9, 7.65, xr: (0, 1000), yr: (70, 100), xt: (0, 100, 200, 300, 400, 500, 600, 700, 800, 900, 1000),
       yt: (70, 75, 80, 85, 90, 95, 100), xl: [温度 / °C], yl: [失重率 / %], fs: 7.0pt, yl-pos: (0.58, 4.9))
  // 右侧 DTG 副轴：范围 -3.0 ~ 0.5
  let md = mapper(1.45, 1.1, 9.9, 7.65, (0, 1000), (-3.0, 0.5))
  line((11.35, 1.1), (11.35, 8.75), stroke: 0.7pt + ink)
  for i in range(8) {
    let v = -3.0 + i * 0.5
    let py = 1.1 + (v + 3.0) / 3.5 * 7.65
    line((11.35, py), (11.28, py), stroke: 0.55pt + ink)
    content((11.45, py), anchor: "west", text(size: 6.4pt, str(v)))
  }
  content((11.95, 4.9), anchor: "center", text(size: 7.2pt, trot([DTG /（%/min）])))
  // 曲线函数：TG 失重曲线与 DTG 微分曲线
  let tg(kind) = {
    let pts = ()
    for i in range(101) {
      let x = i * 10
      let y = 99
      // 100°C 附近失水
      y -= (if kind == 0 { 4.0 } else if kind == 1 { 3.4 } else if kind == 2 { 3.0 } else { 2.2 }) * (1 - calc.exp(-x / 55))
      // 250°C 附近
      y -= (if kind == 0 { 4.2 } else if kind == 1 { 3.3 } else if kind == 2 { 3.5 } else { 3.0 }) * (1 / (1 + calc.exp(-(x - 265) / 22)))
      // 800°C 后
      y -= (if kind == 0 { 5.5 } else if kind == 1 { 5.0 } else if kind == 2 { 4.2 } else { 3.6 }) * (1 / (1 + calc.exp(-(x - 880) / 35)))
      // 细微起伏
      y += 0.12 * calc.sin(x / 37 + kind)
      pts.push((x, y))
    }
    pts
  }
  let dtg(kind) = {
    let pts = ()
    for i in range(101) {
      let x = i * 10
      // 三个峰：约 80°C、250°C、900°C 之后
      let y = 0.0
      y -= (if kind == 0 { 1.9 } else if kind == 1 { 1.7 } else if kind == 2 { 1.6 } else { 1.35 }) * calc.exp(-0.5 * ((x - 78) / 22) * ((x - 78) / 22))
      y -= (if kind == 0 { 1.7 } else if kind == 1 { 1.5 } else if kind == 2 { 1.55 } else { 1.35 }) * calc.exp(-0.5 * ((x - 255) / 25) * ((x - 255) / 25))
      y -= (if kind == 0 { 0.2 } else if kind == 1 { 0.35 } else if kind == 2 { 0.3 } else { 0.25 }) * calc.exp(-0.5 * ((x - 700) / 60) * ((x - 700) / 60))
      y += 0.03 * calc.sin(x / 43 + kind)
      pts.push((x, y))
    }
    pts
  }
  // 四组颜色与线型
  let cols = (red, ink, green, blue)
  let dashes = ("dashed", none, "dash-dotted", "dashed")
  for kind in range(4) {
    curry(m, tg(kind), col: cols.at(kind), th: 1.0pt, dash: dashes.at(kind))
    curry(md, dtg(kind), col: cols.at(kind), th: 0.85pt, dash: dashes.at(kind))
  }
  // 图例（左下）
  let lx = 2.2
  let ly = 2.45
  for (i, lab) in ([0], [0.25$f_p$], [0.5$f_p$], [0.75$f_p$]).enumerate() {
    line((lx, ly - i * 0.32), (lx + 0.62, ly - i * 0.32), stroke: (paint: cols.at(i), thickness: 1.0pt, dash: dashes.at(i)))
    content((lx + 0.72, ly - i * 0.32), anchor: "west", text(size: 7pt, lab))
  }
  // DTG / TG 红色椭圆标注
  let ell(cx, cy, rx, ry, ang) = {
    let pts = ()
    for i in range(40) {
      let t = i / 40 * 2 * calc.pi
      let x = rx * calc.cos(t)
      let y = ry * calc.sin(t)
      pts.push((cx + x * calc.cos(ang) - y * calc.sin(ang), cy + x * calc.sin(ang) + y * calc.cos(ang)))
    }
    line(..pts, close: true, stroke: 0.7pt + red)
  }
  ell(8.3, 6.55, 0.35, 0.62, 0)
  ell(8.25, 2.5, 0.3, 0.55, 0)
  lbl(4.6, 5.35, [微分热重（DTG）], size: 8pt)
  arrow((5.5, 5.45), (8.0, 5.95), th: 0.55pt, col: red)
  lbl(6.6, 1.75, [热重（TG）], size: 8pt)
  arrow((7.9, 1.85), (8.15, 2.25), th: 0.55pt, col: red)
})
