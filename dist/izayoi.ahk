; 十六夜配列 v0.2.0
; izayoi ahk で配列定義から生成したもの。直接編集しないこと。
; IME が ON でかな入力の間だけ有効になる（izayoiCondition で差し替えられる）。

#Requires AutoHotkey v2
#SingleInstance Force
; A_PriorKey でキーの並びが途切れたかを見るため、キーボードとマウスの入力を記録する
InstallKeybdHook
InstallMouseHook

; 有効にする条件。#Include する側で関数を代入すれば差し替えられる（前でも後でもよい）
if !IsSet(izayoiCondition)
    izayoiCondition := izayoiKanaInput
; 前置・後置シフトの状態を捨てる条件。状態を残したキーを受け取る。同様に差し替えられる
if !IsSet(izayoiStale)
    izayoiStale := izayoiKeyInterrupted

#HotIf izayoiCondition()
#HotString *?CX
::q::izayoiKey("q")
::w::izayoiKey("w")
::e::izayoiKey("e")
::r::izayoiKey("r")
::t::izayoiKey("t")
::y::izayoiKey("y")
::u::izayoiKey("u")
::i::izayoiKey("i")
::o::izayoiKey("o")
::p::izayoiKey("p")
::a::izayoiKey("a")
::s::izayoiKey("s")
::d::izayoiKey("d")
::f::izayoiKey("f")
::g::izayoiKey("g")
::h::izayoiKey("h")
::j::izayoiKey("j")
::k::izayoiKey("k")
::l::izayoiKey("l")
::;::izayoiKey(";")
::'::izayoiKey("'")
::z::izayoiKey("z")
::x::izayoiKey("x")
::c::izayoiKey("c")
::v::izayoiKey("v")
::b::izayoiKey("b")
::n::izayoiKey("n")
::m::izayoiKey("m")
::,::izayoiKey(",")
::.::izayoiKey(".")
::/::izayoiKey("/")

#HotIf

; フォーカスのあるウィンドウの IME が ON で、かな入力（英数でない）か
izayoiKanaInput()
{
    cbSize := 8 + A_PtrSize * 6 + 16
    info := Buffer(cbSize, 0)
    NumPut("UInt", cbSize, info, 0)
    DllCall("GetGUIThreadInfo", "UInt", 0, "Ptr", info)
    hwnd := NumGet(info, 8 + A_PtrSize, "Ptr")
    if (!hwnd) {
        try hwnd := WinGetID("A")
        catch
            return false
    }
    ime := DllCall("imm32\ImmGetDefaultIMEWnd", "Ptr", hwnd, "Ptr")
    ; WM_IME_CONTROL, IMC_GETOPENSTATUS
    if (!DllCall("SendMessage", "Ptr", ime, "UInt", 0x0283, "Ptr", 0x05, "Ptr", 0)) {
        return false
    }
    ; WM_IME_CONTROL, IMC_GETCONVERSIONMODE。IME_CMODE_NATIVE（かな）でなければ英数
    mode := DllCall("SendMessage", "Ptr", ime, "UInt", 0x0283, "Ptr", 0x01, "Ptr", 0)
    return (mode & 0x01) != 0
}

; 直前に打ったキー（A_PriorKey）が、状態を残したキー key でないか
izayoiKeyInterrupted(key)
{
    return GetKeySC(A_PriorKey) != GetKeySC(key)
}

; 前置・後置シフトの状態。izayoiStale が真を返せば捨てる
izayoiState()
{
    static state := {pending: "", last: "", prev: "", key: ""}
    if (state.key != "" and izayoiStale(state.key)) {
        state.pending := "", state.last := "", state.prev := "", state.key := ""
    }
    return state
}

; 直前の bs 文字を消して text を出す
izayoiReplace(bs, text)
{
    if (bs > 0) {
        SendEvent "{BS " bs "}"
    }
    if (text != "") {
        SendEvent "{Text}" text
    }
}

