// ============================================================
// 图 24.6 —— 瑞典语短文《DANS, KÖN OCH JAGPROJEKT》及其上的
// 粉色斜线圆圈（标注若干词）与连线
// 原图：figures/fig_24_6.png（1018×768 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1018
#let H = 768
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#2a2a2a")
#let pink = rgb("#d63384")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "sv", size: 12.6pt)

// 一行正文（左对齐、给定基线 y）
#let tl(x, y, body, size: 12.6pt, weight: "regular") = {
  draw.content(P(x, y), anchor: "west", text(size: size, weight: weight, fill: ink)[#body])
}

// 粉色斜线圆圈
#let pc(cx, cy, r: 25) = {
  draw.circle(P(cx, cy), radius: r * u, fill: none, stroke: (paint: pink, thickness: 1.3pt))
  // 圆内三条斜线（模拟斜线填充）
  let h = r * 0.82
  draw.line(P(cx - h * 0.7, cy + h * 0.72), P(cx + h * 0.5, cy - h),
    stroke: (paint: pink, thickness: 0.9pt))
  draw.line(P(cx - h * 0.15, cy + h), P(cx + h, cy - h * 0.15),
    stroke: (paint: pink, thickness: 0.9pt))
  draw.line(P(cx - h, cy + h * 0.15), P(cx + h * 0.15, cy - h),
    stroke: (paint: pink, thickness: 0.9pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 页面边框
  draw.rect(P(8, 8), P(1010, 760), fill: none, stroke: (paint: rgb("#c8c8c8"), thickness: 1.2pt))

  // ---------- 文本 ----------
  tl(38, 74, [DANS, KÖN OCH JAGPROJEKT], size: 17.5pt, weight: "bold")
  // 第一段
  tl(92, 138, [På jakt efter ungdomars kroppsspråk och den "syntetiska])
  tl(38, 188, [dansen", en sammansmältning av olika kulturers dans, har jag i mitt])
  tl(38, 240, [fältarbete under hösten rört mig på olika arenor inom skolans värld.])
  tl(38, 292, [Nordiska, afrikanska, syd- och östeuropeiska ungdomar gör sina])
  tl(38, 345, [röster hörda genom sång, musik, skrik, skratt och gestaltar känslor])
  tl(38, 400, [och uttryck med hjälp av kroppsspråk och dans.])
  // 第二段
  tl(104, 460, [Den individuella estetiken framträder i kläder, frisyrer och])
  tl(38, 512, [symboliska tecken som förstärker ungdomarnas "jagprojekt" där])
  tl(38, 564, [också den egna stilen i kroppsrörelserna spelar en betydande roll i])
  tl(38, 616, [identitetsprövningen. Uppehållsrummet fungerar som offentlig arena])
  tl(38, 670, [där ungdomarna spelar upp sina performance-liknande kroppsshower])

  // ---------- 粉色连线（在文字与圆圈之上） ----------
  let pl(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)),
    stroke: (paint: pink, thickness: 1.5pt))
  pl((62, 116), (476, 58))
  pl((150, 330), (906, 122))
  pl((58, 330), (962, 165))
  pl((112, 410), (932, 260))
  pl((62, 500), (932, 360))
  pl((60, 515), (902, 465))
  pl((86, 600), (884, 505))
  pl((104, 685), (874, 565))
  pl((116, 735), (850, 625))

  // ---------- 粉色斜线圆圈（逐行分布） ----------
  let rows = (
    (57, (78, 130, 190, 270, 355, 420)),
    (112, (100, 210, 400, 500, 590, 700, 780, 830)),
    (146, (135, 220, 285, 375, 505, 690, 905)),
    (196, (75, 150, 215, 400, 500, 660, 860)),
    (248, (60, 130, 310, 435, 700, 890)),
    (300, (95, 170, 300, 460, 600, 760, 890)),
    (350, (100, 185, 260, 345, 400, 455, 520, 600, 700)),
    (405, (75, 200, 320, 520, 660)),
    (440, (95, 220, 370, 520, 660, 820, 900)),
    (468, (125, 250, 340, 440, 590, 780)),
    (520, (70, 150, 230, 330, 510, 650, 880)),
    (572, (85, 180, 300, 500, 660, 840)),
    (625, (65, 190, 330, 450, 570, 700, 850)),
    (680, (80, 150, 380, 520, 670, 800, 900)),
  )
  for (yy, xs) in rows {
    for xx in xs {
      pc(xx, yy)
    }
  }
  // 右下角一处红色小标注（原图“9”状红点）
  draw.circle(P(855, 690), radius: 12 * u, fill: rgb("#e04a5a"), stroke: rgb("#a82230"))
}, length: 1cm)
