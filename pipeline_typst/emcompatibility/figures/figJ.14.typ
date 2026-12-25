// 图 J.14 英国符合性标志 UKCA（两行 UK / CA 块字）
#import "./_kit.typ": *
#fig(157, 148, 8.0, u => {
  let dk = rgb("#1a1a1a")
  txt(u, 80, 42, text(weight: "bold", size: 34pt, "UK"), fill: dk)
  txt(u, 80, 102, text(weight: "bold", size: 34pt, "CA"), fill: dk)
})
