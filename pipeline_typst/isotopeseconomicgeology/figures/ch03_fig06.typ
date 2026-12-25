// 图 3.6 U-Pb 定年矿物的典型封闭温度范围
#import "iso_lib.typ": *
#set page(width: 14cm, height: 14cm * 621 / 943, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 943
#let H = 621
#let u = 14cm / W

#context canvas({
  bg(u, W, H)
  frame(u, 90, 20, 830, 560, sw: 1pt)
  txt(u, 35, 300, [封闭温度 (°C)], size: 11pt, rot: -90deg, weight: "bold")
  for (i, v) in (0, 100, 200, 300, 400, 500, 600, 700, 800).enumerate() {
    let y = 580 - i * 70
    ln(u, 90, y, 100, y, w: 0.8pt)
    txt(u, 78, y, str(v), size: 9pt, anchor: "east")
  }
  // 矿物封闭温度条：名称、下限、上限、深色/浅色
  let bars = (
    ([锆石], 800, 900, rgb("#444444")),
    ([独居石], 750, 900, rgb("#444444")),
    ([斜锆石], 760, 900, rgb("#bdbdbd")),
    ([石榴石], 760, 900, rgb("#bdbdbd")),
    ([磷钇矿], 760, 900, rgb("#bdbdbd")),
    ([褐帘石], 680, 900, rgb("#bdbdbd")),
    ([榍石], 600, 700, rgb("#555555")),
    ([金红石], 390, 620, rgb("#444444")),
    ([磷灰石], 370, 570, rgb("#444444")),
  )
  for (i, (name, lo, hi, col)) in bars.enumerate() {
    let x = 130 + i * 84
    let ylo = 580 - lo * 0.7
    let yhi = 580 - hi * 0.7
    rc(u, x, yhi, 60, ylo - yhi, fill: col, stroke: none)
    txt(u, x + 30, ylo + 14, name, size: 8pt, rot: -90deg)
  }
})
