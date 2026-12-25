// 图 7.1：领取 1801 年《汇刊》第 2 部分的签名登记簿页（含沃伦·黑斯廷斯、哥廷根大学等签名）。
// 整页登记簿扫描件重排：手写体用 Brush Script MT 近似；行号 11–35 按原图位置排列。
// 页面 15 × 21.59 cm，与原图（1371 × 1973）同比例；坐标按原图像素换算。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let H = W * 1973 / 1371
#let u = W / 1371
#let dx(x) = x * u * 1cm
#let dy(y) = y * u * 1cm
#let script = ("Brush Script MT", "Lucida Handwriting", "Times New Roman")

// 台账条目（行号、签名文字）——按原图自上而下；潦草处依可见字形转写
#let rows = (
  (11, [Huddesford]),
  (12, [M#super[r] Mouthe, by M#super[r] Pearson]),
  (13, [M#super[r] Pearson]),
  (14, [James Keir Esq#super[r] of the Buchanans Lun:]),
  (15, [W#super[m] Wyrall]),
  (16, [Baron Maseres Esq#super[r] by S. White & Stevens]),
  (17, [Charles Hatchett.]),
  (18, [J. Hinckley]),
  (19, [W#super[m] Baxter]),
  (20, [Warren Hastings.]),
  (21, [E. W. Gray]),
  (22, [J. Bennett]),
  (23, [Cha#super[s] Wilkins]),
  (24, [Cha#super[s] Wilkins for J. L. Wilkins Esq#super[r]]),
  (25, [Palmerston]),
  (26, [Romney]),
  (27, [W#super[m] Marsden]),
  (28, [John Crisp by W#super[m] M.]),
  (29, [Library at Goettingen by Geo: B.]),
  (30, [Geo: B.]),
  (31, [Thomas Young]),
  (32, [Gran#super[t] Wollaston]),
  (33, [Gilbert Wilson]),
  (34, [George Shaw.]),
  (35, [His Royal Highness the Dam’d Bloody Devil]),
)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: script, fill: rgb("#3f2f1c"), lang: "en")

// ---------- 登记簿底页与装订边 ----------
#place(top + left, rect(width: 100%, height: 100%, fill: rgb("#e9e2cb"), stroke: none))
// 左侧皮革边 + 顶部书脊暗边
#place(top + left, dx: 0cm, dy: 0cm, rect(width: 92 * u * 1cm, height: 100%, fill: rgb("#5c4a33"), stroke: none))
#place(top + left, dx: 0cm, dy: 0cm, rect(width: 100%, height: 46 * u * 1cm, fill: rgb("#5c4a33"), stroke: none))
// 右侧翻页边
#place(top + left, dx: 1295 * u * 1cm, dy: 46 * u * 1cm, rect(width: 76 * u * 1cm, height: 100%, fill: rgb("#d6ccb2"), stroke: none))

// 横格线（每 65px 一条淡线）与红色页边线
#for i in range(0, 30) {
  let y = 200 + i * 65
  place(top + left, dx: dx(92), dy: dy(y), rect(width: 1205 * u * 1cm, height: 0pt, stroke: (paint: rgb("#cfc7b0"), thickness: 0.45pt)))
}
#place(top + left, dx: dx(283), dy: dy(92), rect(width: 0pt, height: 1850 * u * 1cm, stroke: (paint: rgb("#b98a7e"), thickness: 0.6pt)))

// ---------- 页眉 ----------
#place(top + left, dx: dx(250), dy: dy(90), text(size: 24pt)[Part 2#super[d] for the year 1801.])
#place(top + left, dx: dx(110), dy: dy(190), rect(width: 1180 * u * 1cm, height: 0pt, stroke: (paint: rgb("#3a2b1a"), thickness: 1.1pt)))

// ---------- 各行签名 ----------
#for (n, name) in rows {
  let y = 255 + (n - 11) * 65
  // 行号（右对齐于页边线左侧）
  place(top + left, dx: dx(195), dy: dy(y - 22), box(width: 62 * u * 1cm, align(right, text(font: ("Times New Roman", "Noto Serif SC"), style: "italic", size: 13pt)[#n])))
  // 签名
  place(top + left, dx: dx(310), dy: dy(y - 34), text(size: 19pt)[#name])
}

// 第 35 行右侧小字
#place(top + left, dx: dx(1130), dy: dy(1840), text(size: 17pt)[Byng’s son])
#place(top + left, dx: dx(1135), dy: dy(1890), text(size: 17pt)[himself])
