// 图 2.4 斑岩铜矿与围岩中不同矿化阶段的示意性横切关系
#import "iso_lib.typ": *
#set page(width: 14cm, height: 14cm * 1489 / 1235, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1235
#let H = 1489
#let u = 14cm / W

#let vein(pts, dashed: false) = {
  if dashed { pg(u, pts, fill: rgb("#f4e6ea"), stroke: black, sw: 1pt) }
  else { pg(u, pts, fill: white, stroke: black, sw: 1pt) }
  let a = pts.at(0); let b = pts.at(pts.len()-1)
  ln(u, a.at(0), a.at(1), b.at(0), b.at(1), c: if dashed { rgb("#555555") } else { black }, w: 0.7pt, dash: if dashed { "dashed" } else { none })
  txt(u, (a.at(0)+b.at(0))/2, (a.at(1)+b.at(1))/2, [1], size: 9pt)
}

#context canvas({
  bg(u, W, H)
  // 围岩与早斑岩带
  pg(u, ((45, 20), (600, 20), (590, 760), (45, 760)), fill: rgb("#5aa170"), stroke: black, sw: 1pt)
  pg(u, ((150, 20), (600, 20), (565, 760), (45, 760)), fill: rgb("#a893bd"), stroke: black, sw: 1pt)
  pg(u, ((565, 20), (925, 20), (900, 790), (520, 780)), fill: rgb("#f0c4bc"), stroke: black, sw: 1pt)
  pg(u, ((925, 20), (1100, 20), (1115, 750), (900, 790)), fill: rgb("#ee8ea2"), stroke: black, sw: 1pt)
  // 晚矿斑岩底部
  pg(u, ((10, 675), (45, 670), (520, 780), (900, 790), (1115, 735), (1200, 700), (1200, 865), (10, 870)), fill: rgb("#b36f7d"), stroke: black, sw: 1pt)
  // 淬火接触线
  ln(u, 925, 25, 902, 785, c: black, w: 1.5pt)
  for i in range(18) {
    let y = 70 + i * 38
    ln(u, 940, y, 925, y - 12, c: black, w: 0.5pt)
  }
  txt(u, 450, 52, [A 细脉], size: 10pt)
  txt(u, 1040, 52, [冷凝接触带], size: 10pt)
  txt(u, 760, 285, [B 细脉], size: 10pt)
  txt(u, 790, 430, [D 细脉], size: 10pt)
  // 细脉 A
  vein(((160, 85), (230, 100), (310, 80), (500, 95), (700, 100), (920, 115)))
  vein(((120, 130), (260, 150), (330, 170), (420, 180), (555, 190)))
  vein(((20, 220), (130, 290), (200, 320), (330, 330), (520, 320)))
  vein(((20, 340), (140, 350), (250, 365), (430, 365), (520, 360)))
  vein(((20, 550), (140, 550), (300, 555), (420, 540), (520, 530)))
  // 细脉 B 与 D（含虚线中心）
  pg(u, ((10, 560), (400, 430), (900, 330), (1180, 335), (1180, 375), (900, 390), (400, 500), (10, 640)), fill: white, stroke: black, sw: 1pt)
  ln(u, 10, 600, 400, 470, c: rgb("#555555"), w: 1pt, dash: "dashed")
  ln(u, 400, 470, 900, 370, c: rgb("#555555"), w: 1pt, dash: "dashed")
  ln(u, 900, 370, 1180, 355, c: rgb("#555555"), w: 1pt, dash: "dashed")
  vein(((440, 465), (520, 430), (700, 420), (860, 435), (1030, 480)), dashed: true)
  vein(((20, 595), (220, 620), (360, 690), (520, 760)))
  vein(((520, 730), (640, 760), (720, 790), (830, 800)))
  // 多面体矿物符号（z1...z4）
  let hex(x, y, s, fill: white, dark: false) = {
    let pts = ((x, y - s), (x + s*0.55, y - s*0.45), (x + s*0.55, y + s*0.45), (x, y + s), (x - s*0.55, y + s*0.45), (x - s*0.55, y - s*0.45))
    pg(u, pts, fill: fill, stroke: black, sw: 1pt)
    pg(u, ((x, y - s*0.65), (x + s*0.3, y), (x, y + s*0.65), (x - s*0.3, y)), fill: if dark { black } else { white }, stroke: black, sw: 0.8pt)
  }
  // 图例框
  let tag(x, y, w, h, items, labels) = {
    rc(u, x, y, w, h, fill: white, stroke: black, sw: 1pt, radius: 8pt)
    for (i, z) in items.enumerate() {
      hex(x + 40 + i * 75, y + h/2, 32, dark: z == 2 or z == 4)
      txt(u, x + 40 + i * 75, y + h - 14, labels.at(i), size: 8pt)
      if i < items.len() - 1 { txt(u, x + 75 + i * 75, y + h/2, [+], size: 11pt) }
    }
  }
  tag(200, 310, 150, 110, (1,), ("z1",))
  tag(640, 170, 250, 110, (1, 2), ("z1", "z2"))
  tag(1015, 390, 300, 125, (1, 2, 3), ("z1", "z2", "z3"))
  tag(930, 800, 390, 125, (1, 2, 3, 4), ("z1", "z2", "z3", "z4"))
  // 比例尺
  ln(u, 420, 1090, 810, 1090, w: 2pt)
  ln(u, 420, 1080, 420, 1105, w: 2pt)
  ln(u, 810, 1080, 810, 1105, w: 2pt)
  txt(u, 615, 1068, [5 cm], size: 10pt)
  // 下方色标
  let cols = (rgb("#b36f7d"), rgb("#ee8ea2"), rgb("#f0c4bc"), rgb("#a893bd"), rgb("#5aa170"))
  let names = ([晚期成矿斑岩], [晚期矿间斑岩], [早期矿间斑岩], [早期斑岩], [围岩])
  for i in range(5) {
    rc(u, 50, 1160 + i * 60, 120, 58, fill: cols.at(i), stroke: black, sw: 1pt)
    txt(u, 190, 1188 + i * 60, names.at(i), size: 10pt, anchor: "west")
  }
  txt(u, 650, 1120, [— 青磐岩化], size: 10pt, anchor: "west")
  lines(u, 780, 1270, ([钾化 ±], [绿泥石-绢云母], [蚀变]), size: 10pt, lh: 24)
  ln(u, 760, 1190, 760, 1340, w: 0.8pt)
  ln(u, 760, 1190, 740, 1190, w: 0.8pt)
  ln(u, 760, 1340, 740, 1340, w: 0.8pt)
  dk(u, 100, 1460, 20, fill: white, stroke: black, sw: 1pt)
  txt(u, 100, 1460, [1], size: 9pt)
  txt(u, 160, 1460, [Re–Os 辉钼矿，Ar/Ar 蚀变矿物], size: 10pt, anchor: "west")
})
