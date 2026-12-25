#set page(width: 252.72pt, height: 59.76pt, margin: 0pt, fill: white)
#set text(font: "Consolas", size: 10.4pt)
#show raw.where(block: false): it => box(it, fill: none, inset: 0pt)
#place(top + left, dx: 1.8pt, dy: 1.0pt)[#raw("demog <- import(paste0(URL, \"DLT1%20Nodes.csv\"))", lang: "r", block: false)]
#place(top + left, dx: 1.8pt, dy: 13.0pt)[#raw("demog <- demog |>", lang: "r", block: false)]
