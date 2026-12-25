// =====================================================================
// 图 5.27 —— 样本选择准则 η 关于输入变量 x₁、x₂ 的二维响应面等值云图
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_27.png（671×540 px）
//
// 图面要素：
//   * 主图：x₁（横轴）、x₂（纵轴）平面上的 η 等值云图，颜色由深蓝（低）
//     经青、绿、黄、橙到深红（高）；叠加 20×20 细灰网格；
//   * 10 个黑色 × 记号：表示采样点/特殊点位置；
//   * 右侧竖直色标，标题 “Sample selection criterion η”；
//   * 坐标轴标题 “Input variable x₁ / x₂”。
// 云图采用 5 px 网格采样 + 18 级色标的色块矢量近似（每格取原图色块亮部中值，
// 避开等高线，再映射到色标最近的 18 级颜色，定量重现等值区形态）；
// 网格线、坐标轴文字、× 标记按原图像素位置逐项绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布尺寸按原图比例 671 : 540，宽 16 cm
#let W = 671
#let H = 540
#let u = 16 / W
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（由原图色标自上而下逐级取色；0 = 深蓝低值 → 17 = 深红高值）
// ---------------------------------------------------------------------
#let pal = (
  (30, 70, 158), (37, 89, 166), (42, 94, 170), (53, 113, 181),
  (68, 141, 210), (42, 194, 237), (95, 199, 216), (98, 198, 186),
  (113, 199, 158), (130, 201, 127), (160, 206, 85), (195, 213, 45),
  (229, 234, 43), (255, 217, 45), (250, 165, 36), (246, 131, 34),
  (239, 47, 41), (180, 30, 32),
)
#let c-ink = rgb("#1F1F1F")

// 主图范围（原图像素）：x 52..582、y 20..487
#let px0 = 52
#let py0 = 20
#let px1 = 582
#let py1 = 487

