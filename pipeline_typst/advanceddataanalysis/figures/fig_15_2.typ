// 图 15.2：汽车数据的主成分双标图（车型标签密集重叠 + 红色变量方向箭头）
#set page(width: 11cm, height: 11cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 786
#let H = 787
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let X(x) = 525.0 + x * 1085.0
#let Y(y) = 262.0 - y * 1085.0
#let rnd(i) = {
  let v = calc.sin(i * 12.9898 + 4.1414) * 43758.5453
  v - calc.floor(v)
}
// 红色变量箭头控制点 (标签, 终点x, 终点y)
#let arrows = (
  ([轴距], -0.135, 0.155), ([宽度], -0.125, 0.13), ([重量], -0.108, 0.085),
  ([发动机], -0.12, 0.032), ([气缸数], -0.125, -0.002), ([马力], -0.10, -0.058),
  ([柴油], -0.088, -0.088), ([每加仑英里数], 0.072, 0.02), ([马力], 0.14, -0.028)
)
// 密集车型标签所用名称表（从原图可辨识的车型）
#let names = (
  "Cadillac Escalade","Chevrolet Suburban","GMC Yukon XL","Ford Expedition","Nissan Armada","Lincoln Navigator",
  "Toyota Land Cruiser","Land Rover Range Rover","Jeep Grand Cherokee","Chrysler Aspen","Dodge Durango","Chevrolet Tahoe",
  "Ford Explorer","GMC Envoy","Mitsubishi Endeavor","Nissan Pathfinder","Toyota 4Runner","Jeep Commander","Dodge Nitro",
  "Ford F-150","Chevrolet Silverado","GMC Sierra","Dodge Ram","Toyota Tundra","Nissan Titan","Honda Ridgeline",
  "Cadillac CTS","Chevrolet Malibu","Ford Fusion","Honda Accord","Toyota Camry","Nissan Altima","Hyundai Sonata",
  "Kia Optima","Mazda6","Subaru Legacy","VW Passat","Audi A4","BMW 3 Series","Mercedes-Benz C-Class","Lexus ES",
  "Acura TL","Infiniti G35","Pontiac G6","Saturn Aura","Mercury Milan","Chrysler Sebring","Dodge Avenger","Honda Civic",
  "Toyota Corolla","Ford Focus","Chevrolet Cobalt","Nissan Sentra","Mazda3","Subaru Impreza","VW Jetta","Hyundai Elantra",
  "Kia Spectra","Mitsubishi Lancer","Pontiac G5","Saturn Ion","Dodge Neon","Chrysler PT Cruiser","Chevrolet HHR",
  "Scion tC","Scion xB","Toyota Prius","Honda Insight","Honda Fit","Toyota Yaris","Nissan Versa","Chevrolet Aveo",
  "Kia Rio","Hyundai Accent","Ford Mustang","Chevrolet Camaro","Dodge Challenger","Pontiac Solstice","Saturn Sky",
  "Mazda MX-5","Pontiac GTO","Chrysler Crossfire","Audi TT","BMW Z4","Mercedes-Benz SLK230","Porsche 箱线图ster S",
  "Porsche Cayman","Chevrolet Corvette","Dodge Viper","Ford GT","Honda S2000","Lotus Elise","Mitsubishi Eclipse",
  "Nissan 350Z","Toyota Supra","Acura NSX","Jaguar XKR coupe","BMW 650i","Mercedes-Benz SL55 AMG","Mercedes-Benz SL600",
  "Mercedes-Benz CL600","Porsche 911 GT2","Cadillac XLR","Audi A8","BMW 7 Series","Lexus LS","Mercedes-Benz S-Class",
  "Lexus LX 470","Toyota Sequoia","Chevrolet TrailBlazer","GMC Envoy XL","Ford Explorer Sport Trac","Hyundai Santa Fe",
  "Kia Sorento","Suzuki Grand Vitara","Jeep Liberty","Jeep Wrangler","Nissan Xterra","Toyota FJ Cruiser","Hummer H3",
  "Chevrolet Colorado","GMC Canyon","Dodge Dakota","Nissan Frontier","Mitsubishi Raider","Isuzu i-350","Chevrolet SSR",
  "Pontiac Torrent","Saturn Vue","Mazda Tribute","Mercury Mariner","Ford Escape","Honda CR-V","Toyota RAV4","Subaru Forester",
  "Mitsubishi Outlander","Hyundai Tucson","Kia Sportage","Suzuki XL-7","Chrysler Pacifica","Buick Rendezvous",
  "Mercedes-Benz R-Class","Mercedes-Benz M-Class","BMW X5","Audi Q7","Porsche Cayenne","VW Touareg","Land Rover LR3",
  "Range Rover Sport","Infiniti FX35","Acura MDX","Lexus GX 470","Buick Enclave","Saturn Outlook","GMC Acadia",
  "Chevrolet Equinox","Pontiac Montana","Toyota Highlander","Toyota Sienna","Honda Odyssey","Chrysler Town & Country",
  "Dodge Grand Caravan","Hyundai Entourage","Kia Sedona","Chevrolet Uplander","Buick Terraza","Saturn Relay"
)
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  draw.rect(P(107, 59), P(727, 679), stroke: 0.9pt + ink)
  // 主轴（底部与左侧）
  xaxis(P, 679, ((199, [-0.3]), (307.5, [-0.2]), (416, [-0.1]), (525, [0.0]), (633, [0.1])))
  yaxis(P, 107, ((154, [0.1]), (262, [0.0]), (371, [-0.1]), (479, [-0.2]), (588, [-0.3])))
  draw.content(P(417, 750), text(size: 9pt)[PC1], anchor: "center")
  draw.content(P(36, 370), text(size: 9pt, rotate(-90deg, reflow: true)[PC2]), anchor: "center")
  // 次级红色刻度（顶部与右侧）
  for (px, lab) in ((180, [-30]), (315, [-20]), (450, [-10]), (585, [0]), (720, [10])) {
    draw.line(P(px, 59), P(px, 70), stroke: 0.7pt + red)
    draw.content(P(px, 42), text(size: 7pt, fill: ink, lab), anchor: "center")
  }
  for (py, lab) in ((188, [10]), (296, [0]), (405, [-10]), (513, [-20]), (622, [-30])) {
    draw.line(P(727, py), P(737, py), stroke: 0.7pt + red)
    draw.content(P(752, py), text(size: 7pt, fill: ink, rotate(-90deg, reflow: true, lab)), anchor: "center")
  }
  // 红色变量箭头
  for (lab, ax, ay) in arrows {
    draw.line(P(X(0), Y(0)), P(X(ax), Y(ay)), stroke: 0.8pt + red, mark: (end: "stealth", scale: 0.45, fill: red))
    let lx = ax * 1.02
    let ly = ay * 1.04
    draw.content(P(X(lx), Y(ly)), text(size: 4.6pt, fill: red, lab), anchor: if ax < 0 { "east" } else { "west" })
  }
  // 密集车型标签（确定性散布）
  for (i, nm) in names.enumerate() {
    let u1 = (rnd(i + 1) + rnd(i + 3) - 1.0)
    let v1 = (rnd(i + 11) + rnd(i + 13) - 1.0)
    let x = -0.015 + 0.085 * u1
    let y = 0.012 + 0.052 * v1
    draw.content(P(X(x), Y(y)), text(size: 2.5pt, fill: ink, nm), anchor: "center")
  }
  // 原图中的离群点标签
  for (nm, x, y, anc) in (
    ("Mercedes-Benz CL600", -0.155, -0.188, "center"),
    ("Mercedes-Benz SL55 AMG", -0.128, -0.238, "center"),
    ("Mercedes-Benz SL600", -0.128, -0.268, "center"),
    ("Porsche 911 GT2", -0.032, -0.323, "center"),
    ("Porsche 箱线图ster S", 0.045, -0.115, "center"),
    ("Mercedes-Benz SLK230", 0.035, -0.118, "center"),
    ("Cadillac XLR", 0.005, -0.135, "center"),
    ("Jaguar XKR coupe", -0.045, -0.155, "center"),
    ("Chrysler Crossfire", -0.015, -0.172, "center"),
    ("Ford GT", 0.055, -0.135, "center"),
    ("Chevrolet Corvette", 0.03, -0.145, "center"),
    ("Lotus Elise", 0.095, 0.045, "center"),
    ("Mini Cooper", 0.115, 0.027, "center"),
    ("Honda Insight", 0.155, 0.022, "center"),
    ("Toyota Prius", 0.16, 0.012, "center"),
    ("Honda Civic Hybrid", 0.14, 0.006, "center"),
    ("Toyota Matrix", 0.135, -0.005, "center"),
    ("Honda CR-V", 0.06, 0.032, "center"),
    ("Toyota RAV4", 0.075, 0.035, "center"),
    ("Ford Escape", 0.08, 0.042, "center"),
    ("Mazda Tribute", 0.085, 0.04, "center"),
    ("Subaru Forester", 0.07, 0.028, "center"),
    ("Hyundai Santa Fe", 0.06, 0.018, "center"),
    ("Kia Sorento", 0.055, 0.012, "center"),
    ("Jeep Liberty", 0.045, 0.022, "center"),
    ("Chevrolet Equinox", 0.05, 0.026, "center"),
    ("Pontiac Torrent", 0.048, 0.02, "center"),
    ("Saturn Vue", 0.045, 0.015, "center")
  ) {
    draw.content(P(X(x), Y(y)), text(size: 3.6pt, fill: ink, nm), anchor: anc)
  }
})
