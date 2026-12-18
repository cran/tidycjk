## ----include = FALSE----------------------------------------------------------
knitr::opts_chunk$set(
  collapse = TRUE, message = FALSE, warning = FALSE, comment = "#>"
)

## ----setup--------------------------------------------------------------------
library(tidycjk)

## ----jamo---------------------------------------------------------------------
cjk_jamo("한글")

## ----jamo-roundtrip-----------------------------------------------------------
back <- vapply(cjk_jamo("한글"), paste, character(1), collapse = "")
cjk_compose_jamo(back)

## ----jamo-other---------------------------------------------------------------
cjk_jamo("café")
cjk_compose_jamo("豈") == "豈"

## ----jamo-count---------------------------------------------------------------
nchar("한")
cjk_width("한")
lengths(cjk_jamo("한"))

## ----kana---------------------------------------------------------------------
to_hiragana("カタカナ")
to_katakana("ひらがな")

to_hiragana(to_katakana("ひらがな"))

## ----kana-mixed-roundtrip-----------------------------------------------------
x <- "アか"                      # one katakana, one hiragana
to_hiragana(x)                    # both become hiragana
to_katakana(to_hiragana(x))       # and cannot be told apart again

## ----kana-icu-----------------------------------------------------------------
to_hiragana("ヵヶ")
to_katakana("ヿ")

## ----kana-mixed---------------------------------------------------------------
to_katakana("日本語のtext です")

## ----kana-width---------------------------------------------------------------
to_hiragana("ｶﾀｶﾅ")
to_katakana("ｶﾞ")
nchar(to_katakana("ｶﾞ"))

## ----han----------------------------------------------------------------------
cjk_simplify("漢字")
cjk_traditionalize("汉字")

## ----han-context--------------------------------------------------------------
cjk_traditionalize(c("头发", "发送"))   # hair, send
cjk_traditionalize(c("干净", "树干"))   # clean, tree trunk
cjk_traditionalize(c("后天", "皇后"))   # after, empress: 后 splits both ways

## ----han-limit----------------------------------------------------------------
cjk_traditionalize(c("软件", "鼠标", "网络"))

## ----romanize-----------------------------------------------------------------
cjk_romanize("中文")
cjk_romanize("中文", ascii = TRUE)

## ----romanize-zh--------------------------------------------------------------
cjk_romanize("中文", tone = "number")
cjk_romanize("中文", tone = "none")
cjk_romanize("廣東話", chinese = "jyutping")
cjk_romanize("单", chinese = "pinyin_names")

## ----romanize-ja-systems------------------------------------------------------
kana <- c("とうきょう", "しんぶん", "まっちゃ", "コーヒー", "ぢ", "を")
data.frame(
  kana,
  icu = cjk_romanize(kana),
  hepburn = cjk_romanize(kana, japanese = "hepburn"),
  kunrei = cjk_romanize(kana, japanese = "kunrei"),
  nihon = cjk_romanize(kana, japanese = "nihon")
)

## ----romanize-ko--------------------------------------------------------------
ko <- c("종로", "신라", "독립문", "같이", "좋고", "북한")
data.frame(ko, icu = cjk_romanize(ko), rr = cjk_romanize(ko, korean = "rr"))

## ----romanize-ja--------------------------------------------------------------
cjk_romanize("私は日本語を話します", japanese = "hepburn")

## ----romanize-polyphone-------------------------------------------------------
cjk_romanize(c("银行", "音乐"))   # bank, music: yín háng and yīn yuè

## ----zhuyin-------------------------------------------------------------------
cjk_zhuyin(c("中文", "我的"))

## ----shinjitai----------------------------------------------------------------
to_shinjitai("舊字體")
to_kyujitai("旧字体")
c(japanese = to_shinjitai("廣"), chinese = cjk_simplify("廣"))

## ----to-hangul----------------------------------------------------------------
to_hangul(c("大韓民國", "勞動", "比率", "不動産"))
to_hangul("李", initial_law = FALSE)

## ----width-forms--------------------------------------------------------------
as.numeric(to_halfwidth("１２３"))

to_halfwidth("½ Ⅸ ①")   # NFKC rewrites all three; this leaves them

## ----voiced-------------------------------------------------------------------
x <- "ｶﾞ"
nchar(x)
nchar(to_halfwidth(x))
to_halfwidth(x) == "ガ"

## ----normalize----------------------------------------------------------------
both <- c("が", "が")   # composed, then KA + voiced mark
nchar(both)
nchar(cjk_normalize(both))

## ----nfkc---------------------------------------------------------------------
cjk_normalize("ＡＢ　①", form = "nfkc")
cjk_normalize("ＡＢ　①", form = "nfc")

## ----compat-------------------------------------------------------------------
block <- vapply(c(0xF900:0xFA6D, 0xFA70:0xFAD9), intToUtf8, character(1))
sum(cjk_normalize(block, "nfc") != block)   # folded away by plain NFC
sum(cjk_normalize(block, "nfc") == block)   # and the survivors

## ----ivs----------------------------------------------------------------------
ivs <- "辻\U000E0100"
nchar(cjk_normalize(ivs))
nchar(cjk_normalize(ivs, drop_variation_selectors = TRUE))

