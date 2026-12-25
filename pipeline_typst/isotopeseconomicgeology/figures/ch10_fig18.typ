// 图 10.18 石英与含 OH 矿物计算的 H2O δ18O–δD 及成矿流体演化
#import "iso_lib.typ": *
#set page(width: 13cm, height: 13cm * 1535 / 945, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 945
#let H = 1535
#let u = 13cm / W
#let c = age-colors
#context canvas({
  bg(u, W, H)
  frame(u, 95, 30, 800, 540, sw: 1.2pt)
  txt(u, 120, 70, [A], size: 16pt, weight: "bold")
  txt(u, 24, 310, [$δ "D"_("H2O")$ VSMOW (‰)], size: 10pt, rot: -90deg)
  txt(u, 500, 630, [$δ^(18)"O"_("H2O")$ VSMOW (‰)], size: 10.5pt)
  for (v, x) in ((-20, 95), (-15, 210), (-10, 320), (-5, 430), (0, 540), (5, 650), (10, 760), (15, 865), (20, 890)) { ln(u, x, 570, x, 558, w: 0.7pt); txt(u, x, 585, str(v), size: 8pt) }
  for (v, y) in ((-120, 560), (-100, 485), (-80, 410), (-60, 335), (-40, 260), (-20, 185), (0, 110), (20, 35)) { ln(u, 87, y, 100, y, w: 0.7pt); txt(u, 75, y, str(v), size: 8pt, anchor: "east") }
  ln(u, 95, 555, 540, 110, c: black, w: 1.2pt)
  txt(u, 230, 380, [全球大气降水线], size: 10pt, rot: -43deg)
  rc(u, 630, 160, 260, 160, fill: rgb("#b8b8b8"), stroke: black, sw: 1pt)
  txt(u, 820, 190, [变质水], size: 9.5pt)
  rc(u, 640, 320, 100, 120, fill: rgb("#8a8a8a"), stroke: black, sw: 1pt)
  txt(u, 690, 450, [岩浆水], size: 9pt)
  el(u, 735, 310, 35, 18, fill: rgb("#f0a060"), stroke: black, sw: 0.7pt)
  txt(u, 735, 360, [深地壳], size: 9pt); txt(u, 735, 375, [流体], size: 9pt)
  // 数据点（方形/三角/菱形）
  let pts = ((640,210,"s",c.at(3)),(670,235,"s",c.at(3)),(700,190,"s",c.at(4)),(730,220,"s",c.at(4)),(760,250,"s",c.at(3)),(790,215,"t",c.at(3)),(820,245,"t",c.at(4)),
    (650,280,"t",c.at(3)),(690,260,"d",c.at(4)),(720,290,"d",c.at(3)),(750,320,"s",c.at(3)),(780,350,"s",c.at(4)),(810,300,"t",c.at(3)),
    (700,390,"t",c.at(3)),(730,410,"d",c.at(3)),(760,380,"s",c.at(3)),(790,420,"s",c.at(4)),(620,340,"t",c.at(3)),(660,405,"t",c.at(4)),
    (590,300,"d",c.at(3)),(600,270,"s",c.at(3)),(600,365,"s",c.at(3)),(560,200,"t",c.at(4)),(580,240,"d",c.at(3)),(520,130,"s",c.at(0)))
  for (px, py, k, col) in pts {
    if k == "s" { rc(u, px - 5, py - 5, 10, 10, fill: col, stroke: black, sw: 0.5pt) }
    else if k == "t" { pg(u, ((px, py - 6), (px + 6, py + 5), (px - 6, py + 5)), fill: col, stroke: black, sw: 0.5pt) }
    else { dk(u, px, py, 5, fill: col, stroke: black, sw: 0.5pt) }
  }
  txt(u, 460, 120, [沸腾-冷凝], size: 10pt)
  ln(u, 545, 90, 580, 170, w: 0.8pt); ln(u, 550, 110, 585, 180, c: rgb("#2a8a8a"), w: 0.8pt)
  txt(u, 590, 52, [绢云母化], size: 9pt, c: rgb("#2a8a8a")); txt(u, 590, 78, [绿泥石化], size: 9pt, c: rgb("#2a8a8a"))
  // B
  frame(u, 95, 650, 800, 540, sw: 1.2pt)
  txt(u, 120, 690, [B], size: 16pt, weight: "bold")
  txt(u, 500, 1248, [$δ^(18)"O"_("H2O")$ VSMOW (‰)], size: 10.5pt)
  txt(u, 24, 930, [$δ "D"_("H2O")$ VSMOW (‰)], size: 10pt, rot: -90deg)
  for (v, x) in ((-20, 95), (-15, 210), (-10, 320), (-5, 430), (0, 540), (5, 650), (10, 760), (15, 865), (20, 945)) { ln(u, x, 1190, x, 1178, w: 0.7pt); txt(u, x, 1205, str(v), size: 8pt) }
  for (v, y) in ((-120, 1180), (-100, 1105), (-80, 1030), (-60, 955), (-40, 880), (-20, 805), (0, 730), (20, 655)) { ln(u, 87, y, 100, y, w: 0.7pt); txt(u, 75, y, str(v), size: 8pt, anchor: "east") }
  ln(u, 95, 1175, 540, 730, c: black, w: 1.2pt)
  txt(u, 230, 1000, [全球大气降水线], size: 10pt, rot: -43deg)
  rc(u, 630, 780, 260, 160, fill: rgb("#b8b8b8"), stroke: black, sw: 1pt)
  txt(u, 820, 810, [变质水], size: 9.5pt)
  rc(u, 640, 940, 100, 120, fill: rgb("#8a8a8a"), stroke: black, sw: 1pt)
  txt(u, 690, 1070, [岩浆水], size: 9pt)
  // 数据点 B
  let pts2 = ((640,790,"t",c.at(0)),(670,770,"t",c.at(0)),(700,800,"s",c.at(0)),(760,780,"s",c.at(3)),(790,800,"t",c.at(3)),(820,830,"s",c.at(4)),
    (650,860,"t",c.at(0)),(680,850,"d",c.at(1)),(710,880,"t",c.at(1)),(740,840,"t",c.at(0)),(770,870,"s",c.at(2)),(800,900,"t",c.at(1)),
    (700,940,"t",c.at(0)),(730,960,"d",c.at(1)),(760,930,"d",c.at(0)),(790,980,"t",c.at(1)),(620,900,"t",c.at(0)),(660,1010,"t",c.at(1)),
    (600,840,"s",c.at(0)),(590,800,"t",c.at(0)),(560,780,"t",c.at(0)),(540,750,"t",c.at(4)),(610,1020,"t",c.at(1)),(640,780,"s",c.at(4)),(630,760,"s",c.at(4)))
  for (px, py, k, col) in pts2 {
    if k == "s" { rc(u, px - 5, py - 5, 10, 10, fill: col, stroke: black, sw: 0.5pt) }
    else if k == "t" { pg(u, ((px, py - 6), (px + 6, py + 5), (px - 6, py + 5)), fill: col, stroke: black, sw: 0.5pt) }
    else { dk(u, px, py, 5, fill: col, stroke: black, sw: 0.5pt) }
  }
  txt(u, 750, 720, [岩石缓冲 →], size: 10pt)
  // 图例
  txt(u, 100, 1330, [矿物对], size: 13pt, weight: "bold")
  for (i, name) in ([石英-钠长石], [石英-铁白云石], [石英-黑云母], [石英-方解石], [石英-绿泥石], [石英-白云石], [石英-白云母], [石英-白钨矿], [石英-绢云母], [石英-电气石]).enumerate() {
    let x = 100 + (i / 5) * 250; let y = 1365 + calc.rem(i, 5) * 30
    txt(u, x, y, name, size: 10pt, anchor: "west")
  }
  txt(u, 640, 1330, [年龄], size: 13pt, weight: "bold")
  for (i, name) in ([中生代], [古生代], [元古宙], [太古宙]).enumerate() {
    dk(u, 650, 1370 + i * 30, 7, fill: c.at(i), stroke: black, sw: 0.5pt); txt(u, 670, 1370 + i * 30, name, size: 10pt, anchor: "west")
  }
  txt(u, 820, 1330, [围岩], size: 13pt, weight: "bold")
  for (i, name) in ([火成岩], [沉积岩], [火山沉积岩]).enumerate() {
    dk(u, 830, 1370 + i * 30, 7, fill: (rgb("#e8a0a0"), rgb("#8a8a8a"), rgb("#5fa85f")).at(i), stroke: black, sw: 0.5pt)
    txt(u, 850, 1370 + i * 30, name, size: 10pt, anchor: "west")
  }
})