// ---------------------------------------------------------------------
// 云图采样数据：5 px 网格（106 列 × 94 行，覆盖 x 52..582、y 20..487）
// 每行 106 个 base36 字符编码一格：'0'..'9' = 0..9，'a'..'h' = 10..17
// （数值即调色板 pal 的索引：0 = 深蓝低值 → 17 = 深红高值）
// ---------------------------------------------------------------------
#let grid = (
  "abbbffeegghgghh0hggggfeefbbbbba99aabbbbbbbabfeefeeeehggggghfeeefeabbbbbbbbabbfeeefgghhggggfeeeefffeefeefgh",
  "bbbbbeeeeghgggghggggeeeebbbba77777778bbbbbbbbeeeeeefgggggggggeefeebbbbbbbbbbbeeeeeggggggfeeeeebabbbeeeeefh",
  "bbbbbaeeeefgggggggfeefbbbb9777777777777abbbbbbeeeeegggggggggggeeeeebbbbbbbbbbbeeeeeeefeeeefebbbbbbbbbeeeee",
  "bbbbbbbeeefeegggeeeefbbba7777787778877777abbbbbeeeeggggggghggggfeeeebbbbbbbbbbeeeeeeeeeeeebbbbbabbbbbaeeee",
  "bbbbbabbaefeeeefeeefbbba7787832233217887778bbbbfeeehghggghhhgggheeefabbbbbabbbffeeeefeeeababba938abbbbbfee",
  "bbbbbbbbbbaeeeeeeebbba7777344444444444477777bbbbeeeeggggghhhggggeeeeabbbbbbbbbbfeeeeefbbbba777777778abbbbb",
  "a77777abbbbbbbbbbbbba777744444444444444447777bbbbeeeggggggggggggeeeebbbbbbbbbbbaefeebbbbbb77777777777abbbb",
  "877777777bbbbbbbbbb977744444431011113444443777bbbeeefggggggggggheeeefbbbbbbbbbbbbbbbbbbba77777777777777bbb",
  "77777877778bbbbbbbb77777444431110111110144444877bbbeeeggggggggggfeeeefbbbbbbbbbbbbbbbbbb777777437777777777",
  "777783877787799887788344430000000000000003343779bbfefhhggghggghffffbbbbbababaabbbbbbb8778773433387787777",
  "777444477787777777777444441211100000112111344777bbbeeeegggggggeeeeebbbbbbbbbbbbbbbbbbb7777774444477777777",
  "77444444477777777777743444101110000000001110444777bbbeeeegghgeeeeebbbbbbbbbbbbbbbbbbbb77777774347777777777",
  "7444444444377777777744444111110000000000120344777bbbfeeeeeeeeeeebbbbbbbbbbbbbbbbbbbb7777777887777777744",
  "44444444443777777773444431121000000000000200444777bbbeeeeefeeeeeebbbbbbbbbbbbbbbbbbbbb77777777777777777744",
  "444443444434377777744444210220000000000000011443778bbbfeeefeeeeffbbbbbbbbbbbbbbbbbbbbbb777777787777777744",
  "444444444444447777444444310120000000000000011444777bbbbbeefeebbbbbbbbbbbbbbbbbbbbbbbbbb77777777777777744",
  "4444444444344444444444443111200000000000000114447777bbbbbbaebbbbbbbbbbbbbbbbbbbbbbbbbbbbbb8777787777777744",
  "4444444444444444444444444111200000000000000113444777abbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb8777744",
  "34444344443444443444434421011000000000000001024337778bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbabbba977774",
  "87444444443444444444444432011000000000000001144447877bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb87773",
  "87777744444444444444444441011000000000000101144477887bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb7777",
  "87777777773444444444444441111100000000001101444477777bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb777",
  "877777777773444444444444441121110000000111104444777777bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb777",
  "abb9777777873443344443444000001011110010033444778779bbbbbbabbbba7778abbbbbabbbbabbbbbbbbbbabbbaafeababbb77",
  "bbbbba77777774444444444443111111111111134444777877bbbbbbbbbbbbb777777bbbbbbbbbbbbbbbbbbbbbbbbbbfeeebbbbb77",
  "bbbbbbbb7677774444444444443111111111334444377877bbbbbbbbbbbbbbb777777bbbbbbbbbbbbbbbbbbbbbbbbbefeeefbbbbb7",
  "abbbbbbbb8778873444444444444444344444444477777abbbbbbbbbbbbbbbb777777bbbbbbbbbbbbbbbbbbbbbbbbbefeeeebbbbb7",
  "eeefbbbbbb9777774444444444344444444443377777abbbbbbbbbbbbbbbbbb877777bbbbbbbbbbbbbbbbbbbbbbbbbefeeeeabbbba",
  "eeeeeffbbbba777778344444443444444443777778abbbbbbbbbbbbbbbbbbbba77777bbbbbbbbbbbbbbbbbbbbbbbbbefeeeeabbbbb",
  "eeeeefeebbbbb777787444444444444444777777abbbbbbbbbbbbbbbbbbbbbbb77777bbbbbbbbbbbbbbbbbbbbbbbbbefeeebbbbbbb",
  "eeeeefeeebbbbb7777777344443444437877777bbbbbbbbbeeeeebbbbbbbbbbb77777bbbbbbbbbbbbbbbbbbbbbbbbbffeebbbbbbbb",
  "eeeeeeeeeefbbbbb777777777434777777777abbbbbbbbeeeeeeefbbbbbbbbbb77777abbbbbbbbbbbbbbbbbbbbbbbbefbbbbbbbbbb",
  "eeefffeeeeffbbbba97777777777777777779bbbbbbbfeefefeeeffbbbabbbbb777777bbbbbbbbbffeeeeffefffeeeebbbbbbbbbbb",
  "eegggggeeefeeabbbbb97777777777777779bbbbbbbbeeeeeeeeeeebbbbbbbbb7777777bbbbbbbeeeeeeeeeeeeeeeeeebbbbbbbbbb",
  "eeggggggeefeeefabbbbb87788877777777bbbbbbbbbeeeeeeeeeeebbbbbbbba7777777bbbbbbbeeeeeeeeeeeeeeeeefbbbbbbbbbb",
  "eegggggggefeeeeebbbbbbb777777777777bbbbbbbbbeeeeeeeeeeeebbbbbbba77777777bbbbbeeeeeeeeeeeeeeeeeeebbbbbbbbbb",
  "eeeghhhggffeeeeeefbbbbbb77777777777abbbbbbbbbfeeeeeeeeeebbabbbba77777777bbbbbeeeeeeeefeeeeeeeeefebbbbbbbbb",
  "ffefh0ggghfefffffffbbabbb77777777777aabbbbabbaafffeeefeffbabbbba777777778babbfeffffggggggghfeeeffbbbabbbbb",
  "eeeehhhggefeeeeeeeebbbbbb777777777777abbbbbbbbbfeeeeeeeeebbbbbbb777777777bbbbeeeeeggggggggggeeefebbbbbbbbb",
  "eeeeefeeeefeeeeeeeeebbbbb77777777777777bbbbbbbbbeeeeeeeeeebbbbbb777777777bbbbeeeefgggggggggggeefefbbbbbbbb",
  "aeeeefeeeefeeeeeeeeebbbbb777777777777777abbbbbbbeeeeeeeeeefbbbbb777777777bbbbfeeegggggggggggggeeeebbbbbbbb",
  "bbeeefeeeefeeeeeeeeebbbbb77777777777777779bbbbbbeeeeeeeeeefbbbbba77777777bbbbfeeegggggggghhgggefeebbbbbbbb",
  "bbbbbffeeefeeeeeeefbbabb877777334447787777abbbbbfeeeefefeefebbbab77777777abbbbeeegggggggghhhgggfefbbbbbbbb",
  "bbbbbbbbbefeeeeeeebbbbbb7777744444447777778bbbbbfeeeeeeeeefeebbbbb7777777bbbbbeeeggggggggggggggfeebbbbbb78",
  "abbbbbbbbbbbbbebbbbbbbb77777444444444777777bbbbbeeeeeeeeeefeebbbbb8777877bbbbbeeeegggggggggggggfeebbbbb777",
  "878bbbbbbbbbbbbbbbbbbbb77774444444444777777bbbbbeeeeeeeeefeefbbbbb787777bbbbbeeeegggggggggggggfeebbbbb777",
  "87889abbbbabbbbbbbbbbba8777344444444441777779bbbaeeeeefhhfefeeeebabbba77777babbbefeehggggggghggghfeeabbba777",
  "77777779bbbbbbbbbbbbbb77777344444444444887777bbbbbeeeeeegggggfeeeabbbba7887bbbbbbfeeeeggggggggggefeebbb9777",
  "777778777bbbbbbbbbbbb78777734444444444877778bbbbfeeeeggggggheeeeabbbbb7787bbbbbbfeeeeehgggggggfeefeebbbb9777",
  "7777777777abbbbbbbb777777734444444444777777abbbbfeeefgggggggeeeeebbbbbb787bbbbbbbeeeeeeeefgghfeeeeeefbbbb9777",
  "77777777777bbbbbbbb777777773444444477777778bbbbbeeeegggggggggeeeebbbbbbbb77bbbbbbbbbeeeeeeeeeeeeeefebbbbb9777",
  "7777787777abbbbb877777777788343388777777aaabbafffehgghgggghgffffabbbbaba79abbbbabbbbffffffffffffabaaaba777",
  "8799aabbbbbbbbbb777777777777777788777777bbbbbbbeeeeegggggggggggeeeebbbbbbb777bbbbbbbbbbbbbbbefeeebabbbbbbb777",
  "bbbbbbbbbbbbbbb77877777777777777777bbbbbbbbbeeeeeggggggggggggeeeebbbbbbb777777babbbbbbbbbbbbbbbabbbbbbbbbb",
  "bbbbbabbbbabbbbb777777777777777abbbbbbbbbbaeeeeegggggggggggggeeeeebbbbbb77777777789aabbbbbbbbbbbbbbbbbbbbb",
  "bbbbbbbbbbabbbbb777877777777bbbbbbbbbbbbfeeeeeefgggggggggggggfefeebbbbbb777777777777777778abbbbabbbbbbbbbb",
  "eeeeefeeababbbbba77778778bbbbbbbbbaaefeeeefeeeggggggghhhgghgggefeeabbbbb777777787777777777777777777abbbbbb",
  "eeeeefeeebabbbbbbb77777bbbbbbbbbbeeeeeeeeeeeeggggggghhhhhgggggeeeeebbbbb7777777777777788777777777777abbbbb",
  "eeeeefeeeefbbbbbbbbbbbbbbbbbbbbeeeeeeeeeeeffggggggghhhhhhgggggfeeeebbbbb87777777777743444777777777779bbbbb",
  "gggggfeeeefbbbbbbbbbbbbbbbbbbeeeeeeeeeeeeggggggggghhhhhhhhgggggeeeebbbbbb7777788744444444444777777779bbbbb",
  "ggggghfeeeffbbbbbbbbbbbbbbbbeeeeeeeeefefgggggggghhhhhhhhhhhggggfeeefbbbbb7777787744444444434437877779bbbbe",
  "gggggggeeefebbbbbbbbbbbbbbbeeeeeeeeeefggggggggghhhhhhhhhhhhggggheeeebbbbb777777744444444443444377777abbbee",
  "ggggggggeefeebbbbbbbbbbbbbbeeeeeeeeeehgggggggghhhhhhhhhhhhhggggheeeebbbbbb77777744444444444444477777bbbbee",
  "ggggggggeeeeebbbbbbbbbbbbbfeeeeeeeeeegggggggghhhhhhhhhhhhhhgggggeeeeebbbbb77777744444444444444477777bbbbee",
  "hgggggggeefeebbbbbbbbbbbbbfeeeeeeeeeehggggggghhhhhhhhhhhhhhgggggeeeeebbbbb77777744444444444444477777bbbbeh",
  "hgggghgfeeffeabbbbbbbabbbafeffffeeeeehgggghghhhhhhhhh0hhhhhhgggheefefbbbbb97777834444444443444387778abbaff",
  "9ggggggeeefeeebbbbbbbbbbbbfeeeeeeeeeeeefgggggghhhhhhhhhhhhgggggeeeeebbbbba7777744444444444444487777bbbbfh",
  "gggggheeeefeeebbbbbbbbbbbbfeeeeeeeeeeeegggggghhhhhhhhhhhhhhgggggeeeeebbbbba7777774444444444444477777bbbbbe",
  "ggggefeeeefeeebbbbbbbbbbbbfeeeeeeeeeeeeegggggghhhhhhhhhhhhhggggfeeeeabbbbbb77777744444444444444777778bbbbb",
  "ggeeefeeeefeeebbbbbbbbbbbbbbeeeeeeeeeeeeegggggghhhhhhhhhhhgggggeeeeebbbbbba77777744444444444444777777abbbb",
  "eeeeefeeeefffbbbbbbbbabbbbabbbbbbbffefeeeehgggghghhhhhhhhghgghefeefbbbbbbba8777883444444443444437777777abb",
  "eeeeefeebbbbbbbbbbbbbbbbbbbbbbbbbbbbbeeeeeffggggggggghgggggggeeeeebbbbbbbbb877778744444444444443777777777a",
  "eeeefabbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbeeeeeefggggggggggggggeeeefbbbbbbbbbba777777444444444444447777777777",
  "eebbbbbbbbabbbbbbbbbbbbbbbbbbbbbbbbbbbbbbefeeeefggggggggggfeeeefbbbbbbbbbbbb777777444444444444444777777777",
  "abbbbabbbbabbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbaeeeefefffhhhffefeeeaabbbbbbbbbbbb777777444444443444434377777777",
  "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbfefeeeeeeeeeeffbbbbbbbbbbbbbbbb777777744444443444434444777344",
  "bbbbb8777babbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbefeefeeebabbbbbbbba8abbbbbb777777744444444444434444444444",
  "bbb77777777bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb977777778bbba777777744444444444444444444444",
  "bb7777777777bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbaa7777777777777777777777744444444444434444444444",
  "a777777777878bbaabbbbabbbbabbbbaababbbba883899888999888887877778777777787877777887734344343344334444334443",
  "7777777777877bbbbbbbbbbbbbbbbbbbbbbbbbb77777777877777777777777777777777777777777777744444444444444444774444",
  "8777777777777bbbbbbbbbbbbbbbbbbbbbbbbbb777777787777777777777777777777777777777777844444444444434477777777",
  "7777777777877bbbbbbbbbbbbbbbbbbbbbbbbbbbb77777777777777777777777777777777777777777444444444444434477777777",
  "87777877777779bbbbbbbbbbbbbbbbbbbbbbbbbbbb777777777777777777777777777778777777777444444444444434777777777",
  "8777787777788bbbbbbbbbabbbbabbbbbbbbbbabbbba7777777777777778777787777777777877777777344344443444437777777778",
  "777777777777bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbba777777777777777777777777777777777777777444444444444477777777777",
  "77777777777bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbba7777777777777777777777777777777777777744444444447777777777778",
  "77777777777bbbbbbbbbbbbbbbbbbbbffeebbbbbbbb77777777777777777777777777777777777777778444377777777778abbb",
  "777777777777bbbbbbbbbbbbbbbbbbffeeeeeffbbbbbbbb7777777777777777787777777777777777777777777777777877789bbbbb",
  "777777777778bbbbbbbbbbbbbbbbbbfeeeeeeeeeefbbbbbb8777777777779bbbba87777777777777777777777777777777abbbbbbbb",
  "777777777779bbbbbbbbbbbbbbbeeeeeeeeeeeeeebbbbbbb777777778bbbbbbbbbb8777777777777777777777778799babbbbbbbbbb",
  "777777777779bbbbbbbbbbbbbbbeeeeeeeeeeeeeeeabbbbbbbb7778bbbbbbbbbbbbbb7777777777777777bbbbbbbbbbbbbbbbbbbbbbbb",
  "87777777779bbbbbbbbbbbbbbbbeeeeeeeffeeeeabbbbbbbbbbbbbbbbbbbbbbbb777777777777779bbbbbbbbbbbbbbbbbbbbbbee",
  "88887878878baaaaaaaaaaaaaaaeeeeeeeeee1haeeeabaabaaaaaaaaaaaabbaaaaaa77777888787788abbaaaaaaaaaaaaaaaaaaeeee",
).map(row => row.clusters().map(ch => int(ch, base: 36)))
// ---------------------------------------------------------------------
// 10 个黑色 × 标记中心（原图像素坐标，由原图实测）
// ---------------------------------------------------------------------
#let crosses = (
  (52, 347), (78, 208), (132, 20), (238, 488), (317, 348),
  (343, 43), (477, 20), (502, 230), (583, 20), (583, 347),
)

