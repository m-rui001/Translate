// 图 11.3 HYC 矿床位置(a)与麦克阿瑟群地层(b)
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 794 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 794
#let u = 15cm / W
#let gold = rgb("#f0b028")
#let yellow = rgb("#f8dc98")
#let pink = rgb("#f0a8b0")
#let green = rgb("#a8c888")
#context canvas({
  bg(u, W, H)
  // ===== 左侧地图 (a) =====
  rc(u, 5, 5, 660, 779, stroke: black, sw: 1.5pt)
  // 图例框
  rc(u, 5, 5, 405, 125, fill: white, stroke: black, sw: 1.2pt)
  el(u, 25, 24, 8, 8, fill: black); txt(u, 45, 24, [矿点/矿床], size: 9pt, anchor: "west")
  pg(u, ((18,55),(55,50),(60,64),(22,70)), fill: gold, stroke: black, sw: 0.8pt, dash: "dashed")
  txt(u, 70, 58, [Barney Creek 组], size: 9pt, anchor: "west")
  ln(u, 18, 90, 55, 82, w: 2pt); txt(u, 70, 82, [控制矿床分布的断层], size: 9pt, anchor: "west")
  txt(u, 70, 102, [Barney Creek 组地层], size: 9pt, anchor: "west")
  // Barney Creek 组斑块
  for pts in (
    ((90,270),(170,230),(210,280),(190,340),(120,350),(85,310)),
    ((230,300),(310,265),(360,290),(345,340),(280,350),(230,330)),
    ((260,430),(340,410),(410,400),(430,440),(380,480),(290,490),(230,470)),
    ((480,200),(520,190),(540,230),(500,250)),
    ((430,520),(500,500),(520,530),(450,555)),
    ((300,560),(370,540),(390,580),(330,610)),
    ((540,600),(580,590),(600,620),(560,630))) {
    pg(u, pts, fill: gold, stroke: black, sw: 0.8pt, dash: "dashed")
  }
  // 断层
  let flt(pts) = { for i in range(pts.len()-1) { ln(u, pts.at(i).at(0), pts.at(i).at(1), pts.at(i+1).at(0), pts.at(i+1).at(1), w: 2.2pt) } }
  flt(((190,150),(220,240),(260,290),(290,340)))
  flt(((90,440),(170,410),(250,420),(330,390)))
  flt(((390,360),(450,280),(510,260),(600,250)))
  flt(((560,80),(590,170),(620,270),(640,380),(650,450)))
  // 矿床星号
  let star(x, y) = { pg(u, ((x, y - 13),(x + 4,y - 4),(x + 13,y - 4),(x + 6,y + 3),(x + 8,y + 13),(x,y + 7),(x - 8,y + 13),(x - 6,y + 3),(x - 13,y - 4),(x - 4,y - 4)), fill: black) }
  star(120, 300); txt(u, 95, 295, [Reward], size: 9pt, anchor: "east")
  star(250, 270); txt(u, 250, 243, [W-fold], size: 9pt)
  star(290, 335); txt(u, 290, 365, [Teena], size: 9pt)
  star(360, 305); txt(u, 345, 292, [HYC], size: 9pt, anchor: "east")
  star(400, 295); txt(u, 415, 288, [Ridge], size: 9pt, anchor: "west")
  star(440, 340); txt(u, 455, 340, [Cooley], size: 9pt, anchor: "west")
  star(310, 470); txt(u, 300, 505, [Mitchell Yard], size: 9pt, anchor: "east")
  star(170, 530); txt(u, 190, 540, [Barney Creek], size: 9pt, anchor: "west")
  star(420, 150); txt(u, 435, 146, [Emu Plains], size: 9pt, anchor: "west")
  star(560, 470); txt(u, 575, 470, [Coxco], size: 9pt, anchor: "west")
  star(280, 620); txt(u, 250, 620, [Myrtle], size: 9pt, anchor: "east")
  txt(u, 588, 120, [EMU], size: 10pt, rot: -70deg); txt(u, 625, 215, [断层], size: 10pt, rot: -70deg)
  // 比例尺
  ln(u, 50, 750, 170, 750, w: 2pt)
  for i in range(7) { ln(u, 50 + i * 20, 742, 50 + i * 20, 750, w: 1pt) }
  txt(u, 48, 732, [0], size: 9pt); txt(u, 170, 732, [5 km], size: 9pt)
  rc(u, 600, 700, 42, 42, fill: rgb("#d8d8d8"), stroke: black, sw: 1pt); txt(u, 621, 721, [a], size: 13pt)

  // ===== 右侧地层柱 (b) =====
  let x0 = 780; let x1 = 1310; let w = x1 - x0
  let full(y, h, name, fill: white) = {
    rc(u, x0, y, w, h, fill: fill, stroke: black, sw: 1.1pt)
    txt(u, x0 + 14, y + h / 2, name, size: 9pt, anchor: "west")
  }
  let zig(x, y, ww, n) = { for i in range(n) { ln(u, x + i * ww / n, y + (if calc.rem(i, 2) == 0 { -4 } else { 4 }), x + (i + 1) * ww / n, y + (if calc.rem(i + 1, 2) == 0 { -4 } else { 4 }), w: 1pt) } }
  full(20, 55, [REWARD 白云岩], fill: yellow)
  // Barney Creek 组：左主块 + 中段 + Cooley 段
  rc(u, x0, 75, 180, 78, fill: gold, stroke: black, sw: 1.1pt)
  txt(u, x0 + 8, 96, [BARNEY], size: 8pt, anchor: "west"); txt(u, x0 + 8, 123, [CREEK 组], size: 8pt, anchor: "west")
  rc(u, 960, 75, 220, 39, fill: pink, stroke: black, sw: 1.1pt); txt(u, 968, 95, [HYC 黄铁矿页岩段], size: 7pt, anchor: "west")
  rc(u, 960, 114, 220, 39, fill: white, stroke: black, sw: 1.1pt); txt(u, 970, 134, [W 褶皱页岩段], size: 8pt, anchor: "west")
  zig(1180, 94, 14, 4); zig(1180, 133, 14, 4); zig(1180, 153, 14, 4)
  rc(u, 1195, 75, 115, 78, fill: white, stroke: black, sw: 1.1pt)
  txt(u, 1252, 96, [Cooley], size: 8pt); txt(u, 1252, 120, [白云岩段], size: 8pt)
  // Coxco
  rc(u, 960, 153, 220, 42, fill: white, stroke: black, sw: 1.1pt); txt(u, 970, 174, [Coxco 白云岩段], size: 8pt, anchor: "west")
  zig(945, 174, 15, 4)
  full(195, 75, [TEENA 白云岩])
  // EMERRUGGA + 段
  rc(u, x0, 270, w, 60, fill: white, stroke: black, sw: 1.1pt); txt(u, x0 + 14, 300, [EMERRUGGA 白云岩], size: 9pt, anchor: "west")
  rc(u, 1080, 270, 230, 30, fill: white, stroke: black, sw: 1.1pt); txt(u, 1090, 285, [Mitchell Yard 段], size: 8.5pt, anchor: "west")
  rc(u, 1080, 300, 230, 30, fill: white, stroke: black, sw: 1.1pt); txt(u, 1090, 315, [Mara 白云岩段], size: 8.5pt, anchor: "west")
  // TOOGANANINIE + Myrtle/Leila
  rc(u, x0, 330, w, 75, fill: white, stroke: black, sw: 1.1pt); txt(u, x0 + 14, 350, [TOOGANANINIE], size: 9pt, anchor: "west"); txt(u, x0 + 14, 383, [组], size: 9pt, anchor: "west")
  rc(u, 1080, 330, 230, 30, fill: green, stroke: black, sw: 1.1pt); txt(u, 1090, 345, [Myrtle 页岩], size: 8.5pt, anchor: "west")
  rc(u, 1080, 360, 230, 45, fill: white, stroke: black, sw: 1.1pt); txt(u, 1090, 383, [Leila 砂岩], size: 8.5pt, anchor: "west")
  zig(1066, 345, 14, 4); zig(1066, 382, 14, 4)
  full(405, 60, [TATOOLA 砂岩])
  full(465, 60, [AMELIA 白云岩])
  full(525, 60, [MALLAPUNYAH 组])
  full(585, 75, [MASTERTON 砂岩])
  rc(u, 1340, 630, 42, 42, fill: rgb("#d8d8d8"), stroke: black, sw: 1pt); txt(u, 1361, 651, [b], size: 13pt)
})
