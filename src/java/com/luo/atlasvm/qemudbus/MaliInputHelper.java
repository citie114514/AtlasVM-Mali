package com.luo.atlasvm.qemudbus;

/** ASCII -> QEMU qnum (XT set1 style) for AtlasVM-Mali keyboard text injection. */
public final class MaliInputHelper {
    private MaliInputHelper() {}

    // Linux/XT key numbers for a-z (matches QEMU qnum expected by D-Bus Keyboard.Press)
    private static final int[] LETTERS = {
        0x1e, 0x30, 0x2e, 0x20, 0x12, 0x21, 0x22, 0x23, 0x17, 0x24, 0x25, 0x26, 0x32,
        0x31, 0x18, 0x19, 0x10, 0x13, 0x1f, 0x14, 0x16, 0x2f, 0x11, 0x2d, 0x15, 0x2c
    };

    /** Returns -1 if unsupported; otherwise low 16 bits = qnum, bit 16 = needs Shift. */
    public static int charToKey(int c) {
        if (c >= 'a' && c <= 'z') return LETTERS[c - 'a'];
        if (c >= 'A' && c <= 'Z') return 0x10000 | LETTERS[c - 'A'];
        if (c >= '1' && c <= '9') return c - '1' + 2;
        if (c == '0') return 11;
        switch (c) {
            case '\n': case '\r': return 28; // ret
            case '\t': return 15;            // tab
            case ' ': return 57;             // spc
            case '\b': return 14;            // backspace
            case '-': return 12;  case '_': return 0x1000c;
            case '=': return 13;  case '+': return 0x1000d;
            case '[': return 26;  case '{': return 0x1001a;
            case ']': return 27;  case '}': return 0x1001b;
            case '\\': return 43; case '|': return 0x1002b;
            case ';': return 39;  case ':': return 0x10027;
            case '\'': return 40; case '"': return 0x10028;
            case '`': return 41;  case '~': return 0x10029;
            case ',': return 51;  case '<': return 0x10033;
            case '.': return 52;  case '>': return 0x10034;
            case '/': return 53;  case '?': return 0x10035;
            case '!': return 0x10002;
            case '@': return 0x10003;
            case '#': return 0x10004;
            case '$': return 0x10005;
            case '%': return 0x10006;
            case '^': return 0x10007;
            case '&': return 0x10008;
            case '*': return 0x10009;
            case '(': return 0x1000a;
            case ')': return 0x1000b;
            default: return -1;
        }
    }

    /** IME composing/commit diff: sends backspaces for removed suffix, then commits new suffix. Returns new tracked text. */
    public static String applyComposing(String last, CharSequence text, MainActivity.KeyboardDisplayView.InputListener listener) {
        String nw = text == null ? "" : text.toString();
        if (last == null) last = "";
        int cp = 0;
        int max = Math.min(last.length(), nw.length());
        while (cp < max && last.charAt(cp) == nw.charAt(cp)) cp++;
        int del = last.length() - cp;
        if (listener != null) {
            if (del > 0) listener.onDeleteBackward(del);
            if (cp < nw.length()) listener.onTextCommitted(nw.substring(cp));
        }
        return nw;
    }
}
