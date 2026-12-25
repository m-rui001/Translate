// 图 9.4 VHMS 矿床远/近端全岩 δ18O 与同位素对比、Cu/(Cu+Zn) 关系
#import "iso_lib.typ": *
#set page(width: 13cm, height: 13cm * 2200 / 1460, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1460
#let H = 2200
#let u = 13cm / W

#let mark(x, y, typ, col, sc: 1) = {
  let s = 10 * sc
  if typ == "c" { dk(u, x, y, s, fill: col, stroke: col, sw: 1pt) }
  else if typ == "s" { rc(u, x - s, y - s, 2*s, 2*s, fill: col, stroke: col, sw: 1pt) }
  else if typ == "t" { pg(u, ((x, y - s), (x + s, y + s), (x - s, y + s)), fill: col, stroke: col, sw: 1pt) }
  else if typ == "d" { pg(u, ((x, y - s), (x + s, y), (x, y + s), (x - s, y)), fill: col, stroke: col, sw: 1pt) }
}

#let legend(x, y) = {
  mark(x + 20, y, "c", rgb("#2a4b9b")); txt(u, x + 45, y, [镁铁质], size: 9pt, anchor: "west")
  mark(x + 20, y + 28, "c", rgb("#1f5f2a")); txt(u, x + 45, y + 28, [双峰式-镁铁质], size: 9pt, anchor: "west")
  mark(x + 20, y + 56, "s", rgb("#e08a3a")); txt(u, x + 45, y + 56, [双峰式-长英质], size: 9pt, anchor: "west")
  mark(x + 20, y + 84, "s", rgb("#c0392b")); txt(u, x + 45, y + 84, [硅质碎屑-长英质], size: 9pt, anchor: "west")
}

#let panel(x, y, w, h, lab, xl, yl) = {
  frame(u, x, y, w, h, sw: 1.1pt)
  txt(u, x + 18, y + 24, lab, size: 17pt, weight: "bold")
  txt(u, x + w/2, y + h + 38, xl, size: 13pt)
  txt(u, x - 38, y + h/2, yl, size: 13pt, rot: -90deg)
}

