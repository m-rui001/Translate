// 图 14.6 沉积成岩-表生富集铜矿床模型及 δ65Cu 直方图
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 1111 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 1111
#let u = 15cm / W
#let sand = rgb("#e8d0a0")
#let sand2 = rgb("#d8b880")
#let gray = rgb("#a0a0a0")
#let dgray = rgb("#707070")
#let pink = rgb("#e8a898")
#let brown = rgb("#b8a090")
#let water = rgb("#c8d8e8")
#let green = rgb("#70b060")
#context canvas({
  bg(u, W, H)
  // ===== 直方图 =====
  let hx = 55; let hy = 20; let hw = 610; let hh = 250
  frame(u, hx, hy, hw, hh, sw: 1.5pt)
  let fx(v) = hx + (v + 10) / 22 * hw
  let fy(v) = hy + hh - v / 80 * hh
  for v in range(-10, 11, step: 2) { ln(u, fx(v), hy + hh, fx(v), hy + hh - 8, w: 1pt); txt(u, fx(v), hy + hh + 22, str(v), size: 8.5pt) }
  for v in range(0, 81, step: 10) { ln(u, hx, fy(v), hx + 10, fy(v), w: 1pt); txt(u, hx - 8, fy(v), str(v), size: 8.5pt, anchor: "east") }
  txt(u, 18, hy + hh/2, [计数], size: 9pt, rot: -90deg)
  txt(u, hx + hw/2, hy + hh + 55, [$δ^(65)"Cu"$], size: 9.5pt)
  txt(u, 430, 38, [深生成铜矿], size: 9.5pt)
  let bar(a, b, v, c) = rc(u, fx(a), fy(v), fx(b) - fx(a), hy + hh - fy(v), fill: c, stroke: none)
  bar(-2.6, -2.0, 8, gray); bar(-2.0, -1.4, 32, gray); bar(-1.4, -0.8, 60, black); bar(-0.8, -0.2, 30, gray); bar(-0.2, 0.4, 21, black); bar(0.4, 1.0, 47, gray); bar(1.0, 1.6, 48, gray); bar(1.6, 2.2, 49, gray); bar(2.2, 2.8, 25, gray); bar(2.8, 3.4, 12, gray); bar(3.4, 4.0, 10, gray); bar(4.0, 4.6, 6, gray)
  // 注释
  txt(u, 165, 105, [还原], size: 8.5pt); txt(u, 150, 138, [Cu 迁移], size: 8.5pt)
  ar(u, 225, 145, 235, 180, w: 1.5pt)
  el(u, 250, 200, 14, 14, fill: white, stroke: black, sw: 1.2pt); txt(u, 250, 200, [1], size: 8.5pt)
  txt(u, 580, 150, [氧化], size: 8.5pt); txt(u, 560, 183, [Cu 迁移], size: 8.5pt)
  ar(u, 540, 195, 485, 228, w: 1.2pt)
  el(u, 400, 240, 14, 14, fill: white, stroke: black, sw: 1.2pt); txt(u, 400, 240, [3], size: 8.5pt)
  el(u, 330, 45, 14, 14, fill: white, stroke: black, sw: 1.2pt); txt(u, 330, 45, [2], size: 8.5pt)
  // 图例
  rc(u, 700, 35, 420, 205, fill: white, stroke: black, sw: 1.5pt)
  let leg(y, fill, num, name) = { rc(u, 735, y, 70, 42, fill: fill, stroke: none); el(u, 770, y + 21, 16, 16, fill: white, stroke: black, sw: 1.2pt); txt(u, 770, y + 21, num, size: 9pt); txt(u, 825, y + 21, name, size: 9.5pt, anchor: "west") }
  leg(50, black, [1], [沉积铜]); leg(100, dgray, [2], [深生矿石]); leg(150, gray, [3], [表生富集])
  // ===== 地形与块体 =====
  // 天空
  rc(u, 0, 312, W, 62, fill: rgb("#e8f4f8"), stroke: none)
  // 山脉
  pg(u, ((420,355),(520,310),(600,270),(700,240),(820,250),(900,280),(980,300),(1050,320),(1120,335),(1200,350),(1300,380),(1400,410),(1445,430),(1445,360),(1300,330),(1150,310),(1000,290),(850,270),(700,255),(580,280),(470,330)), fill: gray, stroke: black, sw: 1pt)
  // 森林
  for i in range(35) { let x = 480 + i * 26; let y = 340 - (if i < 12 { i * 3 } else if i < 24 { 36 - (i - 12) * 2 } else { 12 + (i - 24) * 1 }); pg(u, ((x, y - 25),(x + 10, y),(x - 10, y)), fill: green, stroke: rgb("#306030"), sw: 0.6pt); rc(u, x - 2, y, 4, 8, fill: brown) }
  // 地表线
  let surf = ((20,430),(150,440),(300,480),(420,470),(560,440),(700,430),(850,410),(1000,395),(1150,390),(1300,400),(1440,430))
  for i in range(surf.len()-1) { ln(u, surf.at(i).at(0), surf.at(i).at(1), surf.at(i+1).at(0), surf.at(i+1).at(1), w: 2pt) }
  // 地形以下块体
  pg(u, ((20,430),(150,440),(300,480),(420,470),(560,440),(700,430),(850,410),(1000,395),(1150,390),(1300,400),(1440,430),(1440,1000),(20,1000)), fill: sand, stroke: black, sw: 1.5pt)
  // 虚线地下水位
  ln(u, 20, 545, 1440, 500, w: 2pt, dash: "dashed")
  // 上部层
  pg(u, ((20,600),(1440,575),(1440,1000),(20,1000)), fill: sand2, stroke: none)
  // 蒸发岩(白色层带)
  pg(u, ((20,720),(200,700),(400,740),(600,720),(800,760),(1000,720),(1200,760),(1440,730),(1440,840),(1200,860),(1000,820),(800,860),(600,820),(400,840),(200,800),(20,820)), fill: rgb("#f8f8f8"), stroke: black, sw: 1pt)
  for i in range(14) { let x = 650 + i * 55; ln(u, x, 745 + (calc.rem(i, 2)) * 20, x + 30, 745 + (calc.rem(i, 2)) * 20, w: 1pt) }
  txt(u, 390, 740, [蒸发岩], size: 9.5pt)
  // 红层
  pg(u, ((20,840),(300,860),(600,840),(900,880),(1200,870),(1440,850),(1440,930),(1200,950),(900,940),(600,920),(300,940),(20,920)), fill: pink, stroke: black, sw: 1pt)
  txt(u, 460, 900, [红层], size: 9.5pt)
  // 基底
  pg(u, ((20,930),(300,950),(600,930),(900,950),(1200,960),(1440,920),(1440,1000),(20,1000)), fill: gray, stroke: black, sw: 1.5pt)
  pg(u, ((20,930),(300,950),(600,930),(900,950),(1200,960),(1440,920),(1440,1000),(20,1000)), fill: gray, stroke: black, sw: 1.5pt)
  txt(u, 1150, 965, [基底岩石], size: 9.5pt)
  // 双峰火山岩
  pg(u, ((180,1000),(240,880),(300,999),(300,1000)), fill: rgb("#c8c8d8"), stroke: black, sw: 1pt)
  txt(u, 260, 1048, [双峰式火山岩], size: 9pt)
  // 侵入体
  pg(u, ((860,700),(820,620),(860,540),(930,500),(1010,510),(1050,580),(1020,650),(1040,730),(1080,820),(1020,900),(900,900),(850,810)), fill: rgb("#d8b890"), stroke: black, sw: 1.2pt)
  pg(u, ((860,700),(820,620),(860,540),(930,500),(1010,510),(1050,580),(1020,650),(1040,730),(1080,820),(1020,900),(900,900),(850,810)), fill: rgb("#d8b890"), stroke: black, sw: 1.2pt)
  // 侵入体十字纹
  for i in range(12) { for j in range(10) { if calc.rem(i + j, 2) == 0 { ln(u, 880 + i * 14, 560 + j * 30, 890 + i * 14, 590 + j * 30, w: 0.8pt); ln(u, 890 + i * 14, 560 + j * 30, 880 + i * 14, 590 + j * 30, w: 0.8pt) } } }
  // 矿化框 1
  rc(u, 240, 790, 345, 140, fill: rgb("#e8c080"), stroke: black, sw: 1.5pt)
  el(u, 310, 870, 22, 22, fill: white, stroke: black, sw: 1.5pt); txt(u, 310, 870, [1], size: 12pt)
  // 框 2
  rc(u, 870, 560, 190, 190, fill: gray, stroke: black, sw: 2pt)
  el(u, 1000, 650, 22, 22, fill: white, stroke: black, sw: 1.5pt); txt(u, 1000, 650, [2], size: 12pt)
  txt(u, 975, 720, [裂隙], size: 9pt)
  // 框 3
  rc(u, 1090, 450, 200, 150, fill: gray, stroke: black, sw: 2pt)
  el(u, 1190, 540, 22, 22, fill: white, stroke: black, sw: 1.5pt); txt(u, 1190, 540, [3], size: 12pt)
  // 箭头
  ar(u, 1110, 380, 1110, 445, w: 2pt); ar(u, 1230, 380, 1230, 445, w: 2pt)
  // 侧标注
  txt(u, 1310, 450, [淋滤帽：], size: 9pt, anchor: "west"); txt(u, 1310, 492, [$δ^(65)"Cu"$ 亏损], size: 9pt, anchor: "west")
  txt(u, 1310, 540, [富集：], size: 9pt, anchor: "west"); txt(u, 1310, 582, [$δ^(65)"Cu"$ 富集], size: 9pt, anchor: "west")
  pg(u, ((1300,490),(1320,490),(1310,505)), fill: black)
  // 红色床层内箭头
  for i in range(6) { let x = 200 + i * 65; ar(u, x, 880, x - 15, 840, w: 1.5pt) }
  // 标注
  txt(u, 1350, 1040, [H. Frieman '16], size: 8.5pt, rot: -90deg)
})
