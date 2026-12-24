package com.luo.atlasvm.qemudbus;
public class MainActivity {
    public static class KeyboardDisplayView {
        public interface InputListener {
            void onDeleteBackward(int count);
            boolean onKeyEvent(android.view.KeyEvent event);
            void onTextCommitted(String text);
        }
    }
}
