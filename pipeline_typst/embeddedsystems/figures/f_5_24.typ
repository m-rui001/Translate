// 图 5.24 芯片三维热网络：裸片、均热板、散热片与热阻/热容节点
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 751 / 1024, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(1024, 751, wcm: 14)
  bg()
  // 顶部可点击热容/电阻节点线
  rect(50, 18, 590, 250, fill: rgb("#fafafa"), stroke: ink, lw: 0.7, dash: (4pt, 3pt))
  txt(20, 40, [Thermal Resistance], px: 17)
  txt(20, 64, [Thermal Capacitance], px: 17)
  txt(20, 90, [Node], px: 17)
  // 热网络：方块分布
  let blocks = ((300, 70, "Block 1"), (500, 70, "Block 2"), (180, 140, "Block 3"))
  for b in blocks {
    rect(b.at(0), b.at(1), b.at(0) + 100, b.at(1) + 40, fill: white, stroke: ink, lw: 0.8)
    txt(b.at(0) + 50, b.at(1) + 20, b.at(2), px: 17)
  }
  // 若干节点圆与连线
  let nodes = ((180, 60), (250, 100), (370, 60), (430, 110), (560, 130), (300, 180), (480, 190), (620, 220), (150, 220), (360, 240))
  for i in range(nodes.len()) {
    let a = nodes.at(i)
    circ(a.at(0), a.at(1), 8, fill: white, lw: 0.8)
    if i > 0 {
      let b = nodes.at(i - 1)
      ln(a.at(0), a.at(1), b.at(0), b.at(1), lw: 0.6)
    }
  }
  // 3D 芯片层叠（从下到上：heatsink, heat spreader, die）
  let layer(y, depth, w, lab) = {
    pl(((700, y), (940, y), (1010, y - 40), (770, y - 40)), close: true, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.9)
    pl(((700, y), (940, y), (940, y + depth), (700, y + depth)), close: true, fill: rgb("#f4f4f4"), stroke: ink, lw: 0.9)
    pl(((940, y), (1010, y - 40), (1010, y + depth - 40), (940, y + depth)), close: true, fill: rgb("#dddddd"), stroke: ink, lw: 0.9)
    txt(850, y + depth / 2, lab, px: 18)
  }
  layer(420, 32, 240, [Die])
  layer(470, 36, 240, [Heat Spreader])
  layer(530, 110, 240, [Heat sink])
  // 散热片齿
  for i in range(8) {
    let x = 710 + i * 28
    pl(((x, 640), (x, 700), (x + 16, 700), (x + 16, 640)), lw: 0.8)
  }
  layer(520, 30, 240, [heat sink])
  // 箭头与标签
  txt(300, 330, [Heat Spreader], px: 18)
  txt(560, 350, [Heat sink], px: 18)
  txt(800, 390, [$R_"th"$], px: 20, style: "italic")
  txt(850, 690, [Ambient temperature], px: 19)
  arr(800, 640, 800, 570, lw: 0.9, scale: 0.35)
  arr(800, 420, 800, 490, lw: 0.9, scale: 0.35)
  txt(820, 455, [$R_"convective"$], px: 17, style: "italic")
})
