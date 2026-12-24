.class Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView$1;
.super Landroid/view/inputmethod/InputConnectionWrapper;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;->onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private lastComposing:Ljava/lang/String;

.field final synthetic this$0:Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;


# direct methods
.method constructor <init>(Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;Landroid/view/inputmethod/InputConnection;Z)V
    .locals 0
    .param p1, "this$0"    # Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;
    .param p2, "arg0"    # Landroid/view/inputmethod/InputConnection;
    .param p3, "arg1"    # Z
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 1220
    iput-object p1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView$1;->this$0:Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

    invoke-direct {p0, p2, p3}, Landroid/view/inputmethod/InputConnectionWrapper;-><init>(Landroid/view/inputmethod/InputConnection;Z)V

    return-void
.end method


# virtual methods
.method public commitText(Ljava/lang/CharSequence;I)Z
    .locals 3
    .param p1, "text"    # Ljava/lang/CharSequence;
    .param p2, "newCursorPosition"    # I

    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView$1;->this$0:Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

    invoke-static {v0}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;->-$$Nest$fgetinputListener(Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;)Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView$InputListener;

    move-result-object v0

    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView$1;->lastComposing:Ljava/lang/String;

    invoke-static {v1, p1, v0}, Lcom/luo/atlasvm/qemudbus/MaliInputHelper;->applyComposing(Ljava/lang/String;Ljava/lang/CharSequence;Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView$InputListener;)Ljava/lang/String;

    const-string v1, ""

    iput-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView$1;->lastComposing:Ljava/lang/String;

    const/4 v1, 0x1

    return v1
.end method

.method public deleteSurroundingText(II)Z
    .locals 2
    .param p1, "beforeLength"    # I
    .param p2, "afterLength"    # I

    .line 1241
    if-lez p1, :cond_0

    .line 1242
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView$1;->this$0:Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

    invoke-static {v0}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;->-$$Nest$fgetinputListener(Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;)Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView$InputListener;

    move-result-object v0

    const/16 v1, 0x20

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-interface {v0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView$InputListener;->onDeleteBackward(I)V

    .line 1244
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public finishComposingText()Z
    .locals 1

    .line 1236
    const/4 v0, 0x1

    return v0
.end method

.method public sendKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1
    .param p1, "event"    # Landroid/view/KeyEvent;

    .line 1249
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView$1;->this$0:Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

    invoke-static {v0}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;->-$$Nest$fgetinputListener(Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;)Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView$InputListener;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView$InputListener;->onKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-super {p0, p1}, Landroid/view/inputmethod/InputConnectionWrapper;->sendKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public setComposingText(Ljava/lang/CharSequence;I)Z
    .locals 3
    .param p1, "text"    # Ljava/lang/CharSequence;
    .param p2, "newCursorPosition"    # I

    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView$1;->this$0:Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

    invoke-static {v0}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;->-$$Nest$fgetinputListener(Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;)Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView$InputListener;

    move-result-object v0

    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView$1;->lastComposing:Ljava/lang/String;

    invoke-static {v1, p1, v0}, Lcom/luo/atlasvm/qemudbus/MaliInputHelper;->applyComposing(Ljava/lang/String;Ljava/lang/CharSequence;Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView$InputListener;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView$1;->lastComposing:Ljava/lang/String;

    const/4 v1, 0x1

    return v1
.end method
