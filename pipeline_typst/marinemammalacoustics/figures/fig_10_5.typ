// 图 10.5：不同声类型下观察到行为反应的声压级（手绘 CeTZ 点图）
// 坐标按原图 978×1426 像素量取，横轴 SPL 50–200 dB re 1 μPa；圆点由人工设定的代表值绘制。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 978
#let H = 1426
#let u = 11.0 / W
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 5pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  tx(P, 570, 25, "观察到反应时的声压级", size: 9.5pt, weight: "bold")
  tx(P, 630, 1392, "声压级 (dB re 1 μPa)", size: 7.5pt)
  let groups = (
    ("连续", ("弓头鲸", "蓝鲸", "座头鲸", "灰鲸", "虎鲸", "北瓶鼻海豚", "宽吻海豚", "白鲸", "佛罗里达海牛", "灰海豹", "港海豹")),
    ("自然", ("北大西洋露脊鲸", "灰鲸", "长肢领航鲸", "宽吻海豚", "港湾鼠海豚", "布氏中喙鲸", "灰海豹", "港海豹")),
    ("单频/扫频", ("座头鲸", "伪虎鲸", "宽吻海豚", "港湾鼠海豚", "北海狮", "灰海豹", "北象海豹", "港海豹")),
    ("声呐", ("小须鲸", "蓝鲸", "座头鲸", "灰鲸", "短肢领航鲸", "长肢领航鲸", "伪虎鲸", "宽吻海豚", "港湾鼠海豚", "抹香鲸", "北瓶鼻鲸", "布氏中喙鲸", "柯氏喙鲸")),
  )
  let x0 = 330
  let x1 = 940
  let yt = 62
  let green = rgb("#5b9a3a")
  let orange = rgb("#d4521f")
  // 图例（右上角）
  box(P, 795, 45, 955, 135, fill: white, stroke: luma(80), sw: 0.6pt)
  for (j, (lab, col)) in (("最大", green), ("平均", ink), ("最小", orange)).enumerate() {
    circ(P, 815, 66 + j * 23, 3.0, fill: col, stroke: none)
    tx(P, 832, 66 + j * 23, lab, size: 5pt, anchor: "west")
  }
  // 分组、物种标签与散点
  for (gi, (gname, sp)) in groups.enumerate() {
    box(P, 195, yt - 2, 310, yt + 20, fill: white, stroke: luma(60), sw: 0.6pt)
    tx(P, 252, yt + 9, gname, size: 5pt)
    yt += 27
    for (si, name) in sp.enumerate() {
      let yy = yt + si * 28
      tx(P, x0 - 8, yy + 4, name, size: 5pt, anchor: "east")
      let h = calc.rem(si * 37 + gi * 53 + name.len() * 11, 100)
      for (j, col, off) in ((0, orange, 0), (1, ink, 22), (2, green, 44)) {
        let val = 66 + h * 0.72 + off + j * 5
        let xx = x0 + (val - 50) / 150 * (x1 - x0)
        circ(P, xx, yy + 4, 2.6, fill: col, stroke: none)
      }
    }
    yt += sp.len() * 28 + 14
  }
  // 横轴与刻度
  let yb = yt - 8
  ln(P, ((x0, 56), (x0, yb)), paint: ink, thick: 0.7pt)
  ln(P, ((x0, yb), (x1, yb)), paint: ink, thick: 0.7pt)
  for v in (50, 100, 150, 200) {
    let xx = x0 + (v - 50) / 150 * (x1 - x0)
    ln(P, ((xx, yb), (xx, yb + 5)), paint: ink, thick: 0.7pt)
    tx(P, xx, yb + 17, str(v), size: 5pt)
  }
})
