// 图 I.5：多元回归/测量误差图模型（U 影响 Q,V,W,Z,R；V,W,Z 共同影响 Y 与 M_Y）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上为原点，y 向下），便于逐点核对原图
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 12cm, height: 6.5cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let u = 12cm / 694
#let P(x, y) = (x * u, -y * u)   // 像素坐标 → 画布坐标
#let ink = rgb("#000000")
#let gray = rgb("#7f7f7f")
#let blue = rgb("#0000ff")
#let red = rgb("#ff0000")
#let white = rgb("#ffffff")

#context canvas({
  // 满幅白色底板，固定包围盒
  draw.rect(P(0, 0), P(694, 376), fill: white, stroke: none)
  draw.circle(P(90, 50), radius: (34 * u, 22 * u), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(90, 50), anchor: "center", text(size: 10pt, fill: ink)[$U$])
  draw.circle(P(210, 45), radius: (34 * u, 22 * u), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(210, 45), anchor: "center", text(size: 10pt, fill: ink)[$Q$])
  draw.circle(P(330, 45), radius: (34 * u, 22 * u), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(330, 45), anchor: "center", text(size: 10pt, fill: ink)[$V$])
  draw.circle(P(450, 45), radius: (34 * u, 22 * u), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(450, 45), anchor: "center", text(size: 10pt, fill: ink)[$W$])
  draw.circle(P(570, 45), radius: (34 * u, 22 * u), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(570, 45), anchor: "center", text(size: 10pt, fill: ink)[$Z$])
  draw.circle(P(650, 45), radius: (34 * u, 22 * u), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(650, 45), anchor: "center", text(size: 10pt, fill: ink)[$R$])
  draw.circle(P(500, 170), radius: (34 * u, 22 * u), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(500, 170), anchor: "center", text(size: 10pt, fill: ink)[$Y$])
  draw.circle(P(300, 180), radius: (34 * u, 22 * u), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(300, 180), anchor: "center", text(size: 10pt, fill: ink)[$M_Y$])
  draw.line(P(125.96879063132467, 49.16738910575637), P(174.03120936867532, 45.83261089424363), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  draw.line(P(125.99219004221203, 49.583423726363286), P(294.00780995778797, 45.416576273636714), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  draw.line(P(125.996528280044, 49.722249010184846), P(414.003471719956, 45.277750989815154), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  draw.line(P(125.99804703393136, 49.791677968553635), P(534.0019529660686, 45.208322031446365), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  draw.line(P(125.99856513680965, 49.82143568880551), P(614.0014348631903, 45.17856431119449), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  draw.line(P(243.0596671091947, 52.91658695143551), P(466.9403328908053, 162.0834130485645), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  draw.line(P(359.0034364553793, 56.84780900955036), P(470.9965635446207, 158.15219099044964), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  draw.line(P(322.1905035185284, 64.52374120367907), P(307.8094964814716, 160.47625879632093), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  draw.line(P(463.37006434874775, 63.569533817705185), P(486.62993565125225, 151.43046618229482), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  draw.line(P(423.241410735102, 58.379294632448996), P(326.758589264898, 166.620705367551), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  draw.line(P(552.4102787184537, 62.4501203189944), P(517.5897212815463, 152.5498796810056), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  draw.line(P(537.800621124003, 53.94427190999916), P(332.19937887599696, 171.05572809000085), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  draw.line(P(616.4119402988845, 52.19744136452475), P(333.5880597011155, 172.80255863547524), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.4, fill: ink))
})
