// 图 11.2 澳大利亚北部卡奔塔利亚锌带碎屑岩主导型铅锌矿床位置与前景
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 677 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 677
#let u = 15cm / W
#let lblue = rgb("#cfe8f0")
#let green = rgb("#8ec87a")
#let dgreen = rgb("#3f9a55")
#let brown = rgb("#a87858")
#let tan = rgb("#f0d8b0")
#let pink = rgb("#e88098")
#let purple = rgb("#8070c0")
#let orange = rgb("#e89040")
#let cyan = rgb("#40c8d8")
#let tealm = rgb("#60a890")
#let bluegrey = rgb("#7090b8")
#context canvas({
  bg(u, W, H)
  // 主地图框
  rc(u, 8, 8, 790, 660, fill: rgb("#e8f0d8"), stroke: black, sw: 1.5pt)
  // 海洋
  pg(u, ((8,8),(480,8),(520,120),(560,180),(460,300),(420,360),(360,470),(300,560),(8,660)), fill: lblue, stroke: rgb("#4a70a8"), sw: 1.2pt)
  // 陆地各时代单元示意
  pg(u, ((120,20),(300,40),(380,80),(360,140),(280,200),(230,160),(160,120),(110,70)), fill: green, stroke: none)
  pg(u, ((430,120),(560,150),(600,220),(560,300),(500,340),(460,280),(420,220)), fill: tan, stroke: none)
  pg(u, ((140,300),(260,280),(360,360),(330,430),(260,480),(180,430),(120,380)), fill: brown, stroke: none)
  pg(u, ((380,330),(500,320),(560,430),(520,520),(440,560),(380,480),(350,400)), fill: lblue, stroke: none)
  pg(u, ((520,430),(640,420),(700,520),(660,600),(580,580),(540,500)), fill: rgb("#d8e8c8"), stroke: none)
  pg(u, ((60,450),(160,440),(240,520),(200,630),(100,650),(50,560)), fill: brown, stroke: none)
  // 关键成矿带小斑块
  for (x, y) in ((490,210),(520,260),(480,320),(540,360),(500,410),(580,470),(300,390)) { el(u, x, y, 28, 14, fill: dgreen, stroke: none) }
  for (x, y) in ((250,110),(270,130),(290,150),(470,180),(500,230)) { el(u, x, y, 18, 12, fill: brown, stroke: none) }
  for (x, y) in ((80,300),(100,330),(120,350),(140,380)) { el(u, x, y, 22, 10, fill: pink, stroke: none) }
  // 经度/纬度
  for (x, s) in ((300, "136°"), (560, "140°")) { ln(u, x, 8, x, 22, w: 1pt); txt(u, x, 22, s, size: 12pt) }
  for (y, s) in ((260, "18°"), (580, "22°")) { ln(u, 798, y, 780, y, w: 1pt); txt(u, 770, y, s, size: 12pt, anchor: "east") }
  // 矿床点
  let dep(x, y, name, ax: 0, ay: 0) = {
    el(u, x, y, 12, 12, fill: cyan, stroke: black, sw: 1.4pt)
    txt(u, x + ax, y + ay, name, size: 12pt, anchor: if ax > 0 { "west" } else if ax < 0 { "east" } else { "center" })
  }
  dep(290, 120, [McArthur], ax: 0, ay: 28); txt(u, 290, 45, [地区], size: 11pt)
  dep(450, 210, [Walford], ax: 0, ay: 0); txt(u, 450, 235, [Walford 溪], size: 11pt)
  dep(470, 280, [Century], ax: -18, ay: 15)
  dep(530, 355, [Lady Loretta], ax: 18, ay: 10)
  dep(560, 410, [Dugald River], ax: 18, ay: 10)
  dep(537, 430, [Hilton-George Fisher], ax: -18, ay: 5)
  dep(545, 460, [伊萨山], ax: -18, ay: 15)
  txt(u, 165, 165, [NT], size: 16pt); txt(u, 635, 235, [昆士兰], size: 14pt)
  // 比例尺
  ln(u, 330, 630, 480, 630, w: 2pt); ln(u, 330, 622, 330, 638, w: 1.5pt); ln(u, 480, 622, 480, 638, w: 1.5pt)
  txt(u, 325, 620, [0], size: 11pt); txt(u, 505, 620, [250 km], size: 11pt)
  txt(u, 760, 665, [PP-4117-11], size: 9pt)
  // 澳大利亚定位图
  rc(u, 820, 8, 330, 330, fill: rgb("#eaf4f8"), stroke: black, sw: 1.5pt, radius: 2mm)
  pg(u, ((860,100),(930,70),(1010,80),(1060,120),(1050,180),(1100,230),(1080,290),(1010,320),(950,300),(900,330),(860,290),(840,220),(850,160)), fill: rgb("#f0c898"), stroke: rgb("#3a5a88"), sw: 1.3pt)
  rc(u, 970, 85, 70, 105, stroke: rgb("#c03030"), sw: 3pt)
  txt(u, 1005, 100, [NT], size: 10pt)
  txt(u, 895, 180, [WA], size: 10pt); txt(u, 1010, 220, [SA], size: 10pt); txt(u, 1090, 170, [昆士兰], size: 10pt)
  txt(u, 1085, 245, [新南威尔士], size: 10pt); txt(u, 1080, 285, [维多利亚], size: 10pt); txt(u, 1120, 320, [塔斯马尼亚], size: 9pt)
  el(u, 1120, 320, 5, 4, fill: rgb("#f0c898"), stroke: rgb("#3a5a88"), sw: 1pt)
  // 图例
  txt(u, 1175, 20, [新生代], size: 12pt)
  rc(u, 1180, 30, 55, 45, fill: tan, stroke: black, sw: 1.2pt)
  txt(u, 1180, 100, [中生代], size: 12pt); rc(u, 1180, 110, 55, 45, fill: green, stroke: black, sw: 1.2pt)
  txt(u, 1180, 180, [古生代], size: 12pt); rc(u, 1180, 190, 55, 45, fill: lblue, stroke: black, sw: 1.2pt)
  txt(u, 1180, 260, [新元古代], size: 12pt); rc(u, 1180, 270, 55, 45, fill: brown, stroke: black, sw: 1.2pt)
  // 右图例
  txt(u, 1250, 20, [中元古代], size: 12pt)
  rc(u, 1255, 30, 50, 42, fill: bluegrey, stroke: black, sw: 1.2pt); txt(u, 1320, 32, [镁铁质侵入岩], size: 11pt)
  rc(u, 1255, 78, 50, 42, fill: tealm, stroke: black, sw: 1.2pt); txt(u, 1320, 80, [沉积岩和], size: 10pt); txt(u, 1320, 95, [变质岩], size: 10pt)
  rc(u, 1255, 126, 50, 42, fill: pink, stroke: black, sw: 1.2pt); txt(u, 1320, 128, [花岗质岩石], size: 11pt)
  txt(u, 1250, 190, [古—中元古代], size: 11pt)
  rc(u, 1255, 200, 50, 42, fill: brown, stroke: black, sw: 1.2pt); txt(u, 1320, 202, [沉积岩和], size: 10pt); txt(u, 1320, 217, [变质岩], size: 10pt)
  txt(u, 1250, 265, [古元古代], size: 12pt)
  rc(u, 1255, 275, 50, 38, fill: green, stroke: black, sw: 1.2pt); txt(u, 1320, 277, [镁铁质喷出岩], size: 11pt)
  rc(u, 1255, 320, 50, 38, fill: purple, stroke: black, sw: 1.2pt); txt(u, 1320, 322, [镁铁质侵入岩], size: 11pt)
  rc(u, 1255, 365, 50, 38, fill: brown, stroke: black, sw: 1.2pt); txt(u, 1320, 367, [沉积岩和], size: 10pt); txt(u, 1320, 382, [变质岩], size: 10pt)
  rc(u, 1255, 410, 50, 38, fill: pink, stroke: black, sw: 1.2pt); txt(u, 1320, 412, [花岗质岩石], size: 11pt)
  rc(u, 1255, 455, 50, 38, fill: orange, stroke: black, sw: 1.2pt); txt(u, 1320, 457, [长英质火山岩], size: 11pt)
  ln(u, 1255, 520, 1310, 520, w: 2pt); txt(u, 1320, 520, [断层], size: 11pt)
  el(u, 1280, 570, 12, 12, fill: cyan, stroke: black, sw: 1.2pt); txt(u, 1320, 562, [碎屑岩主导型], size: 11pt); txt(u, 1320, 580, [铅锌矿床], size: 11pt)
})
