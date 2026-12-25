// 图 10.20 由石英与含 OH 矿物对计算的水 δ18O–δD 随温度变化
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 1710 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 1710
#let u = 15cm / W
#let c = age-colors
#let X = [温度 (°C)]

#let blue-lab(x, y, sub) = {
  el(u, x, y, 82, 29, fill: rgb("#6fa8dc"), stroke: black, sw: 0.8pt)
  txt(u, x, y - 14, sub, size: 7pt)
  txt(u, x, y + 15, [上地壳流体], size: 7pt)
}
#let orange-lab(x, y, sub: [深地壳流体]) = {
  el(u, x, y, 52, 26, fill: rgb("#e8904a"), stroke: black, sw: 0.8pt)
  txt(u, x, y - 12, [深地壳], size: 7pt)
  txt(u, x, y + 14, sub, size: 7pt)
}

#context canvas({
  bg(u, W, H)
  // ==================== A：沉积物年龄 ====================
  scatter_panel(u, 85, 25, 590, 340, 150, 650, 0, 15, (), (
    (270,4.2, c.at(4), "s"), (280,5, c.at(4), "s"), (300,4.5, c.at(4), "s"), (320,6, c.at(3), "s"), (340,4, c.at(3), "s"), (360,6.5, c.at(3), "s"),
    (400,5, c.at(3), "s"), (420,7, c.at(3), "s"), (450,6, c.at(4), "s"), (480,9, c.at(3), "s"), (500,6.5, c.at(3), "s"), (520,8, c.at(3), "s"),
    (280,13, c.at(1), "c"), (310,11, c.at(1), "c"), (340,12, c.at(1), "c"), (400,14.5, c.at(1), "c"), (520,12, c.at(1), "c")),
    lab: [A], xlab: [], ylab: [$δ^(18)"O"_("H2O")$ VSMOW (‰)], fs: 8pt)
  blue-lab(165, 108, [低温、低 $δ^(18)"O"$])
  orange-lab(622, 50)
  // ==================== B：围岩类型 ====================
  scatter_panel(u, 815, 25, 590, 340, 150, 650, 0, 15, (), (
    (255,3.5, c.at(4), "t"), (280,4.8, c.at(4), "t"), (300,6, c.at(4), "t"), (330,5, c.at(3), "t"), (350,7, c.at(3), "t"), (380,5.5, c.at(3), "t"),
    (410,6.5, c.at(3), "t"), (440,5, c.at(3), "t"), (470,7, c.at(3), "t"), (500,10, c.at(3), "t"), (540,8, c.at(3), "t"), (300,12, c.at(4), "s"),
    (330,13, c.at(4), "s"), (370,11, c.at(4), "s"), (420,12, c.at(4), "s"), (480,14, c.at(4), "s"), (520,12.5, c.at(4), "s")),
    lab: [B], xlab: [], ylab: [$δ^(18)"O"_("H2O")$ VSMOW (‰)], fs: 8pt)
  blue-lab(895, 108, [低温、低 $δ^(18)"O"$])
  orange-lab(1352, 50)
  ln(u, 1090, 105, 1090, 42, c: black, w: 0.9pt); txt(u, 1100, 28, [岩石缓冲], size: 8pt, anchor: "west")

  // ==================== C：沉积物年龄 ====================
  scatter_panel(u, 85, 440, 590, 340, 150, 650, -80, 20, (), (
    (270,0, c.at(4), "t"), (285,5, c.at(3), "t"), (300,-5, c.at(3), "t"), (330,-12, c.at(3), "t"), (350,-10, c.at(4), "t"), (370,-18, c.at(3), "t"),
    (390,-22, c.at(3), "t"), (410,-28, c.at(4), "t"), (430,-15, c.at(3), "t"), (450,-35, c.at(3), "t"), (480,-42, c.at(3), "t"), (520,-48, c.at(3), "t"),
    (280,8, c.at(1), "c"), (310,2, c.at(1), "c"), (350,-10, c.at(1), "c"), (400,-25, c.at(1), "c"), (450,-55, c.at(1), "c")),
    lab: [C], xlab: X, ylab: [$δ "D"_("H2O")$ VSMOW (‰)], fs: 8pt)
  blue-lab(165, 466, [低温、高 $δ "D"$])
  orange-lab(600, 700)
  // ==================== D：围岩类型 ====================
  scatter_panel(u, 815, 440, 590, 340, 150, 650, -80, 20, (), (
    (270,5, c.at(1), "c"), (285,15, c.at(1), "c"), (300,2, c.at(1), "c"), (330,-8, c.at(1), "c"), (350,-15, c.at(4), "c"), (370,-5, c.at(1), "c"),
    (400,-20, c.at(1), "c"), (420,-28, c.at(4), "c"), (450,-40, c.at(1), "c"), (480,-45, c.at(4), "c"), (510,-50, c.at(4), "c"), (540,-55, c.at(4), "c"),
    (280,10, c.at(4), "d"), (310,5, c.at(4), "d"), (360,-8, c.at(4), "d"), (420,-25, c.at(4), "d"), (480,-60, c.at(4), "d")),
    lab: [D], xlab: X, ylab: [$δ "D"_("H2O")$ VSMOW (‰)], fs: 8pt)
  blue-lab(895, 466, [低温、高 $δ "D"$])
  orange-lab(1330, 700)

  // ==================== 中部图例 ====================
  txt(u, 525, 882, [矿物对], size: 11pt, weight: "bold")
  for (i, name) in ([石英-钠长石], [石英-铁白云石], [石英-黑云母], [石英-方解石], [石英-绿泥石], [石英-白云石], [石英-白云母], [石英-白钨矿], [石英-绢云母], [石英-电气石]).enumerate() {
    let x = 440 + (i / 5) * 240
    let y = 915 + calc.rem(i, 5) * 30
    txt(u, x, y, name, size: 8pt, anchor: "west")
  }
  txt(u, 995, 882, [年龄], size: 11pt, weight: "bold")
  for (i, name) in ([中生代], [古生代], [元古宙], [太古宙]).enumerate() {
    dk(u, 980, 918 + i * 31, 6, fill: c.at(i), stroke: black, sw: 0.5pt)
    txt(u, 1002, 918 + i * 31, name, size: 8pt, anchor: "west")
  }
  txt(u, 1200, 882, [围岩], size: 11pt, weight: "bold")
  for (i, name) in ([火成岩], [沉积岩], [火山沉积岩]).enumerate() {
    dk(u, 1185, 918 + i * 31, 6, fill: (rgb("#e8a0a0"), rgb("#8a8a8a"), rgb("#5fa85f")).at(i), stroke: black, sw: 0.5pt)
    txt(u, 1207, 918 + i * 31, name, size: 8pt, anchor: "west")
  }

  // ==================== E：上地壳流体端元（苏必利尔克拉通） ====================
  scatter_panel(u, 85, 1075, 590, 340, 200, 550, 0, 13, (), (
    (270,4, c.at(4), "s"), (300,5, c.at(4), "s"), (330,6, c.at(4), "s"), (350,7, c.at(3), "s"), (380,8, c.at(3), "s"), (400,10, c.at(3), "s"),
    (420,10.5, c.at(3), "s"), (450,9, c.at(3), "s"), (480,7, c.at(3), "s"), (500,8, c.at(3), "s"), (520,8, c.at(3), "s"),
    (280,5, c.at(1), "c"), (320,5.5, c.at(1), "c"), (370,7, c.at(1), "c"), (410,8, c.at(1), "c")),
    lab: [E], xlab: X, ylab: [$δ^(18)"O"_("H2O")$ VSMOW (‰)], fs: 8pt)
  ln(u, 250, 1150, 340, 1092, c: gray, w: 12pt); ln(u, 440, 1140, 585, 1078, c: gray, w: 12pt)
  blue-lab(160, 1110, [低温、低 $δ^(18)"O"$])
  orange-lab(350, 1052, sub: [流体 #1])
  orange-lab(650, 1112, sub: [流体 #2])
  // ==================== F：围岩类型（伊尔冈克拉通） ====================
  scatter_panel(u, 815, 1075, 590, 340, 200, 550, 0, 13, (), (
    (270,4.2, c.at(1), "c"), (290,5, c.at(1), "c"), (320,5.5, c.at(1), "c"), (350,6.5, c.at(1), "c"), (380,8, c.at(1), "c"), (410,10, c.at(1), "c"),
    (440,8.5, c.at(1), "c"), (470,7, c.at(1), "c"), (500,9, c.at(1), "c"), (520,8, c.at(1), "c")),
    lab: [F], xlab: X, ylab: [$δ^(18)"O"_("H2O")$ VSMOW (‰)], fs: 8pt)
  ln(u, 980, 1150, 1070, 1092, c: gray, w: 12pt); ln(u, 1170, 1140, 1315, 1078, c: gray, w: 12pt)
  blue-lab(890, 1110, [低温、低 $δ^(18)"O"$])
  orange-lab(1080, 1052, sub: [流体 #1])
  orange-lab(1380, 1112, sub: [流体 #2])

  // ==================== 底部图例 ====================
  txt(u, 470, 1522, [苏必利尔克拉通], size: 11pt, weight: "bold")
  for (i, name) in ([Val-d'Or], [Timmins], [Larder Lake], [Kirkland Lake]).enumerate() {
    dk(u, 430, 1558 + i * 31, 6, fill: (rgb("#6fa85f"), rgb("#e8c040"), rgb("#d9534f"), rgb("#7a6a4a")).at(i), stroke: black, sw: 0.5pt)
    txt(u, 452, 1558 + i * 31, name, size: 8.5pt, anchor: "west")
  }
  txt(u, 770, 1522, [伊尔冈克拉通], size: 11pt, weight: "bold")
  for (i, name) in ([Kalgoorlie], [Coolgardie]).enumerate() {
    rc(u, 730, 1552 + i * 31, 12, 12, fill: (rgb("#8fb8dc"), rgb("#4a6aa0")).at(i), stroke: black, sw: 0.5pt)
    txt(u, 754, 1558 + i * 31, name, size: 8.5pt, anchor: "west")
  }
  txt(u, 1035, 1522, [围岩], size: 11pt, weight: "bold")
  for (i, name) in ([火成岩], [沉积岩], [火山沉积岩]).enumerate() {
    dk(u, 995, 1558 + i * 31, 6, fill: (rgb("#e8a0a0"), rgb("#8a8a8a"), rgb("#5fa85f")).at(i), stroke: black, sw: 0.5pt)
    txt(u, 1017, 1558 + i * 31, name, size: 8.5pt, anchor: "west")
  }
})
