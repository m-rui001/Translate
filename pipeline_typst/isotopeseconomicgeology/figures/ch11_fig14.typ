// 图 11.14 北美科迪勒拉 CD 铅锌省主要矿床位置与构造地体
#import "iso_lib.typ": *
#set page(width: 14.7cm, height: 14.7cm * 1571 / 1228, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#let W = 1228
#let H = 1571
#let u = 14.7cm / W
#let gray = rgb("#999999")
#let red = rgb("#e82020")
#let pink = rgb("#d850a8")
#let lpurple = rgb("#e8c8e8")
#let lblue = rgb("#7090c0")
#let yellow = rgb("#f8e8b0")
#let teal = rgb("#70d8d0")
#context canvas({
  bg(u, W, H)
  // 海洋背景
  rc(u, 0, 0, W, H, fill: rgb("#c8e8f8"), stroke: none)
  // 北美克拉通与覆盖盆地(浅灰)
  pg(u, ((0,0),(1228,0),(1228,900),(1000,1050),(800,1150),(600,1250),(400,1350),(200,1450),(0,1500)), fill: rgb("#e8e8e8"), stroke: none)
  // 各构造地体带(自北向南)
  let band(pts, fill) = pg(u, pts, fill: fill, stroke: black, sw: 1pt)
  band(((0,100),(300,70),(450,110),(520,180),(470,250),(350,260),(200,220),(0,260)), red)
  band(((350,130),(520,120),(560,200),(470,250)), gray)
  band(((0,280),(200,250),(350,270),(480,310),(420,380),(260,380),(120,360),(0,400)), lblue)
  band(((420,300),(520,260),(620,330),(700,450),(760,600),(760,700),(660,760),(560,680),(500,520),(430,420)), yellow)
  band(((0,400),(120,370),(260,390),(420,400),(520,500),(600,650),(680,780),(640,860),(520,800),(430,650),(330,520),(160,470),(0,460)), lpurple)
  band(((100,500),(330,530),(430,660),(520,810),(640,870),(600,950),(480,900),(380,780),(260,650),(120,600)), gray)
  band(((430,640),(520,610),(600,720),(660,860),(620,960),(540,930),(470,820)), pink)
  band(((0,1000),(200,920),(400,1000),(500,1150),(600,1200),(520,1300),(320,1250),(150,1150),(0,1150)), lblue)
  // 红色与紫色线构造
  let thick(pts, c) = { for i in range(pts.len()-1) { ln(u, pts.at(i).at(0), pts.at(i).at(1), pts.at(i+1).at(0), pts.at(i+1).at(1), c: c, w: 4pt) } }
  thick(((0,1050),(200,980),(350,1010),(450,1080),(520,1180),(560,1280),(600,1400)), red)
  thick(((0,1180),(150,1130),(320,1180),(420,1280),(470,1400),(500,1571)), red)
  thick(((560,800),(600,880),(640,960)), rgb("#a040c0"))
  // 黑色走滑/逆冲断层
  let faults = (
    ((0,160),(250,130),(400,110)),
    ((420,150),(500,190),(540,270)),
    ((600,300),(680,380),(740,500),(800,640),(850,780)),
    ((560,560),(650,700),(720,860),(820,980)),
    ((700,980),(760,1080),(820,1180)),
    ((0,340),(180,300),(320,320),(430,360)),
    ((150,720),(300,760),(420,860),(500,960)))
  for f in faults { thick(f, black) }
  // 矿床点(青色圆)
  let dep(x, y, name, ax: 0, ay: 0, anchor: "west") = {
    dk(u, x, y, 16, fill: teal, stroke: black, sw: 1.5pt)
    txt(u, x + ax, y + ay, name, size: 18pt, anchor: anchor)
  }
  dep(200, 110, [Red Dog], ax: 25, ay: -10)
  txt(u, 330, 70, [U.S.], size: 22pt, c: rgb("#3050a0"))
  dep(730, 470, [Anvil], ax: 20, ay: -20)
  dep(740, 520, [MacMillan Pass], ax: 20, ay: 40)
  dep(770, 590, [Howards Pass], ax: 20, ay: 35)
  dep(760, 640, [Tom & Jason], ax: -80, ay: 45, anchor: "east")
  dep(820, 760, [], ax: 0)
  dep(830, 800, [], ax: 0)
  txt(u, 1000, 260, [加拿大], size: 24pt, c: rgb("#404040"))
  txt(u, 1020, 480, [110°], size: 18pt); txt(u, 1110, 1320, [U.S.], size: 20pt, c: rgb("#404040"))
  txt(u, 60, 30, [70°], size: 18pt); txt(u, 760, 110, [100°], size: 18pt); txt(u, 1100, 250, [60°], size: 18pt)
  txt(u, 20, 120, [170°], size: 18pt); txt(u, 20, 720, [160°], size: 18pt); txt(u, 600, 1440, [150°], size: 18pt)
  txt(u, 760, 1500, [140°], size: 18pt); txt(u, 1080, 1520, [130°], size: 18pt)
  // 网格
  for i in range(1, 8) { ln(u, 0, i * 190, W, i * 190 - 60, c: rgb("#a0b8c8"), w: 0.6pt) }
  for i in range(1, 8) { ln(u, i * 160, 0, i * 160 + 80, H, c: rgb("#a0b8c8"), w: 0.6pt) }
  // 比例尺
  ln(u, 880, 210, 1040, 210, w: 3pt); ln(u, 880, 190, 880, 230, w: 2pt); ln(u, 1040, 190, 1040, 230, w: 2pt)
  txt(u, 870, 160, [0], size: 18pt); txt(u, 1040, 160, [500 km], size: 18pt)
  // 图例
  let lx = 20; let ly = 1040
  let swatch(y, fill, name) = { rc(u, lx, y, 60, 55, fill: fill, stroke: black, sw: 1.2pt); txt(u, lx + 75, y + 27, name, size: 17pt, anchor: "west") }
  swatch(ly, gray, [外带])
  swatch(ly + 70, red, [西安拉斯基区])
  swatch(ly + 140, pink, [海岸深成岩复合体])
  swatch(ly + 210, lpurple, [岛弧带])
  swatch(ly + 280, lblue, [北极带])
  dk(u, lx + 30, ly + 380, 15, fill: teal, stroke: black, sw: 1.2pt); txt(u, lx + 55, ly + 380, [碎屑岩主导型铅锌矿床], size: 15pt, anchor: "west")
  // 右列图例
  let rx = 470
  let sw2(y, fill, name, name2: none) = { rc(u, rx, y, 60, 55, fill: fill, stroke: black, sw: 1.2pt); txt(u, rx + 75, y + (if name2 == none { 27 } else { 12 }), name, size: 17pt, anchor: "west"); if name2 != none { txt(u, rx + 75, y + 42, name2, size: 17pt, anchor: "west") } }
  sw2(ly, yellow, [山间带], name2: [带])
  sw2(ly + 70, gray, [北美], name2: [克拉通/上覆盆地])
  ln(u, rx, ly + 170, rx + 60, ly + 170, c: red, w: 3pt); txt(u, rx + 75, ly + 170, [大型逆冲断层], size: 17pt, anchor: "west")
  ln(u, rx, ly + 200, rx + 60, ly + 200, c: red, w: 3pt); txt(u, rx + 75, ly + 200, [转换断层], size: 17pt, anchor: "west")
  ln(u, rx, ly + 230, rx + 60, ly + 230, c: rgb("#a040c0"), w: 3pt); txt(u, rx + 75, ly + 230, [Ridge], size: 17pt, anchor: "west")
  ln(u, rx, ly + 260, rx + 60, ly + 260, c: black, w: 3pt); txt(u, rx + 75, ly + 260, [走滑], size: 17pt, anchor: "west")
  ln(u, rx, ly + 290, rx + 60, ly + 290, c: black, w: 3pt); txt(u, rx + 75, ly + 290, [逆冲], size: 17pt, anchor: "west")
  txt(u, 1080, 1555, [PP-4117-12], size: 12pt)
})
