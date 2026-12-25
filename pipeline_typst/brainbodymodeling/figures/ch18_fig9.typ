// =============================================================
// 图 ch18_fig9 —— 多次全波加载仿真与单次卸载均匀电流仿真的对照
// 原图：ch18_fig9.jpg（591×1331）
// 说明：几何按原图像素坐标量取；CeTZ 先铺白色满幅底板。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 591
#let H = 1331
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  let red = rgb("#c93737"); let red2 = rgb("#e06666"); let green = rgb("#4caf50"); let cyan = rgb("#9fe7e7"); let blue = rgb("#2b6cb0")
  // 左栏四组加载切片
  for i in range(4) {
    let y = 190 + i * 285
    // 绿色环
    ell(k, 28, y + 110, 16, 42, stroke: st(green, 4pt))
    // 红色三维平板
    pl(((55, y),(150, y - 62),(180, y - 48),(180, y + 150),(85, y + 195),(55, y + 120)), fill: red, stroke: none, close: true)
    pl(((150, y - 62),(180, y - 48),(180, y + 150),(150, y + 142)), fill: red2, stroke: none, close: true)
    pl(((55, y + 120),(85, y + 150),(180, y + 150),(85, y + 195)), fill: red2, stroke: none, close: true)
  }
  txt(10, 25, "多次", size: 21pt, anchor: "west")
  txt(10, 65, "全波", size: 21pt, anchor: "west")
  txt(10, 105, "加载", size: 21pt, anchor: "west")
  txt(10, 145, "仿真", size: 21pt, anchor: "west")
  // 右侧单次卸载仿真
  txt(440, 515, "单次", size: 21pt, anchor: "west")
  txt(440, 555, "空载", size: 21pt, anchor: "west")
  txt(415, 595, "仿真", size: 21pt, anchor: "west")
  for i in range(4) {
    let x = 440 + i * 36
    pl(((x, 770-330),(x+25, 750-330),(x+25, 945-330),(x, 965-330)), fill: cyan, stroke: st(blue, 1.2pt), close: true)
  }
  ell(k, 425, 805, 10, 45, stroke: st(green, 4pt))
})
