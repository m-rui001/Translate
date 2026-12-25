// 图 12.12 (a) 齿鲸头部发声解剖结构（Bl、Di、Mo、Ln、Rn、So、Jo、Fr）；(b) 声信号路径 p0–p3 与脉间间隔（IPI）定义
#set page(width: 13cm, height: 4.85cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.4pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1140
#let H = 425
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let grey = rgb("#9a9a9a")
#let pink = rgb("#e8c8c8")

// 海豚头部侧视轮廓
#let dolphin_head(cx, cy, s: 1.0) = {
  // 身体轮廓（右侧为吻端）
  let outline = (
    P(cx - 210 * s, cy - 30 * s), P(cx - 180 * s, cy - 92 * s), P(cx - 80 * s, cy - 118 * s),
    P(cx + 40 * s, cy - 108 * s), P(cx + 120 * s, cy - 72 * s), P(cx + 176 * s, cy - 36 * s),
    P(cx + 270 * s, cy - 10 * s), P(cx + 310 * s, cy + 14 * s), P(cx + 286 * s, cy + 34 * s),
    P(cx + 190 * s, cy + 40 * s), P(cx + 130 * s, cy + 62 * s), P(cx + 40 * s, cy + 100 * s),
    P(cx - 70 * s, cy + 108 * s), P(cx - 180 * s, cy + 80 * s), P(cx - 214 * s, cy + 30 * s),
  )
  draw.line(..outline, close: true, fill: grey, stroke: 1.2pt + ink)
  // 下颌
  draw.line(..(P(cx + 70 * s, cy + 50 * s), P(cx + 250 * s, cy + 34 * s), P(cx + 286 * s, cy + 34 * s), P(cx + 160 * s, cy + 62 * s)), close: true, fill: luma(130), stroke: 0.9pt + ink)
  // 额隆（melon，前额浅色）
  draw.line(..(P(cx + 120 * s, cy - 70 * s), P(cx + 190 * s, cy - 34 * s), P(cx + 170 * s, cy - 8 * s), P(cx + 110 * s, cy - 24 * s)), close: true, fill: luma(215), stroke: 0.9pt + ink)
  // 脑（粉色）
  draw.line(..(P(cx - 120 * s, cy - 42 * s), P(cx - 40 * s, cy - 78 * s), P(cx + 30 * s, cy - 50 * s), P(cx + 20 * s, cy + 6 * s), P(cx - 60 * s, cy + 14 * s), P(cx - 130 * s, cy - 6 * s)), close: true, fill: pink, stroke: 0.9pt + ink)
  // 颅骨/气腔（白色小块）
  draw.line(..(P(cx - 90 * s, cy - 88 * s), P(cx + 80 * s, cy - 96 * s), P(cx + 100 * s, cy - 74 * s), P(cx - 100 * s, cy - 66 * s)), close: true, fill: white, stroke: 0.8pt + ink)
  // 鼻囊（发声部位，前上方）
  draw.circle(P(cx + 96 * s, cy - 34 * s), radius: 16 * s * u, fill: white, stroke: 1.0pt + ink)
  draw.circle(P(cx + 74 * s, cy - 22 * s), radius: 13 * s * u, fill: luma(230), stroke: 0.9pt + ink)
  // 下颌骨（白色细长）
  draw.line(..(P(cx + 40 * s, cy + 44 * s), P(cx + 190 * s, cy + 46 * s), P(cx + 184 * s, cy + 58 * s), P(cx + 60 * s, cy + 62 * s)), close: true, fill: white, stroke: 0.8pt + ink)
  // 眼球
  draw.circle(P(cx + 176 * s, cy - 14 * s), radius: 6 * s * u, fill: ink, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(12, 18), anchor: "west", text(size: 10pt, fill: ink)[(a)])
  // ===== (a) 解剖 =====
  dolphin_head(300, 200, s: 1.0)
  // 标签
  draw.content(P(60, 84), anchor: "center", text(size: 9pt, fill: ink)[Bl])
  draw.line(P(60, 94), P(150, 150), stroke: 0.8pt + ink)
  draw.content(P(150, 58), anchor: "center", text(size: 9pt, fill: ink)[Di])
  draw.line(P(150, 68), P(180, 168), stroke: 0.8pt + ink)
  draw.content(P(246, 42), anchor: "center", text(size: 9pt, fill: ink)[Mo])
  draw.line(P(246, 52), P(276, 100), stroke: 0.8pt + ink)
  draw.content(P(370, 42), anchor: "center", text(size: 9pt, fill: ink)[Ln])
  draw.line(P(370, 52), P(350, 150), stroke: 0.8pt + ink)
  draw.content(P(470, 60), anchor: "center", text(size: 9pt, fill: ink)[Rn])
  draw.line(P(470, 70), P(420, 118), stroke: 0.8pt + ink)
  draw.content(P(430, 96), anchor: "center", text(size: 9pt, fill: ink)[So])
  draw.content(P(150, 300), anchor: "center", text(size: 9pt, fill: ink)[Jo])
  draw.line(P(160, 290), P(200, 250), stroke: 0.8pt + ink)
  draw.content(P(330, 320), anchor: "center", text(size: 9pt, fill: ink)[Fr])
  draw.line(P(330, 310), P(320, 260), stroke: 0.8pt + ink)

  // ===== (b) 声路径与 IPI =====
  draw.content(P(640, 18), anchor: "west", text(size: 10pt, fill: ink)[(b)])
  // 头部轮廓（简化）
  draw.line(..(P(700, 210), P(730, 120), P(820, 80), P(920, 100), P(1010, 150), P(1090, 176), P(1110, 194), P(1040, 208), P(920, 232), P(790, 250), P(712, 238)), close: true, fill: grey, stroke: 1.0pt + ink)
  // 鼻囊（源 p0）
  draw.circle(P(900, 154), radius: 15 * u, fill: white, stroke: 1.0pt + ink)
  draw.content(P(900, 122), anchor: "center", text(size: 8.4pt, fill: ink)[p0])
  // 额隆（p1 透射）
  draw.line(..(P(940, 112), P(1010, 146), P(1004, 186), P(950, 170)), close: true, fill: rgb("#e8e8d8"), stroke: 0.8pt + ink)
  draw.content(P(1000, 100), anchor: "center", text(size: 8.4pt, fill: ink)[p1])
  // 外部声场（p2）
  draw.line(P(1040, 158), P(1100, 140), stroke: 1.2pt + rgb("#2a5aa8"))
  draw.content(P(1092, 120), anchor: "center", text(size: 8.4pt, fill: rgb("#2a5aa8"))[p2])
  // 目标回波（p3）
  draw.line(P(1094, 240), P(1040, 222), stroke: 1.2pt + rgb("#c03020"))
  draw.content(P(1080, 258), anchor: "center", text(size: 8.4pt, fill: rgb("#c03020"))[p3])
  // 回声接收路径到下颌/内耳
  draw.line(P(1040, 222), P(930, 210), P(860, 180), stroke: 1.0pt + rgb("#c03020"))
  draw.circle(P(860, 174), radius: 8 * u, fill: white, stroke: 1.0pt + ink)
  // 下颌骨
  draw.line(..(P(790, 236), P(950, 224), P(944, 236), P(800, 252)), close: true, fill: white, stroke: 0.8pt + ink)
  // 目标
  draw.circle(P(1100, 200), radius: 12 * u, fill: luma(170), stroke: 0.9pt + ink)
  // 时间轴（时域信号）
  let tx0 = 700
  let tx1 = 1090
  let ty = 350
  draw.line(P(tx0, ty), P(tx1, ty), stroke: 0.8pt + ink)
  // 脉冲示意：发射脉冲与回声脉冲，标注 IPI
  let pulse(x, amp) = {
    let pts = ()
    for k in range(0, 21) {
      let t = k / 20
      pts.push(P(x + t * 22, ty - amp * calc.sin(t * 180deg) * calc.sin(t * 12 * 15deg)))
    }
    draw.line(..pts, stroke: 1.2pt + ink)
  }
  pulse(760, 28)
  pulse(860, 12)
  pulse(950, 26)
  pulse(1040, 11)
  // IPI 双箭头
  draw.line(P(760, ty + 26), P(950, ty + 26), stroke: 1.0pt + ink)
  draw.line(..(P(768, ty + 21), P(760, ty + 26), P(768, ty + 31)), stroke: 1.0pt + ink)
  draw.line(..(P(942, ty + 21), P(950, ty + 26), P(942, ty + 31)), stroke: 1.0pt + ink)
  draw.content(P(855, ty + 42), anchor: "center", text(size: 8.4pt, fill: ink)[IPI])
  // 发射/回声标签
  draw.content(P(752, ty - 40), anchor: "west", text(size: 7.4pt, fill: ink)[发射 p0/p1])
  draw.content(P(900, ty - 40), anchor: "west", text(size: 7.4pt, fill: rgb("#c03020"))[回声 p2/p3])
})