izayoiKey(key)
{
    ; 前置シフトのキー → 単独打鍵の句読点
    static prefix := Map(
        "d", "。",
        "k", "、"
    )
    static layers := Map(
        "base", Map(
            "q", "ゃ",
            "w", "の",
            "e", "に",
            "r", "ょ",
            "t", "ゅ",
            "y", "つ",
            "u", "う",
            "i", "な",
            "o", "こ",
            "p", "も",
            "a", "っ",
            "s", "い",
            "f", "か",
            "g", "て",
            "h", "た",
            "j", "ん",
            "l", "し",
            ";", "は",
            "'", "り",
            "z", "ー",
            "x", "れ",
            "c", "を",
            "v", "と",
            "b", "ま",
            "n", "く",
            "m", "る",
            ",", "あ",
            ".", "す",
            "/", "さ"
        ),
        "d", Map(
            "q", "／",
            "w", "び",
            "e", "ぺ",
            "r", "ぞ",
            "t", "ぼ",
            "y", "ぅ",
            "u", "ゆ",
            "i", "ち",
            "o", "ろ",
            "p", "ぁ",
            "a", "べ",
            "s", "ぶ",
            "d", "ぜ",
            "f", "が",
            "g", "で",
            "h", "わ",
            "j", "き",
            "k", "け",
            "l", "ら",
            ";", "ぇ",
            "'", "・",
            "z", "－",
            "x", "ぴ",
            "c", "ゐ",
            "v", "ど",
            "b", "ぱ",
            "n", "や",
            "m", "む",
            ",", "ね",
            ".", "ぃ",
            "/", "ぉ"
        ),
        "k", Map(
            "q", "？",
            "w", "ひ",
            "e", "め",
            "r", "そ",
            "t", "ほ",
            "y", "づ",
            "u", "ヴ",
            "i", "ぢ",
            "o", "ご",
            "p", "ぽ",
            "a", "へ",
            "s", "ふ",
            "d", "せ",
            "f", "お",
            "g", "え",
            "h", "だ",
            "j", "ぎ",
            "k", "げ",
            "l", "じ",
            ";", "ば",
            "'", "※",
            "z", "！",
            "x", "み",
            "c", "～",
            "v", "よ",
            "b", "ぬ",
            "n", "ぐ",
            "m", "ぷ",
            ",", "ゑ",
            ".", "ず",
            "/", "ざ"
        )
    )
    ; 後置シフト: トリガーの文字 → {直前の文字: 置き換え後}
    static postfix := Map(
        "ゃ", Map(
            "て", "てぃ",
            "で", "でぃ",
            "こ", "くぃ",
            "ご", "ぐぃ",
            "と", "つぃ",
            "ど", "づぃ",
            "か", "うぃ",
            "お", "うぃ",
            "へ", "ふぃ",
            "べ", "ヴぃ",
            "う", "いぇ",
            "す", "すぃ",
            "ず", "ずぃ",
            "ふ", "ふぁ",
            "つ", "つぁ",
            "く", "くぁ",
            "ぐ", "ぐぁ",
            "ヴ", "ヴぁ",
            "を", "‥‥",
            "づ", "；",
            "も", "『",
            "ぽ", "〔",
            "た", "←",
            "だ", "↑",
            "は", "「",
            "ば", "【",
            "る", "○",
            "ぷ", "☆",
            "あ", "□",
            "ゑ", "◇",
            "さ", "△",
            "ざ", "▽",
            "げ", "ゃ",
            "ん", "きゃ",
            "な", "ちゃ",
            "の", "ひゃ",
            "れ", "みゃ",
            "っ", "ふぃ",
            "い", "ふぁ"
        ),
        "ょ", Map(
            "て", "ちぇ",
            "で", "ぢぇ",
            "こ", "くぇ",
            "ご", "ぐぇ",
            "と", "つぇ",
            "ど", "づぇ",
            "か", "うぇ",
            "お", "うぇ",
            "へ", "ふぇ",
            "べ", "ヴぇ",
            "う", "うぉ",
            "す", "しぇ",
            "ず", "じぇ",
            "ふ", "ふぉ",
            "つ", "つぉ",
            "く", "くぉ",
            "ぐ", "ぐぉ",
            "ヴ", "ヴぉ",
            "を", "……",
            "づ", "’",
            "も", "』",
            "ぽ", "〕",
            "た", "→",
            "だ", "↓",
            "は", "」",
            "ば", "】",
            "る", "●",
            "ぷ", "★",
            "あ", "■",
            "ゑ", "◆",
            "さ", "▲",
            "ざ", "▼",
            "げ", "ょ",
            "ん", "きょ",
            "な", "ちょ",
            "の", "ひょ",
            "れ", "みょ",
            "っ", "ふぇ",
            "い", "ふぉ"
        ),
        "ゅ", Map(
            "こ", "ヵ",
            "ご", "ヶ",
            "と", "とぅ",
            "ど", "どぅ",
            "へ", "ふぃ",
            "べ", "ヴぃ",
            "う", "ゎ",
            "ふ", "ふゅ",
            "つ", "゛",
            "く", "くゎ",
            "ぐ", "ぐゎ",
            "を", "―",
            "づ", "゜",
            "た", "⇒",
            "だ", "⇔",
            "る", "◎",
            "あ", "×",
            "げ", "ゅ",
            "ん", "きゅ",
            "な", "ちゅ",
            "の", "ひゅ",
            "れ", "みゅ",
            "っ", "ふぃ",
            "い", "ふゅ"
        )
    )
    static symbolRules := Map(), yoonHeads := ""
    state := izayoiState()
    state.key := key
    if (state.pending != "") {
        ; 前置シフトのキーで出しておいた句読点を消して、シフト面の文字にする
        layer := state.pending
        shown := prefix[layer]
        state.pending := ""
    } else if (prefix.Has(key)) {
        ; 単独打鍵の句読点を先に出しておく。直前の文字は後置シフトのために覚えたまま
        state.pending := key
        izayoiReplace(0, prefix[key])
        return
    } else {
        layer := "base"
        shown := ""
    }
    text := layers[layer].Get(key, "")
    before := state.last
    if (text == "") {
        izayoiReplace(StrLen(shown), "")
        state.last := "", state.prev := ""
    } else if (postfix.Has(text) and postfix[text].Has(before)
            and !(symbolRules.Has(text) and symbolRules[text].Has(before)
            and state.prev != "" and InStr(yoonHeads, state.prev))) {
        ; 置き換えた文字にはさらに後置シフトをかけない
        izayoiReplace(StrLen(shown) + StrLen(before), postfix[text][before])
        state.last := "", state.prev := ""
    } else {
        izayoiReplace(StrLen(shown), text)
        state.prev := before, state.last := text
    }
}