// ---------------------------------------------------------------------
// 开始绘制
// ---------------------------------------------------------------------
#context canvas({
  // 白色底板，固定画布边界
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 1) 主图云图（7 px 色块网格） ----------------
  let cell = 5
  for (ri, row) in grid.enumerate() {
    for (ci, k) in row.enumerate() {
      draw.rect(
        P(px0 + ci * cell, py0 + ri * cell),
        P(px0 + (ci + 1) * cell + 0.4, py0 + (ri + 1) * cell + 0.4),
        fill: rgb(..pal.at(k)), stroke: none,
      )
    }
  }

  // ---------------- 2) 20×20 半透明细灰网格线 ----------------
  let grid-st = stroke(paint: black.transparentize(72%), thickness: 0.5pt)
  for i in range(0, 21) {
    let x = px0 + i * (px1 - px0) / 20
    draw.line(P(x, py0), P(x, py1), stroke: grid-st)
  }
  for j in range(0, 21) {
    let y = py0 + j * (py1 - py0) / 20
    draw.line(P(px0, y), P(px1, y), stroke: grid-st)
  }
  // 主图外框细线
  draw.line(P(px0, py0), P(px1, py0), P(px1, py1), P(px0, py1), close: true, stroke: stroke(paint: rgb("#666666"), thickness: 0.6pt))

  // ---------------- 3) 黑色 × 标记（10 个） ----------------
  let cross-st = stroke(paint: c-ink, thickness: 1.7pt)
  for (cx, cy) in crosses {
    let r = 6.2
    draw.line(P(cx - r, cy - r), P(cx + r, cy + r), stroke: cross-st)
    draw.line(P(cx - r, cy + r), P(cx + r, cy - r), stroke: cross-st)
  }

  // ---------------- 4) 右侧竖直色标 ----------------
  // 自下而上由深蓝渐变到深红（60 段插值）
  let cbx0 = 598
  let cbx1 = 627
  let cby0 = 21
  let cby1 = 486
  let nb = 60
  for i in range(nb) {
    let f = i / (nb - 1) // 0 = 底部（低值）→ 1 = 顶部（高值）
    let t = f * 17
    let k = calc.min(16, int(t))
    let frac = t - k
    let a = pal.at(k)
    let b = pal.at(k + 1)
    let c = rgb(
      int(calc.round(a.at(0) + (b.at(0) - a.at(0)) * frac)),
      int(calc.round(a.at(1) + (b.at(1) - a.at(1)) * frac)),
      int(calc.round(a.at(2) + (b.at(2) - a.at(2)) * frac)),
    )
    let ya = cby1 - (i + 1) * (cby1 - cby0) / nb
    let yb = ya + (cby1 - cby0) / nb + 0.5
    draw.rect(P(cbx0, ya), P(cbx1, yb), fill: c, stroke: none)
  }
  draw.line(P(cbx0, cby0), P(cbx1, cby0), P(cbx1, cby1), P(cbx0, cby1), close: true, stroke: stroke(paint: rgb("#666666"), thickness: 0.6pt))

  // ---------------- 5) 坐标轴标题与色标标题 ----------------
  // 横轴：Input variable x₁
  draw.content(P(318, 513), text(size: 8.35pt, fill: c-ink)[Input variable #emph[x]#sub[1]], anchor: "center")
  // 纵轴：Input variable x₂（旋转 90°，自下而上阅读）
  draw.content(
    P(27, 254),
    rotate(-90deg, reflow: true, text(size: 8.35pt, fill: c-ink)[Input variable #emph[x]#sub[2]]),
    anchor: "center",
  )
  // 色标标题：Sample selection criterion η（旋转 90°，实测字长 y 112..398 → 15.9 pt）
  draw.content(
    P(646.4, 255),
    rotate(-90deg, reflow: true, text(size: 8.57pt, fill: c-ink)[Sample selection criterion #emph[η]]),
    anchor: "center",
  )
})
