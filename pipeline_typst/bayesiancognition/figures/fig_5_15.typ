// 图 5.15 —— LDA-HMM 模型生成的 10 个主题各前 10 个词（原图 1175×725）
#import "_kit.typ": *
#let W = 1175
#let H = 725
#let K = kit(W, H, wcm: 14.0)
#let (txt, ln) = (K.txt, K.ln)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.2pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let cols = (
      ("血液","心脏","PRESSURE","身体","肺","氧气","VESSELS","ARTERIES","*","BREATHING"),
      ("森林","树","森林","陆地","土壤","区域","PARK","WILDLIFE","区域","雨"),
      ("农民","陆地","作物","农场","FOOD","人","耕作","小麦","农场","玉米"),
      ("GOVERNMENT","状态","联邦","公共","LOCAL","ACT","状态","NATIONAL","LAWS","DEPARTMENT"),
      ("LIGHT","眼","LENS","图像","MIRROR","眼睛","GLASS","物体","物体","LENSES"),
      ("水","MATTER","MOLECULES","LIQUID","PARTICLES","GAS","SOLID","SUBSTANCE","温度","变化"),
      ("故事","故事","诗","CHARACTERS","诗歌","CHARACTER","作者","诗","寿命","诗人"),
      ("药物","药物","酒精","人","饮水","人","效应","大麻","身体","USE"),
      ("BALL","GAME","团队","*","BASEBALL","玩家","FOOTBALL","玩家","FIELD","BASKETBALL")
    )
    let cols2 = (
      ("THE","一只","HIS","THIS","THEIR","THESE","YOUR","HER","MY","一些"),
      ("在","用于","至","在","带有","在","通过","来自","作为","进入"),
      ("HE","它","YOU","THEY","I","SHE","WE","THERE","THIS","WHO"),
      ("*","新","其他","第一","相同","大","好","小","LITTLE","旧"),
      ("BE","有","SEE","MAKE","DO","KNOW","GET","GO","TAKE","FIND"),
      ("SAID","MADE","USED","CAME","WENT","FOUND","CALLED","","",""),
      ("CAN","WOULD","WILL","COULD","MAY","有","MUST","DO","有","DID"),
      ("时间","WAY","YEARS","DAY","部分","数量","KIND","位置","",""),
      (",",";","(",":","",")","","","","")
    )
    for (c, rows) in cols.enumerate() {
      let x = 42 + c * 125
      for (r, w) in rows.enumerate() {
        txt(x, 40 + r * 25, w, size: 8pt)
      }
    }
    ln((24, 16), (1110, 16), stroke: st(ink, 0.8pt))
    ln((24, 278), (1110, 278), stroke: st(ink, 0.8pt))
    for (c, rows) in cols2.enumerate() {
      let x = 42 + c * 125
      for (r, w) in rows.enumerate() {
        txt(x, 308 + r * 25, w, size: 8pt)
      }
    }
  })
}
