// 代码截图转录：fig_ch10_x04（R 代码：文本清洗与词形还原，5 行）
// 原图 1440×198，顶部横线 (1, 56, 1438)，底部横线 (193, 56, 1437)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1440, 198, 56,
  (1, 56, 1438), (193, 56, 1437),
  (
    "library(textstem)",
    "library(tm)",
    "",
    "text.clean <- removeWords(dat$Description, stopwords(\"english\"))",
    "text.clean <- lemmatize_strings(text.clean, dictionary = lexicon::hash_lemmas)",
  ),
)