#context canvas({
  bg(u, W, H)
  panel(95, 40, 590, 440, [(a)], [年龄 (Ma)], [$δ^(18)"O"$ 远端 (‰)])
  panel(830, 40, 590, 440, [(b)], [年龄 (Ma)], [$δ^(18)"O"$ 近端 (‰)])
  panel(95, 600, 590, 440, [(c)], [年龄 (Ma)], [$δ^(18)"O"$ distal − $δ^(18)"O"$ 近端 (‰)])
  panel(830, 600, 590, 440, [(d)], [$δ^(18)"O"$ 近端 (‰)], [$δ^(18)"O"$ distal − $δ^(18)"O"$ 近端 (‰)])
  panel(95, 1160, 590, 440, [(e)], [$δ^(18)"O"$ 远端 (‰)], [100Cu/(Cu+Zn)])
  panel(830, 1160, 590, 440, [(f)], [$δ^(18)"O"$ 近端 (‰)], [100Cu/(Cu+Zn)])
  // a/b/c 共用 x 0-3500
  for (x0, y0) in ((95, 40), (830, 40), (95, 600)) {
    for (i, v) in (0, 500, 1000, 1500, 2000, 2500, 3000, 3500).enumerate() {
      let x = x0 + 580 - i * 89
      txt(u, x, y0 + 480, str(v), size: 10pt)
    }
  }
  // a: y 0-18
  for (i, v) in (0, 2, 4, 6, 8, 10, 12, 14, 16, 18).enumerate() { txt(u, 80, 480 - i * 48, str(v), size: 10pt, anchor: "east") }
  // b: y 2-12
  for (i, v) in (2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12).enumerate() { txt(u, 815, 480 - i * 43, str(v), size: 10pt, anchor: "east") }
  // c: y 0-12
  for (i, v) in (0, 2, 4, 6, 8, 10, 12).enumerate() { txt(u, 80, 1040 - i * 72, str(v), size: 10pt, anchor: "east") }
  // d: x 2-12, y 0-12
  for (i, v) in (2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12).enumerate() { txt(u, 830 + i * 58, 1080, str(v), size: 10pt) }
  for (i, v) in (0, 2, 4, 6, 8, 10, 12).enumerate() { txt(u, 815, 1040 - i * 72, str(v), size: 10pt, anchor: "east") }
  // e: x 4-18, y 0-100
  for (i, v) in (4, 6, 8, 10, 12, 14, 16, 18).enumerate() { txt(u, 95 + i * 82, 1640, str(v), size: 10pt) }
  for (i, v) in (0, 20, 40, 60, 80, 100).enumerate() { txt(u, 80, 1600 - i * 88, str(v), size: 10pt, anchor: "east") }
  // f: x 2-12, y 0-100
  for (i, v) in (2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12).enumerate() { txt(u, 830 + i * 58, 1640, str(v), size: 10pt) }
  for (i, v) in (0, 20, 40, 60, 80, 100).enumerate() { txt(u, 815, 1600 - i * 88, str(v), size: 10pt, anchor: "east") }
  // a 数据
  for (x, y, typ, col) in ((2700, 9.0, "c", rgb("#1f5f2a")), (2700, 12.2, "c", rgb("#1f5f2a")), (2700, 14.0, "c", rgb("#1f5f2a")), (2500, 9.0, "c", rgb("#1f5f2a")),
    (2500, 8.6, "c", rgb("#1f5f2a")), (2500, 8.0, "c", rgb("#1f5f2a")), (2500, 7.4, "c", rgb("#1f5f2a")), (2500, 6.4, "c", rgb("#1f5f2a")), (2500, 5.0, "c", rgb("#1f5f2a")),
    (1850, 13.5, "c", rgb("#2a4b9b")), (2000, 10.0, "c", rgb("#1f5f2a")), (1800, 7.4, "c", rgb("#1f5f2a")), (1700, 7.0, "c", rgb("#1f5f2a")), (1200, 9.5, "c", rgb("#1f5f2a")),
    (450, 15.0, "s", rgb("#c0392b")), (450, 13.0, "s", rgb("#c0392b")), (450, 11.0, "s", rgb("#e08a3a")), (450, 10.5, "s", rgb("#e08a3a")), (450, 10.2, "s", rgb("#c0392b")),
    (450, 9.8, "s", rgb("#e08a3a")), (300, 16.7, "s", rgb("#c0392b")), (200, 14.0, "c", rgb("#2a4b9b")), (100, 11.2, "s", rgb("#e08a3a")), (50, 9.7, "s", rgb("#e08a3a")),
    (40, 16.9, "s", rgb("#e08a3a")), (2650, 11.8, "s", rgb("#e08a3a"))) {
    mark(95 + 580 - x / 3500 * 580, 480 - y / 18 * 440, typ, col)
  }
  legend(140, 365)
  // b 数据
  for (x, y, typ, col) in ((2700, 5.5, "c", rgb("#1f5f2a")), (2700, 11.0, "c", rgb("#1f5f2a")), (2700, 9.0, "c", rgb("#1f5f2a")), (2700, 6.0, "c", rgb("#1f5f2a")),
    (2700, 4.0, "c", rgb("#1f5f2a")), (2650, 3.3, "c", rgb("#1f5f2a")), (2650, 4.4, "c", rgb("#1f5f2a")), (2400, 5.7, "c", rgb("#1f5f2a")), (1850, 6.6, "c", rgb("#2a4b9b")),
    (1800, 7.2, "c", rgb("#1f5f2a")), (1800, 5.5, "c", rgb("#1f5f2a")), (1800, 5.0, "c", rgb("#1f5f2a")), (1750, 4.0, "c", rgb("#1f5f2a")), (1300, 8.5, "c", rgb("#1f5f2a")),
    (550, 12.0, "s", rgb("#c0392b")), (550, 9.8, "s", rgb("#e08a3a")), (500, 8.7, "s", rgb("#c0392b")), (480, 8.2, "s", rgb("#e08a3a")), (480, 8.9, "s", rgb("#c0392b")),
    (420, 6.6, "s", rgb("#c0392b")), (250, 8.1, "s", rgb("#e08a3a")), (250, 8.3, "s", rgb("#c0392b")), (220, 7.8, "s", rgb("#e08a3a")), (150, 6.8, "s", rgb("#e08a3a")),
    (100, 7.8, "s", rgb("#e08a3a")), (100, 2.9, "c", rgb("#2a4b9b")), (2650, 9.0, "s", rgb("#e08a3a"))) {
    mark(830 + 580 - x / 3500 * 580, 480 - (y - 2) / 10 * 440, typ, col)
  }
  legend(870, 365)
  // c 数据
  for (x, y, typ, col) in ((2700, 3.5, "c", rgb("#1f5f2a")), (2700, 5.8, "c", rgb("#1f5f2a")), (2700, 4.8, "c", rgb("#1f5f2a")), (2700, 5.2, "c", rgb("#1f5f2a")),
    (2700, 4.5, "c", rgb("#1f5f2a")), (2700, 2.8, "c", rgb("#1f5f2a")), (2700, 1.3, "c", rgb("#1f5f2a")), (2650, 1.0, "c", rgb("#1f5f2a")), (2600, 6.0, "c", rgb("#1f5f2a")),
    (2600, 4.8, "c", rgb("#1f5f2a")), (2600, 3.5, "c", rgb("#1f5f2a")), (2600, 2.8, "c", rgb("#1f5f2a")), (2600, 2.0, "c", rgb("#1f5f2a")), (2600, 1.5, "c", rgb("#1f5f2a")),
    (1850, 6.8, "c", rgb("#2a4b9b")), (1850, 5.0, "c", rgb("#1f5f2a")), (1800, 2.0, "c", rgb("#1f5f2a")), (1800, 2.8, "c", rgb("#1f5f2a")), (1250, 1.0, "c", rgb("#1f5f2a")),
    (500, 9.8, "s", rgb("#c0392b")), (500, 5.0, "s", rgb("#e08a3a")), (480, 4.8, "s", rgb("#c0392b")), (450, 6.5, "s", rgb("#c0392b")), (300, 3.1, "s", rgb("#e08a3a")),
    (250, 1.8, "s", rgb("#e08a3a")), (150, 1.0, "s", rgb("#e08a3a")), (100, 3.0, "s", rgb("#c0392b")), (100, 10.2, "s", rgb("#c0392b")), (50, 2.0, "s", rgb("#e08a3a")),
    (0, 11.0, "c", rgb("#2a4b9b")), (600, 0.1, "s", rgb("#e08a3a"))) {
    mark(95 + 580 - x / 3500 * 580, 1040 - y / 12 * 440, typ, col)
  }
  legend(140, 915)
  // d 数据
  for (x, y, typ, col) in ((2.8, 11.3, "c", rgb("#2a4b9b")), (3.2, 6.0, "c", rgb("#2a4b9b")), (3.9, 4.9, "c", rgb("#1f5f2a")), (3.6, 5.4, "c", rgb("#1f5f2a")),
    (4.3, 3.9, "c", rgb("#1f5f2a")), (4.7, 5.4, "c", rgb("#1f5f2a")), (4.8, 2.8, "c", rgb("#1f5f2a")), (4.8, 2.7, "c", rgb("#1f5f2a")), (5.4, 3.4, "c", rgb("#1f5f2a")),
    (5.4, 1.9, "c", rgb("#1f5f2a")), (6.1, 5.5, "c", rgb("#1f5f2a")), (6.3, 6.0, "c", rgb("#1f5f2a")), (6.7, 8.1, "c", rgb("#1f5f2a")), (6.6, 10.1, "s", rgb("#e08a3a")),
    (6.3, 8.0, "c", rgb("#1f5f2a")), (6.3, 3.5, "c", rgb("#1f5f2a")), (7.9, 5.0, "s", rgb("#e08a3a")), (8.5, 3.0, "s", rgb("#e08a3a")), (8.6, 1.7, "s", rgb("#e08a3a")),
    (8.1, 2.3, "s", rgb("#e08a3a")), (8.5, 6.5, "s", rgb("#c0392b")), (8.7, 1.0, "c", rgb("#1f5f2a")), (8.7, 3.2, "c", rgb("#1f5f2a")), (9.8, 1.8, "s", rgb("#e08a3a")),
    (9.8, 0.9, "s", rgb("#e08a3a")), (10.8, 1.4, "c", rgb("#1f5f2a")), (11.0, 4.8, "c", rgb("#1f5f2a")), (12.0, 4.8, "s", rgb("#c0392b")), (6.5, 0.0, "s", rgb("#e08a3a")),
    (7.0, 0.0, "s", rgb("#e08a3a"))) {
    mark(830 + (x - 2) / 10 * 580, 1040 - y / 12 * 440, typ, col)
  }
  legend(870, 915)
  // e 数据
  for (x, y, typ, col) in ((5.0, 88, "c", rgb("#1f5f2a")), (7.2, 22, "c", rgb("#1f5f2a")), (7.2, 45, "c", rgb("#1f5f2a")), (8.0, 64, "c", rgb("#1f5f2a")),
    (8.0, 8, "c", rgb("#1f5f2a")), (8.2, 47, "c", rgb("#1f5f2a")), (9.2, 21, "c", rgb("#1f5f2a")), (9.5, 42, "c", rgb("#1f5f2a")), (9.8, 96, "c", rgb("#1f5f2a")),
    (10.2, 13, "s", rgb("#e08a3a")), (10.3, 7, "s", rgb("#e08a3a")), (10.2, 37, "c", rgb("#1f5f2a")), (11.3, 14, "s", rgb("#c0392b")), (12.0, 13, "s", rgb("#e08a3a")),
    (13.5, 2, "s", rgb("#c0392b")), (13.6, 45, "c", rgb("#2a4b9b")), (13.5, 35, "c", rgb("#1f5f2a")), (17.0, 60, "s", rgb("#c0392b")), (17.0, 25, "s", rgb("#e08a3a")),
    (17.0, 90, "c", rgb("#2a4b9b"))) {
    mark(95 + (x - 4) / 14 * 580, 1600 - y / 100 * 440, typ, col)
  }
  legend(450, 1260)
  // f 数据
  for (x, y, typ, col) in ((2.9, 90, "c", rgb("#2a4b9b")), (3.1, 64, "c", rgb("#1f5f2a")), (3.5, 6, "c", rgb("#1f5f2a")), (3.8, 37, "c", rgb("#1f5f2a")),
    (3.9, 46, "c", rgb("#1f5f2a")), (4.4, 22, "c", rgb("#1f5f2a")), (4.4, 47, "c", rgb("#1f5f2a")), (4.9, 42, "c", rgb("#1f5f2a")), (5.3, 96, "c", rgb("#1f5f2a")),
    (5.4, 7, "c", rgb("#1f5f2a")), (6.5, 34, "c", rgb("#1f5f2a")), (6.5, 60, "s", rgb("#c0392b")), (6.5, 47, "c", rgb("#2a4b9b")), (6.8, 10, "s", rgb("#e08a3a")),
    (6.8, 25, "s", rgb("#e08a3a")), (7.8, 15, "s", rgb("#e08a3a")), (8.2, 2, "s", rgb("#e08a3a")), (8.2, 4, "s", rgb("#e08a3a")), (8.3, 3, "s", rgb("#e08a3a")),
    (8.5, 33, "s", rgb("#c0392b")), (8.6, 21, "c", rgb("#1f5f2a")), (8.7, 17, "c", rgb("#1f5f2a")), (9.8, 13, "s", rgb("#e08a3a")), (11.0, 27, "c", rgb("#1f5f2a"))) {
    mark(830 + (x - 2) / 10 * 580, 1600 - y / 100 * 440, typ, col)
  }
  legend(1170, 1260)
  // c 中的 -1‰ 箭头
  ar(u, 100, 1000, 160, 1000, c: rgb("#888888"), w: 3pt); txt(u, 110, 985, [-1‰], size: 10pt)
  ar(u, 75, 850, 110, 850, c: rgb("#1f5f2a"), w: 6pt); txt(u, 80, 825, [-1‰], size: 10pt)
})
