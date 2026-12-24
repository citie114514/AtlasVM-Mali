.class public final Lcom/luo/atlasvm/qemudbus/MainActivity;
.super Landroidx/activity/ComponentActivity;
.source "MainActivity.java"

# interfaces
.implements Lcom/luo/atlasvm/qemudbus/MiuixUiActions;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;,
        Lcom/luo/atlasvm/qemudbus/MainActivity$DisplayMouseTouchListener;,
        Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;,
        Lcom/luo/atlasvm/qemudbus/MainActivity$HomeAction;,
        Lcom/luo/atlasvm/qemudbus/MainActivity$MouseMotion;,
        Lcom/luo/atlasvm/qemudbus/MainActivity$InputPassthroughScrollView;
    }
.end annotation


# static fields
.field private static final DEFAULT_ADDRESS:Ljava/lang/String; = "unix:path=/data/user/0/com.luo.atlasvm.qemudbus/cache/qemu-session-bus.sock"

.field private static final MAX_DISPLAY_LOG_CHARS:I = 0x3e80

.field private static final MOUSE_LEFT:I = 0x0

.field private static final MOUSE_RIGHT:I = 0x2

.field private static final MOUSE_WHEEL_DOWN:I = 0x4

.field private static final MOUSE_WHEEL_UP:I = 0x3

.field private static final PAGE_DISPLAY:I = 0x2

.field private static final PAGE_HOME:I = 0x0

.field private static final PAGE_SETTINGS:I = 0x1

.field private static final PAGE_SETUP:I = 0x3

.field private static final PAGE_VM_CONFIGURATION:I = 0x4

.field private static final PAGE_VM_IMAGE_SELECTION:I = 0x5

.field private static final PREF_KEEP_SCREEN_ON_WHILE_CONNECTED:Ljava/lang/String; = "keepScreenOnWhileConnected"

.field private static final TAG:Ljava/lang/String; = "AtlasVM"


# instance fields
.field private activityResumed:Z

.field private altLatched:Z

.field private ctrlLatched:Z

.field private volatile displayConnectionInProgress:Z

.field private final displayLogBuffer:Ljava/lang/StringBuilder;

.field private displayMouseTouchListener:Lcom/luo/atlasvm/qemudbus/MainActivity$DisplayMouseTouchListener;

.field private volatile displaySession:Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;

.field private displayView:Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

.field private displayedBitmap:Landroid/graphics/Bitmap;

.field private final heldKeycodes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private homeBusy:Z

.field private final homePreviewRefresh:Ljava/lang/Runnable;

.field private homeStatusCheckInProgress:Z

.field private imagePickerLauncher:Landroidx/activity/result/ActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/ActivityResultLauncher<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private loggedFrameHeight:I

.field private loggedFrameWidth:I

.field private final mouseMotionWorkerScheduled:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mouseUnavailableLogged:Z

.field private volatile pageMode:I

.field private final pendingModifierRelease:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private final pendingMouseMotion:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lcom/luo/atlasvm/qemudbus/MainActivity$MouseMotion;",
            ">;"
        }
    .end annotation
.end field

.field private final previewHandler:Landroid/os/Handler;

.field private setupEditing:Z

.field private shiftLatched:Z

.field private uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

.field private final vmConfigSaveGeneration:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final vmStatusMonitor:Ljava/lang/Runnable;

.field private vulkanDetectionInProgress:Z

.field private final worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public static synthetic $r8$lambda$AsFqHCSApmw1LdLMbuVygW01-7I(Lcom/luo/atlasvm/qemudbus/MainActivity;Landroid/net/Uri;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->onImagePicked(Landroid/net/Uri;)V

    return-void
.end method

.method public static synthetic $r8$lambda$KVmoCisn_FXqWjcVTMBM3FqYSkM(Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;)Z
    .locals 0

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$noUkM_zhurshSj4xHaZgH2VgGKM(Lcom/luo/atlasvm/qemudbus/MainActivity;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->deployBundledEnvironment()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetactivityResumed(Lcom/luo/atlasvm/qemudbus/MainActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->activityResumed:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetdisplayConnectionInProgress(Lcom/luo/atlasvm/qemudbus/MainActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayConnectionInProgress:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetdisplaySession(Lcom/luo/atlasvm/qemudbus/MainActivity;)Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;
    .locals 0

    iget-object p0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displaySession:Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdisplayView(Lcom/luo/atlasvm/qemudbus/MainActivity;)Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;
    .locals 0

    iget-object p0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayView:Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpageMode(Lcom/luo/atlasvm/qemudbus/MainActivity;)I
    .locals 0

    iget p0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pageMode:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetpreviewHandler(Lcom/luo/atlasvm/qemudbus/MainActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->previewHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetuiState(Lcom/luo/atlasvm/qemudbus/MainActivity;)Lcom/luo/atlasvm/qemudbus/MiuixUiState;
    .locals 0

    iget-object p0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetworker(Lcom/luo/atlasvm/qemudbus/MainActivity;)Ljava/util/concurrent/ExecutorService;
    .locals 0

    iget-object p0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->worker:Ljava/util/concurrent/ExecutorService;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputdisplayConnectionInProgress(Lcom/luo/atlasvm/qemudbus/MainActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayConnectionInProgress:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputdisplaySession(Lcom/luo/atlasvm/qemudbus/MainActivity;Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;)V
    .locals 0

    iput-object p1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displaySession:Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhomeBusy(Lcom/luo/atlasvm/qemudbus/MainActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->homeBusy:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhomeStatusCheckInProgress(Lcom/luo/atlasvm/qemudbus/MainActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->homeStatusCheckInProgress:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmouseUnavailableLogged(Lcom/luo/atlasvm/qemudbus/MainActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->mouseUnavailableLogged:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mappendDisplayLog(Lcom/luo/atlasvm/qemudbus/MainActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->appendDisplayLog(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdispatchGuestKeyEvent(Lcom/luo/atlasvm/qemudbus/MainActivity;Landroid/view/KeyEvent;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->dispatchGuestKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mdp(Lcom/luo/atlasvm/qemudbus/MainActivity;I)I
    .locals 0

    invoke-direct {p0, p1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->dp(I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$menqueueMouseButton(Lcom/luo/atlasvm/qemudbus/MainActivity;IZ)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/luo/atlasvm/qemudbus/MainActivity;->enqueueMouseButton(IZ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$menqueueMouseClick(Lcom/luo/atlasvm/qemudbus/MainActivity;III)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/luo/atlasvm/qemudbus/MainActivity;->enqueueMouseClick(III)V

    return-void
.end method

.method static bridge synthetic -$$Nest$menqueueMouseDragStart(Lcom/luo/atlasvm/qemudbus/MainActivity;IIII)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/luo/atlasvm/qemudbus/MainActivity;->enqueueMouseDragStart(IIII)V

    return-void
.end method

.method static bridge synthetic -$$Nest$menqueueMouseMove(Lcom/luo/atlasvm/qemudbus/MainActivity;IIII)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/luo/atlasvm/qemudbus/MainActivity;->enqueueMouseMove(IIII)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetHomeEnvironmentStatus(Lcom/luo/atlasvm/qemudbus/MainActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->getHomeEnvironmentStatus(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mpollVmStatus(Lcom/luo/atlasvm/qemudbus/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->pollVmStatus()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreadData(Lcom/luo/atlasvm/qemudbus/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->readData()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefreshHomePreviewSession(Lcom/luo/atlasvm/qemudbus/MainActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->refreshHomePreviewSession(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreportVmGameState(Lcom/luo/atlasvm/qemudbus/MainActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->reportVmGameState(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mscheduleVmStatusMonitor(Lcom/luo/atlasvm/qemudbus/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->scheduleVmStatusMonitor()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendTap(Lcom/luo/atlasvm/qemudbus/MainActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->sendTap(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendTextToGuest(Lcom/luo/atlasvm/qemudbus/MainActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->sendTextToGuest(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetHomeActionsEnabled(Lcom/luo/atlasvm/qemudbus/MainActivity;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->setHomeActionsEnabled(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowFrame(Lcom/luo/atlasvm/qemudbus/MainActivity;Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplayFrame;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->showFrame(Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplayFrame;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateHomePreviewBitmap(Lcom/luo/atlasvm/qemudbus/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->updateHomePreviewBitmap()V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 68
    invoke-direct {p0}, Landroidx/activity/ComponentActivity;-><init>()V

    .line 86
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->worker:Ljava/util/concurrent/ExecutorService;

    .line 87
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->previewHandler:Landroid/os/Handler;

    .line 88
    new-instance v0, Lcom/luo/atlasvm/qemudbus/MainActivity$1;

    invoke-direct {v0, p0}, Lcom/luo/atlasvm/qemudbus/MainActivity$1;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;)V

    iput-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->homePreviewRefresh:Ljava/lang/Runnable;

    .line 102
    new-instance v0, Lcom/luo/atlasvm/qemudbus/MainActivity$2;

    invoke-direct {v0, p0}, Lcom/luo/atlasvm/qemudbus/MainActivity$2;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;)V

    iput-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->vmStatusMonitor:Ljava/lang/Runnable;

    .line 113
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pendingMouseMotion:Ljava/util/concurrent/atomic/AtomicReference;

    .line 114
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->mouseMotionWorkerScheduled:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 115
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->vmConfigSaveGeneration:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayLogBuffer:Ljava/lang/StringBuilder;

    .line 124
    const/4 v0, 0x0

    iput v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pageMode:I

    .line 136
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pendingModifierRelease:Ljava/util/Map;

    .line 137
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->heldKeycodes:Ljava/util/Set;

    return-void
.end method

.method private addStroke(Ljava/util/List;IZ)V
    .locals 1
    .param p2, "keycode"    # I
    .param p3, "pressed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;",
            ">;IZ)V"
        }
    .end annotation

    .line 324
    .local p1, "keys":Ljava/util/List;, "Ljava/util/List<Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;>;"
    new-instance v0, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;

    invoke-direct {v0, p2, p3}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;-><init>(IZ)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 325
    return-void
.end method

.method private advanceSetupWizard()V
    .locals 4

    .line 1523
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getWizardStep()I

    move-result v0

    .line 1524
    .local v0, "step":I
    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getLicenseAccepted()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1525
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v2, "\u8bf7\u5148\u786e\u8ba4\u8bb8\u53ef\u8bf4\u660e\u3002"

    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupMessage(Ljava/lang/String;)V

    .line 1526
    return-void

    .line 1528
    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getRootReady()Z

    move-result v1

    if-nez v1, :cond_1

    .line 1529
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v2, "\u8bf7\u5148\u5b8c\u6210 Root \u6743\u9650\u68c0\u6d4b\u3002"

    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupMessage(Ljava/lang/String;)V

    .line 1530
    return-void

    .line 1532
    :cond_1
    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getImageReady()Z

    move-result v1

    if-nez v1, :cond_2

    .line 1533
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v2, "\u8bf7\u5148\u9009\u62e9\u5e76\u9a8c\u8bc1\u4e00\u4e2a\u652f\u6301\u7684\u865a\u62df\u673a\u955c\u50cf\u3002"

    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupMessage(Ljava/lang/String;)V

    .line 1534
    return-void

    .line 1536
    :cond_2
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v2, ""

    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupMessage(Ljava/lang/String;)V

    .line 1537
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    add-int/lit8 v2, v0, 0x1

    const/4 v3, 0x4

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setWizardStep(I)V

    .line 1538
    return-void
.end method

.method private appendDisplayLog(Ljava/lang/String;)V
    .locals 6
    .param p1, "message"    # Ljava/lang/String;

    .line 1681
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v1

    if-eq v0, v1, :cond_0

    .line 1682
    new-instance v0, Lcom/luo/atlasvm/qemudbus/MainActivity$4;

    invoke-direct {v0, p0, p1}, Lcom/luo/atlasvm/qemudbus/MainActivity$4;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1688
    return-void

    .line 1690
    :cond_0
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm:ss"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    .line 1691
    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 1692
    .local v0, "timestamp":Ljava/lang/String;
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayLogBuffer:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1693
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayLogBuffer:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    const/16 v2, 0x3e80

    if-le v1, v2, :cond_2

    .line 1694
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayLogBuffer:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    sub-int/2addr v1, v2

    .line 1695
    .local v1, "excess":I
    iget-object v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayLogBuffer:Ljava/lang/StringBuilder;

    const-string v3, "\n"

    invoke-virtual {v2, v3, v1}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result v2

    .line 1696
    .local v2, "nextLine":I
    iget-object v3, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayLogBuffer:Ljava/lang/StringBuilder;

    if-ltz v2, :cond_1

    add-int/lit8 v4, v2, 0x1

    goto :goto_0

    :cond_1
    move v4, v1

    :goto_0
    const/4 v5, 0x0

    invoke-virtual {v3, v5, v4}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 1698
    .end local v1    # "excess":I
    .end local v2    # "nextLine":I
    :cond_2
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    iget-object v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayLogBuffer:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setDisplayLog(Ljava/lang/String;)V

    .line 1699
    const-string v1, "AtlasVM"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1700
    return-void
.end method

.method private appendHeldKeyReleases(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;",
            ">;)V"
        }
    .end annotation

    .line 338
    .local p1, "keys":Ljava/util/List;, "Ljava/util/List<Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;>;"
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->heldKeycodes:Ljava/util/Set;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 339
    .local v0, "held":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 340
    .local v2, "keycode":I
    invoke-direct {p0, v2}, Lcom/luo/atlasvm/qemudbus/MainActivity;->isModifierKey(I)Z

    move-result v4

    if-nez v4, :cond_0

    .line 341
    invoke-direct {p0, p1, v2, v3}, Lcom/luo/atlasvm/qemudbus/MainActivity;->addStroke(Ljava/util/List;IZ)V

    .line 343
    .end local v2    # "keycode":I
    :cond_0
    goto :goto_0

    .line 344
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 345
    .restart local v2    # "keycode":I
    invoke-direct {p0, v2}, Lcom/luo/atlasvm/qemudbus/MainActivity;->isModifierKey(I)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 346
    invoke-direct {p0, p1, v2, v3}, Lcom/luo/atlasvm/qemudbus/MainActivity;->addStroke(Ljava/util/List;IZ)V

    .line 348
    .end local v2    # "keycode":I
    :cond_2
    goto :goto_1

    .line 349
    :cond_3
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->heldKeycodes:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    .line 350
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pendingModifierRelease:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 351
    return-void
.end method

.method private static clampDelta(J)I
    .locals 4
    .param p0, "value"    # J

    .line 658
    const-wide/16 v0, 0x2000

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    const-wide/16 v2, -0x2000

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method

.method private clearModifierLatches()V
    .locals 1

    .line 354
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->ctrlLatched:Z

    .line 355
    iput-boolean v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->altLatched:Z

    .line 356
    iput-boolean v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->shiftLatched:Z

    .line 357
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->refreshModifierButtons()V

    .line 358
    return-void
.end method

.method private closeDisplaySession()V
    .locals 3

    .line 1860
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->stopHomePreviewRefresh()V

    .line 1861
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displaySession:Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;

    .line 1862
    .local v0, "session":Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displaySession:Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;

    .line 1863
    iput-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayedBitmap:Landroid/graphics/Bitmap;

    .line 1864
    iget-object v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    if-eqz v2, :cond_0

    .line 1865
    iget-object v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v2, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setHomePreviewBitmap(Landroid/graphics/Bitmap;)V

    .line 1867
    :cond_0
    iget-object v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayView:Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

    if-eqz v2, :cond_1

    .line 1868
    iget-object v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayView:Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

    invoke-virtual {v2, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1869
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayView:Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;->setGuestFrameSize(II)V

    .line 1871
    :cond_1
    if-eqz v0, :cond_2

    .line 1872
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->worker:Ljava/util/concurrent/ExecutorService;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda20;

    invoke-direct {v2, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda20;-><init>(Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1874
    :cond_2
    return-void
.end method

.method private closeVmConfigurationPage()V
    .locals 0

    .line 1279
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->showHomePage()V

    .line 1280
    return-void
.end method

.method private closeVmImageSelectionPage()V
    .locals 2

    .line 1311
    const/4 v0, 0x4

    iput v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pageMode:I

    .line 1312
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->updateKeepScreenOnFlag()V

    .line 1313
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v1, v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setPageMode(I)V

    .line 1314
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setVmConfigSection(I)V

    .line 1315
    return-void
.end method

.method private createDisplayView()Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;
    .locals 3

    .line 227
    new-instance v0, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

    new-instance v1, Lcom/luo/atlasvm/qemudbus/MainActivity$3;

    invoke-direct {v1, p0}, Lcom/luo/atlasvm/qemudbus/MainActivity$3;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;)V

    invoke-direct {v0, p0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;-><init>(Landroid/content/Context;Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView$InputListener;)V

    .line 246
    .local v0, "view":Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 247
    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;->setBackgroundColor(I)V

    .line 248
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;->setFocusable(Z)V

    .line 249
    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;->setFocusableInTouchMode(Z)V

    .line 250
    new-instance v1, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0}, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda15;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;)V

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 251
    new-instance v1, Lcom/luo/atlasvm/qemudbus/MainActivity$DisplayMouseTouchListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/luo/atlasvm/qemudbus/MainActivity$DisplayMouseTouchListener;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;Lcom/luo/atlasvm/qemudbus/MainActivity-IA;)V

    iput-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayMouseTouchListener:Lcom/luo/atlasvm/qemudbus/MainActivity$DisplayMouseTouchListener;

    .line 252
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayMouseTouchListener:Lcom/luo/atlasvm/qemudbus/MainActivity$DisplayMouseTouchListener;

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 253
    return-object v0
.end method

.method private deployBundledEnvironment()Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1882
    new-instance v0, Lcom/luo/atlasvm/qemudbus/MainActivity$7;

    invoke-direct {v0, p0}, Lcom/luo/atlasvm/qemudbus/MainActivity$7;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;)V

    invoke-static {p0, v0}, Lcom/luo/atlasvm/qemudbus/QemuEnvironment;->deploy(Landroid/content/Context;Lcom/luo/atlasvm/qemudbus/QemuEnvironment$ProgressListener;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private deployEnvironment()V
    .locals 2

    .line 1877
    new-instance v0, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda22;

    invoke-direct {v0, p0}, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda22;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;)V

    const-string v1, "\u6b63\u5728\u91cd\u65b0\u90e8\u7f72 APK \u5185\u7f6e QEMU \u73af\u5883\u2026"

    invoke-direct {p0, v1, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->runHomeAction(Ljava/lang/String;Lcom/luo/atlasvm/qemudbus/MainActivity$HomeAction;)V

    .line 1879
    return-void
.end method

.method private dispatchGuestKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 6
    .param p1, "event"    # Landroid/view/KeyEvent;

    .line 459
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    .line 460
    return v2

    .line 462
    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->qnumForAndroidKey(I)I

    move-result v0

    .line 463
    .local v0, "keycode":I
    if-nez v0, :cond_1

    .line 464
    return v2

    .line 466
    :cond_1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    const/4 v3, 0x1

    if-nez v1, :cond_5

    .line 467
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v1

    if-nez v1, :cond_4

    .line 468
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 469
    .local v1, "keys":Ljava/util/List;, "Ljava/util/List<Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;>;"
    invoke-direct {p0, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->isModifierKey(I)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 470
    iget-object v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->heldKeycodes:Ljava/util/Set;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 471
    invoke-direct {p0, v1, v0, v3}, Lcom/luo/atlasvm/qemudbus/MainActivity;->addStroke(Ljava/util/List;IZ)V

    goto :goto_0

    .line 474
    :cond_2
    nop

    .line 475
    invoke-direct {p0, p1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->effectiveMetaState(Landroid/view/KeyEvent;)I

    move-result v2

    .line 474
    invoke-direct {p0, v1, v2}, Lcom/luo/atlasvm/qemudbus/MainActivity;->takeLatchedModifiers(Ljava/util/List;I)Ljava/util/List;

    move-result-object v2

    .line 476
    .local v2, "pressedHere":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    iget-object v4, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pendingModifierRelease:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 477
    iget-object v4, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->heldKeycodes:Ljava/util/Set;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 478
    invoke-direct {p0, v1, v0, v3}, Lcom/luo/atlasvm/qemudbus/MainActivity;->addStroke(Ljava/util/List;IZ)V

    .line 481
    .end local v2    # "pressedHere":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    :cond_3
    :goto_0
    invoke-direct {p0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->enqueueKeyStrokes(Ljava/util/List;)V

    .line 483
    .end local v1    # "keys":Ljava/util/List;, "Ljava/util/List<Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;>;"
    :cond_4
    return v3

    .line 485
    :cond_5
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    if-ne v1, v3, :cond_8

    .line 486
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 487
    .restart local v1    # "keys":Ljava/util/List;, "Ljava/util/List<Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;>;"
    iget-object v4, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->heldKeycodes:Ljava/util/Set;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 488
    invoke-direct {p0, v1, v0, v2}, Lcom/luo/atlasvm/qemudbus/MainActivity;->addStroke(Ljava/util/List;IZ)V

    .line 490
    :cond_6
    iget-object v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pendingModifierRelease:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 491
    .restart local v2    # "pressedHere":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    if-eqz v2, :cond_7

    .line 492
    invoke-direct {p0, v1, v2}, Lcom/luo/atlasvm/qemudbus/MainActivity;->releaseModifiers(Ljava/util/List;Ljava/util/List;)V

    .line 494
    :cond_7
    invoke-direct {p0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->enqueueKeyStrokes(Ljava/util/List;)V

    .line 495
    return v3

    .line 497
    .end local v1    # "keys":Ljava/util/List;, "Ljava/util/List<Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;>;"
    .end local v2    # "pressedHere":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    :cond_8
    return v3
.end method

.method private dp(I)I
    .locals 2
    .param p1, "value"    # I

    .line 2235
    int-to-float v0, p1

    invoke-virtual {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method private effectiveMetaState(Landroid/view/KeyEvent;)I
    .locals 2
    .param p1, "event"    # Landroid/view/KeyEvent;

    .line 508
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getMetaState()I

    move-result v0

    .line 509
    .local v0, "metaState":I
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    .line 516
    return v0

    .line 514
    :sswitch_0
    or-int/lit8 v1, v0, 0x1

    return v1

    nop

    :sswitch_data_0
    .sparse-switch
        0x11 -> :sswitch_0
        0x12 -> :sswitch_0
        0x4d -> :sswitch_0
        0x51 -> :sswitch_0
    .end sparse-switch
.end method

.method private enqueueKeyStrokes(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;",
            ">;)V"
        }
    .end annotation

    .line 400
    .local p1, "keys":Ljava/util/List;, "Ljava/util/List<Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;>;"
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->enqueueKeyStrokes(Ljava/util/List;Ljava/lang/String;)V

    .line 401
    return-void
.end method

.method private enqueueKeyStrokes(Ljava/util/List;Ljava/lang/String;)V
    .locals 3
    .param p2, "successMessage"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 405
    .local p1, "keys":Ljava/util/List;, "Ljava/util/List<Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;>;"
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 406
    return-void

    .line 408
    :cond_0
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displaySession:Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;

    .line 409
    .local v0, "session":Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda10;

    invoke-direct {v2, p0, v0, p1, p2}, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda10;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;Ljava/util/List;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 425
    return-void
.end method

.method private enqueueMouseButton(IZ)V
    .locals 3
    .param p1, "button"    # I
    .param p2, "pressed"    # Z

    .line 683
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displaySession:Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;

    .line 684
    .local v0, "session":Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;
    if-nez v0, :cond_0

    .line 685
    return-void

    .line 687
    :cond_0
    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;->hasMouse()Z

    move-result v1

    if-nez v1, :cond_1

    .line 688
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->logMouseUnavailableOnce()V

    .line 689
    return-void

    .line 691
    :cond_1
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda27;

    invoke-direct {v2, p0, v0, p1, p2}, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda27;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;IZ)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 702
    return-void
.end method

.method private enqueueMouseClick(III)V
    .locals 7
    .param p1, "button"    # I
    .param p2, "x"    # I
    .param p3, "y"    # I

    .line 662
    iget-object v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displaySession:Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;

    .line 663
    .local v2, "session":Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;
    if-nez v2, :cond_0

    .line 664
    return-void

    .line 666
    :cond_0
    invoke-virtual {v2}, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;->hasMouse()Z

    move-result v0

    if-nez v0, :cond_1

    .line 667
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->logMouseUnavailableOnce()V

    .line 668
    return-void

    .line 670
    :cond_1
    iget-object v6, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda13;

    move-object v1, p0

    move v3, p1

    move v4, p2

    move v5, p3

    .end local p1    # "button":I
    .end local p2    # "x":I
    .end local p3    # "y":I
    .local v3, "button":I
    .local v4, "x":I
    .local v5, "y":I
    invoke-direct/range {v0 .. v5}, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda13;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;III)V

    invoke-interface {v6, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 680
    return-void
.end method

.method private enqueueMouseDragStart(IIII)V
    .locals 8
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "dx"    # I
    .param p4, "dy"    # I

    .line 705
    iget-object v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displaySession:Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;

    .line 706
    .local v2, "session":Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;
    if-nez v2, :cond_0

    .line 707
    return-void

    .line 709
    :cond_0
    invoke-virtual {v2}, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;->hasMouse()Z

    move-result v0

    if-nez v0, :cond_1

    .line 710
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->logMouseUnavailableOnce()V

    .line 711
    return-void

    .line 713
    :cond_1
    iget-object v7, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda3;

    move-object v1, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    .end local p1    # "x":I
    .end local p2    # "y":I
    .end local p3    # "dx":I
    .end local p4    # "dy":I
    .local v3, "x":I
    .local v4, "y":I
    .local v5, "dx":I
    .local v6, "dy":I
    invoke-direct/range {v0 .. v6}, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda3;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;IIII)V

    invoke-interface {v7, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 733
    return-void
.end method

.method private enqueueMouseMove(IIII)V
    .locals 8
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "dx"    # I
    .param p4, "dy"    # I

    .line 608
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displaySession:Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;

    .line 609
    .local v1, "session":Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;
    if-nez v1, :cond_0

    .line 610
    return-void

    .line 612
    :cond_0
    invoke-virtual {v1}, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;->hasMouse()Z

    move-result v0

    if-nez v0, :cond_1

    .line 613
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->logMouseUnavailableOnce()V

    .line 614
    return-void

    .line 617
    :cond_1
    invoke-virtual {v1}, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;->isAbsoluteMouse()Z

    move-result v2

    .line 618
    .local v2, "absolute":Z
    iget-object v7, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pendingMouseMotion:Ljava/util/concurrent/atomic/AtomicReference;

    new-instance v0, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda18;

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    .end local p1    # "x":I
    .end local p2    # "y":I
    .end local p3    # "dx":I
    .end local p4    # "dy":I
    .local v3, "x":I
    .local v4, "y":I
    .local v5, "dx":I
    .local v6, "dy":I
    invoke-direct/range {v0 .. v6}, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda18;-><init>(Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;ZIIII)V

    invoke-virtual {v7, v0}, Ljava/util/concurrent/atomic/AtomicReference;->updateAndGet(Ljava/util/function/UnaryOperator;)Ljava/lang/Object;

    .line 627
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->scheduleMouseMotionWorker()V

    .line 628
    return-void
.end method

.method private finishSetupWizard()V
    .locals 4

    .line 1553
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getImageReady()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getLicenseAccepted()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 1557
    :cond_0
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getQemuEnvironmentReady()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getSetupBusy()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 1562
    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getStartupArgs()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/luo/atlasvm/qemudbus/QemuEnvironment;->validateStartupArgs(Ljava/lang/String;)V

    .line 1563
    new-instance v0, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;

    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getSetupImagePath()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getStartupArgs()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3, v3}, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;-><init>(Ljava/lang/String;Ljava/lang/String;ZZ)V

    .line 1564
    invoke-virtual {v0, p0}, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->save(Landroid/content/Context;)V

    .line 1565
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->setupEditing:Z

    .line 1566
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v1, v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setWizardEditing(Z)V

    .line 1567
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupMessage(Ljava/lang/String;)V

    .line 1568
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->showHomePage()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1571
    goto :goto_0

    .line 1569
    :catch_0
    move-exception v0

    .line 1570
    .local v0, "error":Ljava/lang/Exception;
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u4fdd\u5b58\u8bbe\u7f6e\u5931\u8d25\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupMessage(Ljava/lang/String;)V

    .line 1572
    .end local v0    # "error":Ljava/lang/Exception;
    :goto_0
    return-void

    .line 1558
    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v1, "\u8bf7\u5148\u7b49\u5f85 QEMU \u8fd0\u884c\u73af\u5883\u51c6\u5907\u5b8c\u6210\u3002"

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupMessage(Ljava/lang/String;)V

    .line 1559
    return-void

    .line 1554
    :cond_3
    :goto_2
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v1, "\u8bf7\u5b8c\u6210\u8bb8\u53ef\u786e\u8ba4\u548c\u955c\u50cf\u9009\u62e9\u3002"

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupMessage(Ljava/lang/String;)V

    .line 1555
    return-void
.end method

.method private formatGib(J)Ljava/lang/String;
    .locals 5
    .param p1, "bytes"    # J

    .line 223
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    long-to-double v1, p1

    const-wide/high16 v3, 0x41d0000000000000L    # 1.073741824E9

    div-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%.1f GiB"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getHomeEnvironmentStatus(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "imagePath"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1791
    invoke-static {p1}, Lcom/luo/atlasvm/qemudbus/QemuEnvironment;->getStatus(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1792
    .local v0, "status":Ljava/lang/String;
    const-string v1, "\u73af\u5883\uff1aAPK \u5185\u7f6e\u7248\u672c\u5df2\u90e8\u7f72"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1793
    return-object v0

    .line 1795
    :cond_0
    const-string v1, "\u865a\u62df\u673a\uff1a\u8fd0\u884c\u4e2d"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1796
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\u65b0\u7248 QEMU \u5c06\u5728\u865a\u62df\u673a\u505c\u6b62\u540e\u81ea\u52a8\u90e8\u7f72\u3002"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 1798
    :cond_1
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->deployBundledEnvironment()Ljava/lang/String;

    .line 1799
    invoke-static {p1}, Lcom/luo/atlasvm/qemudbus/QemuEnvironment;->getStatus(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private hideSystemBars()V
    .locals 3

    .line 1653
    invoke-virtual {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 1654
    .local v0, "window":Landroid/view/Window;
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    .line 1655
    .local v1, "decor":Landroid/view/View;
    const/16 v2, 0x1706

    invoke-virtual {v1, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 1662
    return-void
.end method

.method private static isInvalidImageContent(Ljava/lang/Exception;)Z
    .locals 2
    .param p0, "error"    # Ljava/lang/Exception;

    .line 1516
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 1517
    .local v0, "message":Ljava/lang/String;
    if-eqz v0, :cond_1

    const-string v1, "\u6587\u4ef6\u5934\u65e0\u6548"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1518
    const-string v1, "\u6587\u4ef6\u5c3e\u6807\u8bc6\u65e0\u6548"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1519
    const-string v1, "\u955c\u50cf\u6587\u4ef6\u4e3a\u7a7a"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 1517
    :goto_0
    return v1
.end method

.method private isModifierKey(I)Z
    .locals 1
    .param p1, "keycode"    # I

    .line 501
    const/16 v0, 0x1d

    if-eq p1, v0, :cond_1

    const/16 v0, 0x9d

    if-eq p1, v0, :cond_1

    const/16 v0, 0x2a

    if-eq p1, v0, :cond_1

    const/16 v0, 0x36

    if-eq p1, v0, :cond_1

    const/16 v0, 0x38

    if-eq p1, v0, :cond_1

    const/16 v0, 0xb8

    if-eq p1, v0, :cond_1

    const/16 v0, 0xdb

    if-eq p1, v0, :cond_1

    const/16 v0, 0xdc

    if-ne p1, v0, :cond_0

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

.method static synthetic lambda$enqueueMouseMove$4(Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;ZIIIILcom/luo/atlasvm/qemudbus/MainActivity$MouseMotion;)Lcom/luo/atlasvm/qemudbus/MainActivity$MouseMotion;
    .locals 15
    .param p0, "session"    # Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;
    .param p1, "absolute"    # Z
    .param p2, "x"    # I
    .param p3, "y"    # I
    .param p4, "dx"    # I
    .param p5, "dy"    # I
    .param p6, "previous"    # Lcom/luo/atlasvm/qemudbus/MainActivity$MouseMotion;

    .line 619
    move/from16 v2, p1

    move-object/from16 v7, p6

    if-eqz v7, :cond_1

    iget-object v0, v7, Lcom/luo/atlasvm/qemudbus/MainActivity$MouseMotion;->session:Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;

    if-ne v0, p0, :cond_1

    iget-boolean v0, v7, Lcom/luo/atlasvm/qemudbus/MainActivity$MouseMotion;->absolute:Z

    if-ne v0, v2, :cond_1

    if-eqz v2, :cond_0

    move/from16 v5, p4

    move/from16 v6, p5

    goto :goto_0

    .line 623
    :cond_0
    new-instance v8, Lcom/luo/atlasvm/qemudbus/MainActivity$MouseMotion;

    iget v0, v7, Lcom/luo/atlasvm/qemudbus/MainActivity$MouseMotion;->dx:I

    int-to-long v0, v0

    move/from16 v5, p4

    int-to-long v3, v5

    add-long/2addr v0, v3

    .line 624
    invoke-static {v0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->clampDelta(J)I

    move-result v13

    iget v0, v7, Lcom/luo/atlasvm/qemudbus/MainActivity$MouseMotion;->dy:I

    int-to-long v0, v0

    move/from16 v6, p5

    int-to-long v3, v6

    add-long/2addr v0, v3

    .line 625
    invoke-static {v0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->clampDelta(J)I

    move-result v14

    const/4 v10, 0x0

    move-object v9, p0

    move/from16 v11, p2

    move/from16 v12, p3

    invoke-direct/range {v8 .. v14}, Lcom/luo/atlasvm/qemudbus/MainActivity$MouseMotion;-><init>(Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;ZIIII)V

    .line 623
    return-object v8

    .line 619
    :cond_1
    move/from16 v5, p4

    move/from16 v6, p5

    .line 621
    :goto_0
    new-instance v0, Lcom/luo/atlasvm/qemudbus/MainActivity$MouseMotion;

    move-object v1, p0

    move/from16 v3, p2

    move/from16 v4, p3

    invoke-direct/range {v0 .. v6}, Lcom/luo/atlasvm/qemudbus/MainActivity$MouseMotion;-><init>(Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;ZIIII)V

    return-object v0
.end method

.method static synthetic lambda$onCreate$0()V
    .locals 3

    .line 168
    const-string v0, "AtlasVM"

    :try_start_0
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    .line 167
    invoke-static {v1}, Lcom/luo/atlasvm/qemudbus/QemuEnvironment;->ensureDbusSelinuxPermission(I)Ljava/lang/String;

    move-result-object v1

    .line 169
    .local v1, "result":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 170
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 174
    .end local v1    # "result":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 172
    :catch_0
    move-exception v1

    .line 173
    .local v1, "error":Ljava/lang/Exception;
    const-string v2, "\u65e0\u6cd5\u5e94\u7528 D-Bus SELinux connectto \u6743\u9650"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 175
    .end local v1    # "error":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method static synthetic lambda$showHomePage$20(Ljava/util/List;Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;)V
    .locals 4
    .param p0, "releases"    # Ljava/util/List;
    .param p1, "session"    # Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;

    .line 1634
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;

    .line 1635
    .local v1, "key":Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;
    iget v2, v1, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;->keycode:I

    iget-boolean v3, v1, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;->pressed:Z

    invoke-virtual {p1, v2, v3}, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;->sendKeycode(IZ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1636
    .end local v1    # "key":Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;
    goto :goto_0

    .line 1639
    :cond_0
    goto :goto_1

    .line 1637
    :catch_0
    move-exception v0

    .line 1638
    .local v0, "error":Ljava/lang/Exception;
    const-string v1, "AtlasVM"

    const-string v2, "\u91ca\u653e\u952e\u76d8\u4fee\u9970\u952e\u5931\u8d25"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1640
    .end local v0    # "error":Ljava/lang/Exception;
    :goto_1
    return-void
.end method

.method private logMouseUnavailableOnce()V
    .locals 1

    .line 736
    iget-boolean v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->mouseUnavailableLogged:Z

    if-nez v0, :cond_0

    .line 737
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->mouseUnavailableLogged:Z

    .line 738
    const-string v0, "\u9f20\u6807\u4e0d\u53ef\u7528\uff1aQEMU \u63a7\u5236\u53f0\u6ca1\u6709\u63d0\u4f9b D-Bus \u9f20\u6807\u63a5\u53e3"

    invoke-direct {p0, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->appendDisplayLog(Ljava/lang/String;)V

    .line 740
    :cond_0
    return-void
.end method

.method private matchWrap()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 2230
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private moveSetupWizardBack()V
    .locals 3

    .line 1541
    iget-boolean v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->setupEditing:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1542
    .local v0, "minimumStep":I
    :goto_0
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getWizardStep()I

    move-result v1

    if-le v1, v0, :cond_1

    .line 1543
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    iget-object v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getWizardStep()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setWizardStep(I)V

    .line 1544
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v2, ""

    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupMessage(Ljava/lang/String;)V

    goto :goto_1

    .line 1545
    :cond_1
    iget-boolean v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->setupEditing:Z

    if-eqz v1, :cond_2

    .line 1546
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->showHomePage()V

    goto :goto_1

    .line 1548
    :cond_2
    invoke-super {p0}, Landroidx/activity/ComponentActivity;->onBackPressed()V

    .line 1550
    :goto_1
    return-void
.end method

.method private onImagePicked(Landroid/net/Uri;)V
    .locals 2
    .param p1, "uri"    # Landroid/net/Uri;

    .line 1429
    if-nez p1, :cond_0

    .line 1430
    return-void

    .line 1432
    :cond_0
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupBusy(Z)V

    .line 1433
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setImageReady(Z)V

    .line 1434
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupImagePath(Ljava/lang/String;)V

    .line 1435
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setImageDisplayName(Ljava/lang/String;)V

    .line 1436
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setImageSize(Ljava/lang/String;)V

    .line 1437
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setImageFormat(Ljava/lang/String;)V

    .line 1438
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v1, "\u6b63\u5728\u68c0\u6d4b\u955c\u50cf\u2026"

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setImageValidationStatus(Ljava/lang/String;)V

    .line 1439
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v1, "\u6b63\u5728\u8bfb\u53d6\u5e76\u9a8c\u8bc1\u955c\u50cf\u2026"

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupMessage(Ljava/lang/String;)V

    .line 1440
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0, p1}, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda11;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;Landroid/net/Uri;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1513
    return-void
.end method

.method private openDisplayPage()V
    .locals 4

    .line 1587
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->stopHomePreviewRefresh()V

    .line 1588
    const/4 v0, 0x2

    iput v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pageMode:I

    .line 1589
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->updateKeepScreenOnFlag()V

    .line 1590
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v1, v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setPageMode(I)V

    .line 1591
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setControlPanelVisible(Z)V

    .line 1592
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayLogBuffer:Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1593
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v2, ""

    invoke-virtual {v0, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setDisplayLog(Ljava/lang/String;)V

    .line 1594
    iput v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->loggedFrameWidth:I

    .line 1595
    iput v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->loggedFrameHeight:I

    .line 1596
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayedBitmap:Landroid/graphics/Bitmap;

    .line 1600
    iget-object v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayView:Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

    .line 1596
    if-nez v0, :cond_0

    .line 1597
    const/4 v0, 0x0

    invoke-virtual {v2, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1598
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayView:Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

    invoke-virtual {v0, v1, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;->setGuestFrameSize(II)V

    goto :goto_0

    .line 1600
    :cond_0
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayedBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 1601
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayView:Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

    iget-object v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayedBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    iget-object v3, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayedBitmap:Landroid/graphics/Bitmap;

    .line 1602
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    .line 1601
    invoke-virtual {v0, v2, v3}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;->setGuestFrameSize(II)V

    .line 1604
    :goto_0
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayView:Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;->clearGuestCursor()V

    .line 1605
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayView:Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

    iget-object v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayView:Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda28;

    invoke-direct {v3, v2}, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda28;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;)V

    invoke-virtual {v0, v3}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;->post(Ljava/lang/Runnable;)Z

    .line 1606
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->hideSystemBars()V

    .line 1607
    invoke-virtual {p0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 1608
    const-string v1, "address"

    const-string v2, "unix:path=/data/user/0/com.luo.atlasvm.qemudbus/cache/qemu-session-bus.sock"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1609
    .local v0, "address":Ljava/lang/String;
    const-string v1, "\u8fdb\u5165\u5168\u5c4f\u8fde\u63a5\u753b\u9762"

    invoke-direct {p0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->appendDisplayLog(Ljava/lang/String;)V

    .line 1610
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8fde\u63a5\u5730\u5740\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->appendDisplayLog(Ljava/lang/String;)V

    .line 1611
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displaySession:Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;

    if-nez v1, :cond_1

    iget-boolean v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayConnectionInProgress:Z

    if-nez v1, :cond_1

    .line 1612
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->readData()V

    .line 1614
    :cond_1
    return-void
.end method

.method private openSettingsPage()V
    .locals 6

    .line 1256
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->closeDisplaySession()V

    .line 1257
    const/4 v0, 0x1

    iput v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pageMode:I

    .line 1258
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->updateKeepScreenOnFlag()V

    .line 1259
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->showSystemBars()V

    .line 1260
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSettingsSection(I)V

    .line 1261
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {p0, v2}, Lcom/luo/atlasvm/qemudbus/MainActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 1262
    const-string v4, "address"

    const-string v5, "unix:path=/data/user/0/com.luo.atlasvm.qemudbus/cache/qemu-session-bus.sock"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1261
    invoke-virtual {v1, v3}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setAddress(Ljava/lang/String;)V

    .line 1263
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {p0, v2}, Lcom/luo/atlasvm/qemudbus/MainActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 1264
    const-string v3, "keepScreenOnWhileConnected"

    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 1263
    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setKeepScreenOnWhileConnected(Z)V

    .line 1265
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v1, v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setPageMode(I)V

    .line 1266
    return-void
.end method

.method private openVmConfigurationPage()V
    .locals 2

    .line 1269
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->closeDisplaySession()V

    .line 1270
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setVmConfigSection(I)V

    .line 1271
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setVmConfigSavedStartupArgs(Ljava/lang/String;)V

    .line 1272
    const/4 v0, 0x4

    iput v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pageMode:I

    .line 1273
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->updateKeepScreenOnFlag()V

    .line 1274
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->showSystemBars()V

    .line 1275
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v1, v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setPageMode(I)V

    .line 1276
    return-void
.end method

.method private openVmImageSelectionPage()V
    .locals 5

    .line 1283
    iget-boolean v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->homeBusy:Z

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getHomeStatus()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u865a\u62df\u673a\uff1a\u8fd0\u884c\u4e2d"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    .line 1284
    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getHomeStatus()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u865a\u62df\u673a\uff1a\u5df2\u505c\u6b62"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 1288
    :cond_0
    invoke-static {p0}, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->load(Landroid/content/Context;)Lcom/luo/atlasvm/qemudbus/VmSetupConfig;

    move-result-object v0

    .line 1289
    .local v0, "setup":Lcom/luo/atlasvm/qemudbus/VmSetupConfig;
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->closeDisplaySession()V

    .line 1290
    const/4 v1, 0x5

    iput v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pageMode:I

    .line 1291
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->updateKeepScreenOnFlag()V

    .line 1292
    iget-object v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v2, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setPageMode(I)V

    .line 1293
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    iget-object v2, v0, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->imagePath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupImagePath(Ljava/lang/String;)V

    .line 1294
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    iget-object v2, v0, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->startupArgs:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setStartupArgs(Ljava/lang/String;)V

    .line 1295
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    iget-object v2, v0, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->imagePath:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const-string v3, ""

    if-eqz v2, :cond_1

    .line 1296
    move-object v2, v3

    goto :goto_0

    :cond_1
    new-instance v2, Ljava/io/File;

    iget-object v4, v0, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->imagePath:Ljava/lang/String;

    invoke-direct {v2, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    .line 1295
    :goto_0
    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setImageDisplayName(Ljava/lang/String;)V

    .line 1297
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v1, v3}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setImageSize(Ljava/lang/String;)V

    .line 1298
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v1, v3}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setImageFormat(Ljava/lang/String;)V

    .line 1299
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setImageReady(Z)V

    .line 1300
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    iget-object v4, v0, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->imagePath:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 1301
    const-string v4, "\u5c1a\u672a\u9009\u62e9\u955c\u50cf"

    goto :goto_1

    :cond_2
    const-string v4, "\u6b63\u5728\u68c0\u6d4b\u955c\u50cf\u2026"

    .line 1300
    :goto_1
    invoke-virtual {v1, v4}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setImageValidationStatus(Ljava/lang/String;)V

    .line 1302
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v1, v3}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupMessage(Ljava/lang/String;)V

    .line 1303
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupBusy(Z)V

    .line 1304
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->showSystemBars()V

    .line 1305
    iget-object v1, v0, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->imagePath:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 1306
    iget-object v1, v0, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->imagePath:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->refreshExistingImageDetails(Ljava/lang/String;)V

    .line 1308
    :cond_3
    return-void

    .line 1285
    .end local v0    # "setup":Lcom/luo/atlasvm/qemudbus/VmSetupConfig;
    :cond_4
    :goto_2
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v1, "\u8bf7\u5148\u505c\u6b62\u865a\u62df\u673a\uff0c\u518d\u66f4\u6362\u542f\u52a8\u955c\u50cf\u3002"

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setHomeStatus(Ljava/lang/String;)V

    .line 1286
    return-void
.end method

.method private openVmSetupWizard()V
    .locals 6

    .line 1318
    iget-boolean v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->homeBusy:Z

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getHomeStatus()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u865a\u62df\u673a\uff1a\u8fd0\u884c\u4e2d"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    .line 1319
    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getHomeStatus()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u865a\u62df\u673a\uff1a\u5df2\u505c\u6b62"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_5

    .line 1323
    :cond_0
    invoke-static {p0}, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->load(Landroid/content/Context;)Lcom/luo/atlasvm/qemudbus/VmSetupConfig;

    move-result-object v0

    .line 1324
    .local v0, "setup":Lcom/luo/atlasvm/qemudbus/VmSetupConfig;
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->closeDisplaySession()V

    .line 1325
    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->isComplete()Z

    move-result v1

    iput-boolean v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->setupEditing:Z

    .line 1326
    const/4 v1, 0x3

    iput v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pageMode:I

    .line 1327
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->updateKeepScreenOnFlag()V

    .line 1328
    iget-object v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v2, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setPageMode(I)V

    .line 1329
    iget-object v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    iget-boolean v3, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->setupEditing:Z

    invoke-virtual {v2, v3}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setWizardEditing(Z)V

    .line 1330
    iget-object v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    iget-boolean v3, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->setupEditing:Z

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_1
    move v1, v4

    :goto_0
    invoke-virtual {v2, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setWizardStep(I)V

    .line 1331
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    iget-object v2, v0, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->imagePath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupImagePath(Ljava/lang/String;)V

    .line 1332
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    iget-object v2, v0, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->startupArgs:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setStartupArgs(Ljava/lang/String;)V

    .line 1333
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    iget-boolean v2, v0, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->licenseAccepted:Z

    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setLicenseAccepted(Z)V

    .line 1334
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->isComplete()Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setImageReady(Z)V

    .line 1335
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    iget-boolean v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->setupEditing:Z

    const-string v3, ""

    if-eqz v2, :cond_2

    .line 1336
    new-instance v2, Ljava/io/File;

    iget-object v5, v0, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->imagePath:Ljava/lang/String;

    invoke-direct {v2, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_2
    move-object v2, v3

    .line 1335
    :goto_1
    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setImageDisplayName(Ljava/lang/String;)V

    .line 1337
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v1, v3}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setImageSize(Ljava/lang/String;)V

    .line 1338
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v1, v3}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setImageFormat(Ljava/lang/String;)V

    .line 1339
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    iget-boolean v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->setupEditing:Z

    if-eqz v2, :cond_3

    const-string v2, "\u6b63\u5728\u68c0\u6d4b\u955c\u50cf\u2026"

    goto :goto_2

    :cond_3
    const-string v2, "\u5c1a\u672a\u9009\u62e9"

    :goto_2
    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setImageValidationStatus(Ljava/lang/String;)V

    .line 1340
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->isComplete()Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setRootReady(Z)V

    .line 1341
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->isComplete()Z

    move-result v2

    if-eqz v2, :cond_4

    const-string v2, "\u5df2\u901a\u8fc7\u9996\u6b21\u8bbe\u7f6e\u68c0\u6d4b"

    goto :goto_3

    :cond_4
    const-string v2, "\u5c1a\u672a\u68c0\u6d4b"

    :goto_3
    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setRootStatus(Ljava/lang/String;)V

    .line 1342
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->isComplete()Z

    move-result v2

    if-eqz v2, :cond_5

    const-string v2, "\u5df2\u6388\u6743"

    goto :goto_4

    :cond_5
    const-string v2, "\u5c1a\u672a\u8bc6\u522b"

    :goto_4
    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setRootManager(Ljava/lang/String;)V

    .line 1343
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->isComplete()Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setRootCheckAttempted(Z)V

    .line 1344
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v1, v3}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupMessage(Ljava/lang/String;)V

    .line 1345
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v1, v4}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupBusy(Z)V

    .line 1346
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v1, v4}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setQemuEnvironmentReady(Z)V

    .line 1347
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v1, v4}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setQemuEnvironmentFailed(Z)V

    .line 1348
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v1, v3}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setQemuEnvironmentStatus(Ljava/lang/String;)V

    .line 1349
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->showSystemBars()V

    .line 1350
    iget-boolean v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->setupEditing:Z

    if-eqz v1, :cond_6

    .line 1351
    iget-object v1, v0, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->imagePath:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->refreshExistingImageDetails(Ljava/lang/String;)V

    .line 1353
    :cond_6
    return-void

    .line 1320
    .end local v0    # "setup":Lcom/luo/atlasvm/qemudbus/VmSetupConfig;
    :cond_7
    :goto_5
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v1, "\u8bf7\u5148\u505c\u6b62\u865a\u62df\u673a\uff0c\u518d\u4fee\u6539\u955c\u50cf\u6216\u542f\u52a8\u53c2\u6570\u3002"

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setHomeStatus(Ljava/lang/String;)V

    .line 1321
    return-void
.end method

.method private pickVmImage()V
    .locals 4

    .line 1422
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getSetupBusy()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1423
    return-void

    .line 1425
    :cond_0
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->imagePickerLauncher:Landroidx/activity/result/ActivityResultLauncher;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "*/*"

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    .line 1426
    return-void
.end method

.method private pollVmStatus()V
    .locals 3

    .line 1743
    iget-boolean v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->homeBusy:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->homeStatusCheckInProgress:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1746
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->homeStatusCheckInProgress:Z

    .line 1747
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->setHomeActionsEnabled(Z)V

    .line 1748
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getSetupImagePath()Ljava/lang/String;

    move-result-object v0

    .line 1749
    .local v0, "imagePath":Ljava/lang/String;
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/luo/atlasvm/qemudbus/MainActivity$6;

    invoke-direct {v2, p0, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity$6;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1783
    return-void

    .line 1744
    .end local v0    # "imagePath":Ljava/lang/String;
    :cond_1
    :goto_0
    return-void
.end method

.method private prepareEnvironmentForSetup()V
    .locals 3

    .line 1897
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getSetupBusy()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getQemuEnvironmentReady()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1900
    :cond_0
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupBusy(Z)V

    .line 1901
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setQemuEnvironmentFailed(Z)V

    .line 1902
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v1, "\u6b63\u5728\u68c0\u67e5 QEMU \u8fd0\u884c\u73af\u5883\u2026"

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setQemuEnvironmentStatus(Ljava/lang/String;)V

    .line 1903
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupMessage(Ljava/lang/String;)V

    .line 1904
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getSetupImagePath()Ljava/lang/String;

    move-result-object v0

    .line 1905
    .local v0, "imagePath":Ljava/lang/String;
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/luo/atlasvm/qemudbus/MainActivity$8;

    invoke-direct {v2, p0, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity$8;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1954
    return-void

    .line 1898
    .end local v0    # "imagePath":Ljava/lang/String;
    :cond_1
    :goto_0
    return-void
.end method

.method private pressModifierIfNeeded(Ljava/util/List;Ljava/util/List;I)V
    .locals 2
    .param p3, "keycode"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;I)V"
        }
    .end annotation

    .line 385
    .local p1, "keys":Ljava/util/List;, "Ljava/util/List<Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;>;"
    .local p2, "pressedHere":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->heldKeycodes:Ljava/util/Set;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 386
    const/4 v0, 0x1

    invoke-direct {p0, p1, p3, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->addStroke(Ljava/util/List;IZ)V

    .line 387
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 389
    :cond_0
    return-void
.end method

.method private qnumForAndroidKey(I)I
    .locals 4
    .param p1, "keyCode"    # I

    .line 521
    const/16 v0, 0xd

    const/16 v1, 0x9

    const/4 v2, 0x4

    const/4 v3, 0x3

    packed-switch p1, :pswitch_data_0

    .line 579
    :pswitch_0
    const/16 v0, 0x83

    if-lt p1, v0, :cond_0

    const/16 v1, 0x8c

    if-gt p1, v1, :cond_0

    .line 580
    add-int/lit8 v1, p1, 0x3b

    sub-int/2addr v1, v0

    return v1

    .line 573
    :pswitch_1
    const/16 v0, 0x53

    return v0

    .line 577
    :pswitch_2
    const/16 v0, 0x4e

    return v0

    .line 576
    :pswitch_3
    const/16 v0, 0x4a

    return v0

    .line 575
    :pswitch_4
    const/16 v0, 0x37

    return v0

    .line 574
    :pswitch_5
    const/16 v0, 0xb5

    return v0

    .line 572
    :pswitch_6
    const/16 v0, 0x49

    return v0

    .line 571
    :pswitch_7
    const/16 v0, 0x48

    return v0

    .line 570
    :pswitch_8
    const/16 v0, 0x47

    return v0

    .line 569
    :pswitch_9
    const/16 v0, 0x4d

    return v0

    .line 568
    :pswitch_a
    const/16 v0, 0x4c

    return v0

    .line 567
    :pswitch_b
    const/16 v0, 0x4b

    return v0

    .line 566
    :pswitch_c
    const/16 v0, 0x51

    return v0

    .line 565
    :pswitch_d
    const/16 v0, 0x50

    return v0

    .line 564
    :pswitch_e
    const/16 v0, 0x4f

    return v0

    .line 563
    :pswitch_f
    const/16 v0, 0x52

    return v0

    .line 562
    :pswitch_10
    const/16 v0, 0xd2

    return v0

    .line 560
    :pswitch_11
    const/16 v0, 0xcf

    return v0

    :pswitch_12
    const/16 v0, 0xc7

    return v0

    .line 554
    :pswitch_13
    const/16 v0, 0xdc

    return v0

    :pswitch_14
    const/16 v0, 0xdb

    return v0

    .line 555
    :pswitch_15
    const/16 v0, 0x46

    return v0

    :pswitch_16
    const/16 v0, 0x3a

    return v0

    .line 551
    :pswitch_17
    const/16 v0, 0x9d

    return v0

    :pswitch_18
    const/16 v0, 0x1d

    return v0

    .line 550
    :pswitch_19
    const/16 v0, 0xd3

    return v0

    :pswitch_1a
    const/4 v0, 0x1

    return v0

    .line 561
    :pswitch_1b
    const/16 v0, 0xd1

    return v0

    :pswitch_1c
    const/16 v0, 0xc9

    return v0

    .line 557
    :pswitch_1d
    return v0

    .line 556
    :pswitch_1e
    return v3

    .line 547
    :pswitch_1f
    const/16 v0, 0x35

    return v0

    .line 545
    :pswitch_20
    const/16 v0, 0x28

    return v0

    .line 544
    :pswitch_21
    const/16 v0, 0x27

    return v0

    .line 543
    :pswitch_22
    const/16 v0, 0x2b

    return v0

    .line 542
    :pswitch_23
    const/16 v0, 0x1b

    return v0

    .line 541
    :pswitch_24
    const/16 v0, 0x1a

    return v0

    .line 540
    :pswitch_25
    return v0

    :pswitch_26
    const/16 v0, 0xc

    return v0

    .line 545
    :pswitch_27
    const/16 v0, 0x29

    return v0

    .line 549
    :pswitch_28
    const/16 v0, 0xe

    return v0

    .line 548
    :pswitch_29
    const/16 v0, 0x1c

    return v0

    .line 547
    :pswitch_2a
    const/16 v0, 0x39

    return v0

    .line 549
    :pswitch_2b
    const/16 v0, 0xf

    return v0

    .line 553
    :pswitch_2c
    const/16 v0, 0x36

    return v0

    :pswitch_2d
    const/16 v0, 0x2a

    return v0

    .line 552
    :pswitch_2e
    const/16 v0, 0xb8

    return v0

    :pswitch_2f
    const/16 v0, 0x38

    return v0

    .line 546
    :pswitch_30
    const/16 v0, 0x34

    return v0

    :pswitch_31
    const/16 v0, 0x33

    return v0

    .line 534
    :pswitch_32
    const/16 v0, 0x2c

    return v0

    :pswitch_33
    const/16 v0, 0x15

    return v0

    .line 533
    :pswitch_34
    const/16 v0, 0x2d

    return v0

    :pswitch_35
    const/16 v0, 0x11

    return v0

    .line 532
    :pswitch_36
    const/16 v0, 0x2f

    return v0

    :pswitch_37
    const/16 v0, 0x16

    return v0

    .line 531
    :pswitch_38
    const/16 v0, 0x14

    return v0

    :pswitch_39
    const/16 v0, 0x1f

    return v0

    .line 530
    :pswitch_3a
    const/16 v0, 0x13

    return v0

    :pswitch_3b
    const/16 v0, 0x10

    return v0

    .line 529
    :pswitch_3c
    const/16 v0, 0x19

    return v0

    :pswitch_3d
    const/16 v0, 0x18

    return v0

    .line 528
    :pswitch_3e
    const/16 v0, 0x31

    return v0

    :pswitch_3f
    const/16 v0, 0x32

    return v0

    .line 527
    :pswitch_40
    const/16 v0, 0x26

    return v0

    :pswitch_41
    const/16 v0, 0x25

    return v0

    .line 526
    :pswitch_42
    const/16 v0, 0x24

    return v0

    :pswitch_43
    const/16 v0, 0x17

    return v0

    .line 525
    :pswitch_44
    const/16 v0, 0x23

    return v0

    :pswitch_45
    const/16 v0, 0x22

    return v0

    .line 524
    :pswitch_46
    const/16 v0, 0x21

    return v0

    :pswitch_47
    const/16 v0, 0x12

    return v0

    .line 523
    :pswitch_48
    const/16 v0, 0x20

    return v0

    :pswitch_49
    const/16 v0, 0x2e

    return v0

    .line 522
    :pswitch_4a
    const/16 v0, 0x30

    return v0

    :pswitch_4b
    const/16 v0, 0x1e

    return v0

    .line 559
    :pswitch_4c
    const/16 v0, 0xcd

    return v0

    :pswitch_4d
    const/16 v0, 0xcb

    return v0

    .line 558
    :pswitch_4e
    const/16 v0, 0xd0

    return v0

    :pswitch_4f
    const/16 v0, 0xc8

    return v0

    .line 556
    :pswitch_50
    return v2

    .line 557
    :pswitch_51
    return v1

    .line 539
    :pswitch_52
    const/16 v0, 0xa

    return v0

    .line 538
    :pswitch_53
    return v1

    :pswitch_54
    const/16 v0, 0x8

    return v0

    .line 537
    :pswitch_55
    const/4 v0, 0x7

    return v0

    :pswitch_56
    const/4 v0, 0x6

    return v0

    .line 536
    :pswitch_57
    const/4 v0, 0x5

    return v0

    :pswitch_58
    return v2

    .line 535
    :pswitch_59
    return v3

    :pswitch_5a
    const/4 v0, 0x2

    return v0

    .line 539
    :pswitch_5b
    const/16 v0, 0xb

    return v0

    .line 582
    :cond_0
    const/16 v0, 0x8d

    if-ne p1, v0, :cond_1

    const/16 v0, 0x57

    return v0

    .line 583
    :cond_1
    const/16 v0, 0x8e

    if-ne p1, v0, :cond_2

    const/16 v0, 0x58

    return v0

    .line 584
    :cond_2
    const/4 v0, 0x0

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x7
        :pswitch_5b
        :pswitch_5a
        :pswitch_59
        :pswitch_58
        :pswitch_57
        :pswitch_56
        :pswitch_55
        :pswitch_54
        :pswitch_53
        :pswitch_52
        :pswitch_51
        :pswitch_50
        :pswitch_4f
        :pswitch_4e
        :pswitch_4d
        :pswitch_4c
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_4b
        :pswitch_4a
        :pswitch_49
        :pswitch_48
        :pswitch_47
        :pswitch_46
        :pswitch_45
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_1d
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_1c
        :pswitch_1b
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_29
    .end packed-switch
.end method

.method private readData()V
    .locals 3

    .line 2097
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displaySession:Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayConnectionInProgress:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2100
    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 2101
    const-string v1, "address"

    const-string v2, "unix:path=/data/user/0/com.luo.atlasvm.qemudbus/cache/qemu-session-bus.sock"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 2102
    .local v0, "address":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2103
    const-string v1, "\u9519\u8bef\uff1a\u8fde\u63a5\u5730\u5740\u4e3a\u7a7a\uff0c\u8bf7\u8fd4\u56de\u9996\u9875\u6253\u5f00\u8fde\u63a5\u8bbe\u7f6e"

    invoke-direct {p0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->appendDisplayLog(Ljava/lang/String;)V

    .line 2104
    return-void

    .line 2106
    :cond_1
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayConnectionInProgress:Z

    .line 2107
    const-string v1, "\u6b63\u5728\u8fde\u63a5 QEMU D-Bus"

    invoke-direct {p0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->appendDisplayLog(Ljava/lang/String;)V

    .line 2108
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/luo/atlasvm/qemudbus/MainActivity$13;

    invoke-direct {v2, p0, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity$13;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 2192
    return-void

    .line 2098
    .end local v0    # "address":Ljava/lang/String;
    :cond_2
    :goto_0
    return-void
.end method

.method private readMemoryInfo()Ljava/lang/String;
    .locals 5

    .line 202
    nop

    .line 203
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 204
    .local v0, "activityManager":Landroid/app/ActivityManager;
    if-nez v0, :cond_0

    .line 205
    const-string v1, "\u65e0\u6cd5\u8bfb\u53d6\u5185\u5b58\u4fe1\u606f"

    return-object v1

    .line 207
    :cond_0
    new-instance v1, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v1}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 208
    .local v1, "info":Landroid/app/ActivityManager$MemoryInfo;
    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 209
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v3, v1, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    invoke-direct {p0, v3, v4}, Lcom/luo/atlasvm/qemudbus/MainActivity;->formatGib(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u603b\u91cf \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, v1, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    invoke-direct {p0, v3, v4}, Lcom/luo/atlasvm/qemudbus/MainActivity;->formatGib(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u53ef\u7528"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method private readProcessorInfo()Ljava/lang/String;
    .locals 6

    .line 182
    const-string v0, ""

    .line 183
    .local v0, "manufacturer":Ljava/lang/String;
    const-string v1, ""

    .line 184
    .local v1, "model":Ljava/lang/String;
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1f

    if-lt v2, v3, :cond_0

    .line 185
    sget-object v0, Landroid/os/Build;->SOC_MANUFACTURER:Ljava/lang/String;

    .line 186
    sget-object v1, Landroid/os/Build;->SOC_MODEL:Ljava/lang/String;

    .line 188
    :cond_0
    const-string v2, "unknown"

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 189
    :cond_1
    sget-object v1, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    .line 191
    :cond_2
    if-nez v1, :cond_3

    const-string v3, "\u672a\u77e5\u5904\u7406\u5668"

    goto :goto_0

    :cond_3
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 192
    .local v3, "processor":Ljava/lang/String;
    :goto_0
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4

    .line 193
    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 194
    invoke-virtual {v3, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 195
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 196
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 198
    :cond_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " \u00b7 "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " \u6838"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method private readStorageInfo()Ljava/lang/String;
    .locals 4

    .line 214
    :try_start_0
    new-instance v0, Landroid/os/StatFs;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 215
    .local v0, "storage":Landroid/os/StatFs;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Landroid/os/StatFs;->getTotalBytes()J

    move-result-wide v2

    invoke-direct {p0, v2, v3}, Lcom/luo/atlasvm/qemudbus/MainActivity;->formatGib(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u603b\u91cf \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 216
    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v2

    invoke-direct {p0, v2, v3}, Lcom/luo/atlasvm/qemudbus/MainActivity;->formatGib(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u53ef\u7528"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 215
    return-object v1

    .line 217
    .end local v0    # "storage":Landroid/os/StatFs;
    :catch_0
    move-exception v0

    .line 218
    .local v0, "error":Ljava/lang/Exception;
    const-string v1, "\u65e0\u6cd5\u8bfb\u53d6\u5b58\u50a8\u4fe1\u606f"

    return-object v1
.end method

.method private refreshBatteryOptimizationStatus()V
    .locals 3

    .line 2277
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    if-nez v0, :cond_0

    .line 2278
    return-void

    .line 2280
    :cond_0
    const-string v0, "power"

    invoke-virtual {p0, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 2281
    .local v0, "powerManager":Landroid/os/PowerManager;
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    if-eqz v0, :cond_1

    .line 2282
    invoke-virtual {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 2281
    :goto_0
    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setBatteryOptimizationIgnored(Z)V

    .line 2283
    return-void
.end method

.method private refreshExistingImageDetails(Ljava/lang/String;)V
    .locals 3
    .param p1, "path"    # Ljava/lang/String;

    .line 1357
    :try_start_0
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-static {p1}, Lcom/luo/atlasvm/qemudbus/VmImageImporter;->getFormatLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setImageFormat(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1360
    goto :goto_0

    .line 1358
    :catch_0
    move-exception v0

    .line 1359
    .local v0, "error":Ljava/io/IOException;
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v2, ""

    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setImageFormat(Ljava/lang/String;)V

    .line 1361
    .end local v0    # "error":Ljava/io/IOException;
    :goto_0
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupBusy(Z)V

    .line 1362
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1}, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda9;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1386
    return-void
.end method

.method private refreshHomePreviewSession(Ljava/lang/String;)V
    .locals 3
    .param p1, "status"    # Ljava/lang/String;

    .line 1813
    if-eqz p1, :cond_0

    const-string v0, "\u865a\u62df\u673a\uff1a\u8fd0\u884c\u4e2d"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1814
    .local v0, "running":Z
    :goto_0
    if-eqz v0, :cond_1

    .line 1815
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->scheduleVmStatusMonitor()V

    goto :goto_1

    .line 1817
    :cond_1
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->previewHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->vmStatusMonitor:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1819
    :goto_1
    iget v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pageMode:I

    if-eqz v1, :cond_3

    .line 1820
    if-nez v0, :cond_2

    .line 1821
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->closeDisplaySession()V

    .line 1823
    :cond_2
    return-void

    .line 1825
    :cond_3
    if-eqz v0, :cond_5

    .line 1826
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->previewHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->homePreviewRefresh:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1827
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->previewHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->homePreviewRefresh:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1828
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displaySession:Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;

    if-nez v1, :cond_4

    iget-boolean v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayConnectionInProgress:Z

    if-nez v1, :cond_4

    .line 1829
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->readData()V

    .line 1831
    :cond_4
    return-void

    .line 1833
    :cond_5
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->closeDisplaySession()V

    .line 1834
    return-void
.end method

.method private refreshHomeStatus()V
    .locals 3

    .line 1703
    iget-boolean v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->homeBusy:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->homeStatusCheckInProgress:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1706
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->homeStatusCheckInProgress:Z

    .line 1707
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->setHomeActionsEnabled(Z)V

    .line 1708
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v1, "\u6b63\u5728\u68c0\u67e5\u8fd0\u884c\u73af\u5883\u3001\u865a\u62df\u673a\u548c\u78c1\u76d8\u955c\u50cf\u2026"

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setHomeStatus(Ljava/lang/String;)V

    .line 1709
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getSetupImagePath()Ljava/lang/String;

    move-result-object v0

    .line 1710
    .local v0, "imagePath":Ljava/lang/String;
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/luo/atlasvm/qemudbus/MainActivity$5;

    invoke-direct {v2, p0, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity$5;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1740
    return-void

    .line 1704
    .end local v0    # "imagePath":Ljava/lang/String;
    :cond_1
    :goto_0
    return-void
.end method

.method private refreshModifierButtons()V
    .locals 2

    .line 294
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    if-eqz v0, :cond_0

    .line 295
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    iget-boolean v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->ctrlLatched:Z

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setCtrlLatched(Z)V

    .line 296
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    iget-boolean v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->altLatched:Z

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setAltLatched(Z)V

    .line 297
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    iget-boolean v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->shiftLatched:Z

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setShiftLatched(Z)V

    .line 299
    :cond_0
    return-void
.end method

.method private releaseLatchedModifiers()V
    .locals 1

    .line 328
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->clearModifierLatches()V

    .line 329
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->heldKeycodes:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 330
    return-void

    .line 332
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 333
    .local v0, "keys":Ljava/util/List;, "Ljava/util/List<Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;>;"
    invoke-direct {p0, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->appendHeldKeyReleases(Ljava/util/List;)V

    .line 334
    invoke-direct {p0, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->enqueueKeyStrokes(Ljava/util/List;)V

    .line 335
    return-void
.end method

.method private releaseModifiers(Ljava/util/List;Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 392
    .local p1, "keys":Ljava/util/List;, "Ljava/util/List<Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;>;"
    .local p2, "modifiers":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_0
    if-ltz v0, :cond_0

    .line 393
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 394
    .local v1, "keycode":I
    const/4 v2, 0x0

    invoke-direct {p0, p1, v1, v2}, Lcom/luo/atlasvm/qemudbus/MainActivity;->addStroke(Ljava/util/List;IZ)V

    .line 395
    iget-object v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->heldKeycodes:Ljava/util/Set;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 392
    .end local v1    # "keycode":I
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 397
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method private reportVmGameState(Ljava/lang/String;)V
    .locals 6
    .param p1, "qemuStatus"    # Ljava/lang/String;

    .line 2076
    const-string v0, "AtlasVM"

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_4

    if-eqz p1, :cond_4

    .line 2077
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_3

    .line 2080
    :cond_0
    const-class v1, Landroid/app/GameManager;

    invoke-virtual {p0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/GameManager;

    .line 2081
    .local v1, "gameManager":Landroid/app/GameManager;
    if-nez v1, :cond_1

    .line 2082
    return-void

    .line 2084
    :cond_1
    const-string v2, "\u865a\u62df\u673a\uff1a\u8fd0\u884c\u4e2d"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    .line 2085
    .local v2, "qemuRunning":Z
    if-eqz v2, :cond_2

    .line 2086
    const/4 v3, 0x2

    goto :goto_0

    :cond_2
    const/4 v3, 0x1

    .line 2088
    .local v3, "gameState":I
    :goto_0
    :try_start_0
    new-instance v4, Landroid/app/GameState;

    const/4 v5, 0x0

    invoke-direct {v4, v5, v3}, Landroid/app/GameState;-><init>(ZI)V

    invoke-virtual {v1, v4}, Landroid/app/GameManager;->setGameState(Landroid/app/GameState;)V

    .line 2089
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u5df2\u5411 Android \u4e0a\u62a5\u865a\u62df\u673a\u6e38\u620f\u72b6\u6001\uff1a"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 2090
    if-eqz v2, :cond_3

    const-string v5, "\u8fd0\u884c\u4e2d"

    goto :goto_1

    :cond_3
    const-string v5, "\u5df2\u505c\u6b62"

    :goto_1
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2089
    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2093
    goto :goto_2

    .line 2091
    :catch_0
    move-exception v4

    .line 2092
    .local v4, "error":Ljava/lang/RuntimeException;
    const-string v5, "\u4e0a\u62a5 Android \u6e38\u620f\u72b6\u6001\u5931\u8d25"

    invoke-static {v0, v5, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2094
    .end local v4    # "error":Ljava/lang/RuntimeException;
    :goto_2
    return-void

    .line 2078
    .end local v1    # "gameManager":Landroid/app/GameManager;
    .end local v2    # "qemuRunning":Z
    .end local v3    # "gameState":I
    :cond_4
    :goto_3
    return-void
.end method

.method private requestRootCheck()V
    .locals 3

    .line 1389
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getSetupBusy()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1390
    return-void

    .line 1392
    :cond_0
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupBusy(Z)V

    .line 1393
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setRootReady(Z)V

    .line 1394
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setRootCheckAttempted(Z)V

    .line 1395
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v1, "\u6b63\u5728\u8bc6\u522b\u7ba1\u7406\u5668\u2026"

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setRootManager(Ljava/lang/String;)V

    .line 1396
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v1, "\u6b63\u5728\u7b49\u5f85 root \u6388\u6743\u2026"

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setRootStatus(Ljava/lang/String;)V

    .line 1397
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupMessage(Ljava/lang/String;)V

    .line 1398
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0}, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda14;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1419
    return-void
.end method

.method private restartVirtualMachine()V
    .locals 4

    .line 1979
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->closeDisplaySession()V

    .line 1980
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getSetupImagePath()Ljava/lang/String;

    move-result-object v0

    .line 1981
    .local v0, "imagePath":Ljava/lang/String;
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getStartupArgs()Ljava/lang/String;

    move-result-object v1

    .line 1982
    .local v1, "startupArgs":Ljava/lang/String;
    new-instance v2, Lcom/luo/atlasvm/qemudbus/MainActivity$10;

    invoke-direct {v2, p0, v0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity$10;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "\u6b63\u5728\u91cd\u542f\u865a\u62df\u673a\u2026"

    invoke-direct {p0, v3, v2}, Lcom/luo/atlasvm/qemudbus/MainActivity;->runHomeAction(Ljava/lang/String;Lcom/luo/atlasvm/qemudbus/MainActivity$HomeAction;)V

    .line 1998
    return-void
.end method

.method private runHomeAction(Ljava/lang/String;Lcom/luo/atlasvm/qemudbus/MainActivity$HomeAction;)V
    .locals 3
    .param p1, "busyText"    # Ljava/lang/String;
    .param p2, "action"    # Lcom/luo/atlasvm/qemudbus/MainActivity$HomeAction;

    .line 2015
    iget-boolean v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->homeBusy:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->homeStatusCheckInProgress:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2018
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->homeBusy:Z

    .line 2019
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->setHomeActionsEnabled(Z)V

    .line 2020
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0, p1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setHomeStatus(Ljava/lang/String;)V

    .line 2021
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getSetupImagePath()Ljava/lang/String;

    move-result-object v0

    .line 2022
    .local v0, "imagePath":Ljava/lang/String;
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/luo/atlasvm/qemudbus/MainActivity$12;

    invoke-direct {v2, p0, p2, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity$12;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;Lcom/luo/atlasvm/qemudbus/MainActivity$HomeAction;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 2067
    return-void

    .line 2016
    .end local v0    # "imagePath":Ljava/lang/String;
    :cond_1
    :goto_0
    return-void
.end method

.method private saveConnectionSettings(Ljava/lang/String;)V
    .locals 4
    .param p1, "value"    # Ljava/lang/String;

    .line 1575
    const-string v0, ""

    if-nez p1, :cond_0

    move-object v1, v0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 1576
    .local v1, "address":Ljava/lang/String;
    :goto_0
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    .line 1580
    iget-object v3, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    .line 1576
    if-eqz v2, :cond_1

    .line 1577
    const-string v0, "\u8bf7\u8f93\u5165 D-Bus \u5730\u5740"

    invoke-virtual {v3, v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSettingsError(Ljava/lang/String;)V

    .line 1578
    return-void

    .line 1580
    :cond_1
    invoke-virtual {v3, v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSettingsError(Ljava/lang/String;)V

    .line 1581
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "address"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1582
    iget-object v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v2, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setAddress(Ljava/lang/String;)V

    .line 1583
    iget-object v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v2, v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSettingsSection(I)V

    .line 1584
    return-void
.end method

.method private scheduleMouseMotionWorker()V
    .locals 3

    .line 631
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->mouseMotionWorkerScheduled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    .line 632
    return-void

    .line 634
    :cond_0
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda12;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 655
    return-void
.end method

.method private scheduleVmStatusMonitor()V
    .locals 4

    .line 1803
    iget-boolean v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->activityResumed:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    .line 1804
    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getHomeStatus()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u865a\u62df\u673a\uff1a\u8fd0\u884c\u4e2d"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1808
    :cond_0
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->previewHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->vmStatusMonitor:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1809
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->previewHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->vmStatusMonitor:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1388

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1810
    return-void

    .line 1805
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->previewHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->vmStatusMonitor:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1806
    return-void
.end method

.method private sendCtrlAltDelete()V
    .locals 4

    .line 302
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 303
    .local v0, "keys":Ljava/util/List;, "Ljava/util/List<Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 304
    .local v1, "pressedHere":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    const/16 v2, 0x1d

    invoke-direct {p0, v0, v1, v2}, Lcom/luo/atlasvm/qemudbus/MainActivity;->pressModifierIfNeeded(Ljava/util/List;Ljava/util/List;I)V

    .line 305
    const/16 v2, 0x38

    invoke-direct {p0, v0, v1, v2}, Lcom/luo/atlasvm/qemudbus/MainActivity;->pressModifierIfNeeded(Ljava/util/List;Ljava/util/List;I)V

    .line 306
    const/4 v2, 0x1

    const/16 v3, 0xd3

    invoke-direct {p0, v0, v3, v2}, Lcom/luo/atlasvm/qemudbus/MainActivity;->addStroke(Ljava/util/List;IZ)V

    .line 307
    const/4 v2, 0x0

    invoke-direct {p0, v0, v3, v2}, Lcom/luo/atlasvm/qemudbus/MainActivity;->addStroke(Ljava/util/List;IZ)V

    .line 308
    invoke-direct {p0, v0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->releaseModifiers(Ljava/util/List;Ljava/util/List;)V

    .line 309
    iget-object v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->heldKeycodes:Ljava/util/Set;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 310
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->clearModifierLatches()V

    .line 311
    const-string v2, "Ctrl + Alt + Del"

    invoke-direct {p0, v0, v2}, Lcom/luo/atlasvm/qemudbus/MainActivity;->enqueueKeyStrokes(Ljava/util/List;Ljava/lang/String;)V

    .line 312
    return-void
.end method

.method private sendTap(I)V
    .locals 4
    .param p1, "keycode"    # I

    .line 315
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 316
    .local v0, "keys":Ljava/util/List;, "Ljava/util/List<Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;>;"
    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->takeLatchedModifiers(Ljava/util/List;I)Ljava/util/List;

    move-result-object v2

    .line 317
    .local v2, "pressedHere":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    const/4 v3, 0x1

    invoke-direct {p0, v0, p1, v3}, Lcom/luo/atlasvm/qemudbus/MainActivity;->addStroke(Ljava/util/List;IZ)V

    .line 318
    invoke-direct {p0, v0, p1, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->addStroke(Ljava/util/List;IZ)V

    .line 319
    invoke-direct {p0, v0, v2}, Lcom/luo/atlasvm/qemudbus/MainActivity;->releaseModifiers(Ljava/util/List;Ljava/util/List;)V

    .line 320
    invoke-direct {p0, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->enqueueKeyStrokes(Ljava/util/List;)V

    .line 321
    return-void
.end method

.method private sendTextToGuest(Ljava/lang/String;)V
    .locals 6
    .param p1, "text"    # Ljava/lang/String;

    if-eqz p1, :cond_return

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_loop_init

    return-void

    :cond_loop_init
    const/4 v0, 0x0

    const/4 v1, 0x0

    :loop
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_done

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lcom/luo/atlasvm/qemudbus/MaliInputHelper;->charToKey(I)I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_supported

    add-int/lit8 v0, v0, 0x1

    goto :next

    :cond_supported
    const/high16 v3, 0x10000

    and-int v4, v2, v3

    if-eqz v4, :no_shift

    const/4 v4, 0x1

    iput-boolean v4, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->shiftLatched:Z

    :no_shift
    const v3, 0xffff

    and-int v3, v2, v3

    invoke-direct {p0, v3}, Lcom/luo/atlasvm/qemudbus/MainActivity;->sendTap(I)V

    :next
    add-int/lit8 v1, v1, 0x1

    goto :loop

    :cond_done
    if-lez v0, :cond_return

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "有 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " 个字符无法通过键盘发送（中文等非 ASCII 字符请在 guest 内启用输入法）；已跳过"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/luo/atlasvm/qemudbus/MainActivity;->appendDisplayLog(Ljava/lang/String;)V

    :cond_return
    return-void
.end method

.method private setHomeActionsEnabled(Z)V
    .locals 1
    .param p1, "enabled"    # Z

    .line 2070
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    if-eqz v0, :cond_0

    .line 2071
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0, p1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setHomeActionsEnabled(Z)V

    .line 2073
    :cond_0
    return-void
.end method

.method private showFrame(Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplayFrame;)V
    .locals 9
    .param p1, "frame"    # Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplayFrame;

    .line 2195
    iget v0, p1, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplayFrame;->width:I

    if-lez v0, :cond_6

    iget v0, p1, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplayFrame;->height:I

    if-gtz v0, :cond_0

    goto/16 :goto_0

    .line 2210
    :cond_0
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayedBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayedBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iget v1, p1, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplayFrame;->width:I

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayedBitmap:Landroid/graphics/Bitmap;

    .line 2211
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    iget v1, p1, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplayFrame;->height:I

    if-eq v0, v1, :cond_2

    .line 2212
    :cond_1
    iget v0, p1, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplayFrame;->width:I

    iget v1, p1, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplayFrame;->height:I

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayedBitmap:Landroid/graphics/Bitmap;

    .line 2215
    :cond_2
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayedBitmap:Landroid/graphics/Bitmap;

    iget-object v2, p1, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplayFrame;->pixels:[I

    iget v4, p1, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplayFrame;->regionWidth:I

    iget v5, p1, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplayFrame;->x:I

    iget v6, p1, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplayFrame;->y:I

    iget v7, p1, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplayFrame;->regionWidth:I

    iget v8, p1, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplayFrame;->regionHeight:I

    const/4 v3, 0x0

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 2217
    iget v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pageMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    .line 2218
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayView:Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

    iget-object v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayedBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v2}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 2219
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayView:Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

    iget v2, p1, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplayFrame;->width:I

    iget v3, p1, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplayFrame;->height:I

    invoke-virtual {v0, v2, v3}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;->setGuestFrameSize(II)V

    .line 2221
    :cond_3
    iget v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pageMode:I

    if-ne v0, v1, :cond_5

    iget v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->loggedFrameWidth:I

    iget v1, p1, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplayFrame;->width:I

    if-ne v0, v1, :cond_4

    iget v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->loggedFrameHeight:I

    iget v1, p1, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplayFrame;->height:I

    if-eq v0, v1, :cond_5

    .line 2223
    :cond_4
    iget v0, p1, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplayFrame;->width:I

    iput v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->loggedFrameWidth:I

    .line 2224
    iget v0, p1, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplayFrame;->height:I

    iput v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->loggedFrameHeight:I

    .line 2225
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u753b\u9762\u5df2\u66f4\u65b0\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplayFrame;->width:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00d7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplayFrame;->height:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->appendDisplayLog(Ljava/lang/String;)V

    .line 2227
    :cond_5
    return-void

    .line 2196
    :cond_6
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayedBitmap:Landroid/graphics/Bitmap;

    .line 2197
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayView:Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

    invoke-virtual {v1, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 2198
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayView:Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;->setGuestFrameSize(II)V

    .line 2199
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayView:Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

    invoke-virtual {v1}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;->clearGuestCursor()V

    .line 2200
    iget v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pageMode:I

    if-nez v1, :cond_7

    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    if-eqz v1, :cond_7

    .line 2201
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v1, v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setHomePreviewBitmap(Landroid/graphics/Bitmap;)V

    .line 2203
    :cond_7
    iget v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->loggedFrameWidth:I

    if-nez v0, :cond_8

    iget v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->loggedFrameHeight:I

    if-eqz v0, :cond_9

    .line 2204
    :cond_8
    iput v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->loggedFrameWidth:I

    .line 2205
    iput v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->loggedFrameHeight:I

    .line 2206
    const-string v0, "QEMU \u663e\u793a\u5668\u5173\u95ed"

    invoke-direct {p0, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->appendDisplayLog(Ljava/lang/String;)V

    .line 2208
    :cond_9
    return-void
.end method

.method private showHomePage()V
    .locals 6

    .line 1617
    iget v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pageMode:I

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 1618
    .local v0, "wasShowingDisplay":Z
    :goto_0
    iput v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pageMode:I

    .line 1619
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->updateKeepScreenOnFlag()V

    .line 1620
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setPageMode(I)V

    .line 1621
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->showSystemBars()V

    .line 1622
    if-eqz v0, :cond_3

    .line 1623
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displaySession:Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;

    .line 1624
    .local v1, "session":Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;
    iget-object v3, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayMouseTouchListener:Lcom/luo/atlasvm/qemudbus/MainActivity$DisplayMouseTouchListener;

    if-eqz v3, :cond_1

    .line 1625
    iget-object v3, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayMouseTouchListener:Lcom/luo/atlasvm/qemudbus/MainActivity$DisplayMouseTouchListener;

    invoke-virtual {v3, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity$DisplayMouseTouchListener;->releaseHeldButton(Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;)V

    .line 1627
    :cond_1
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1628
    .local v3, "releases":Ljava/util/List;, "Ljava/util/List<Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;>;"
    invoke-direct {p0, v3}, Lcom/luo/atlasvm/qemudbus/MainActivity;->appendHeldKeyReleases(Ljava/util/List;)V

    .line 1629
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->clearModifierLatches()V

    .line 1630
    iget-object v4, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v4, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setControlPanelVisible(Z)V

    .line 1631
    if-eqz v1, :cond_2

    .line 1632
    iget-object v4, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v5, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda19;

    invoke-direct {v5, v3, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda19;-><init>(Ljava/util/List;Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;)V

    invoke-interface {v4, v5}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1642
    :cond_2
    nop

    .line 1643
    const-string v4, "input_method"

    invoke-virtual {p0, v4}, Lcom/luo/atlasvm/qemudbus/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/inputmethod/InputMethodManager;

    .line 1644
    .local v4, "inputMethodManager":Landroid/view/inputmethod/InputMethodManager;
    if-eqz v4, :cond_3

    .line 1645
    iget-object v5, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayView:Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

    .line 1646
    invoke-virtual {v5}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;->getWindowToken()Landroid/os/IBinder;

    move-result-object v5

    .line 1645
    invoke-virtual {v4, v5, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 1649
    .end local v1    # "session":Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;
    .end local v3    # "releases":Ljava/util/List;, "Ljava/util/List<Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;>;"
    .end local v4    # "inputMethodManager":Landroid/view/inputmethod/InputMethodManager;
    :cond_3
    invoke-static {p0}, Lcom/luo/atlasvm/qemudbus/MaliExtras;->hideOverlay(Landroid/app/Activity;)V

    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->refreshHomeStatus()V

    .line 1650
    return-void
.end method

.method private showSoftKeyboard()V
    .locals 2

    .line 266
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayView:Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;->requestFocus()Z

    .line 267
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayView:Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

    new-instance v1, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda2;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;)V

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;->post(Ljava/lang/Runnable;)Z

    .line 275
    const-string v0, "\u5df2\u6253\u5f00 Android \u952e\u76d8\uff0c\u53ef\u5411\u865a\u62df\u673a\u53d1\u9001\u6309\u952e"

    invoke-direct {p0, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->appendDisplayLog(Ljava/lang/String;)V

    .line 276
    return-void
.end method

.method private showSystemBars()V
    .locals 2

    .line 1665
    invoke-virtual {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x2010

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 1668
    return-void
.end method

.method private startVirtualMachine()V
    .locals 4

    .line 1957
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getSetupImagePath()Ljava/lang/String;

    move-result-object v0

    .line 1958
    .local v0, "imagePath":Ljava/lang/String;
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getStartupArgs()Ljava/lang/String;

    move-result-object v1

    .line 1959
    .local v1, "startupArgs":Ljava/lang/String;
    new-instance v2, Lcom/luo/atlasvm/qemudbus/MainActivity$9;

    invoke-direct {v2, p0, v0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity$9;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "\u6b63\u5728\u51c6\u5907\u542f\u52a8\u865a\u62df\u673a\u2026"

    invoke-direct {p0, v3, v2}, Lcom/luo/atlasvm/qemudbus/MainActivity;->runHomeAction(Ljava/lang/String;Lcom/luo/atlasvm/qemudbus/MainActivity$HomeAction;)V

    .line 1976
    return-void
.end method

.method private stopHomePreviewRefresh()V
    .locals 2

    .line 1837
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->previewHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->homePreviewRefresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1838
    return-void
.end method

.method private stopVirtualMachine()V
    .locals 2

    .line 2001
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->closeDisplaySession()V

    .line 2002
    new-instance v0, Lcom/luo/atlasvm/qemudbus/MainActivity$11;

    invoke-direct {v0, p0}, Lcom/luo/atlasvm/qemudbus/MainActivity$11;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;)V

    const-string v1, "\u6b63\u5728\u505c\u6b62\u865a\u62df\u673a\u2026"

    invoke-direct {p0, v1, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->runHomeAction(Ljava/lang/String;Lcom/luo/atlasvm/qemudbus/MainActivity$HomeAction;)V

    .line 2008
    return-void
.end method

.method private takeLatchedModifiers(Ljava/util/List;I)Ljava/util/List;
    .locals 4
    .param p2, "eventMetaState"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;",
            ">;I)",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 361
    .local p1, "keys":Ljava/util/List;, "Ljava/util/List<Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 362
    .local v0, "requested":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    iget-boolean v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->ctrlLatched:Z

    if-nez v1, :cond_0

    and-int/lit16 v1, p2, 0x1000

    if-eqz v1, :cond_1

    .line 363
    :cond_0
    const/16 v1, 0x1d

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 365
    :cond_1
    iget-boolean v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->altLatched:Z

    if-nez v1, :cond_2

    and-int/lit8 v1, p2, 0x2

    if-eqz v1, :cond_3

    .line 366
    :cond_2
    const/16 v1, 0x38

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 368
    :cond_3
    iget-boolean v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->shiftLatched:Z

    if-nez v1, :cond_4

    and-int/lit8 v1, p2, 0x1

    if-eqz v1, :cond_5

    .line 369
    :cond_4
    const/16 v1, 0x2a

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 371
    :cond_5
    const/high16 v1, 0x10000

    and-int/2addr v1, p2

    if-eqz v1, :cond_6

    .line 372
    const/16 v1, 0xdb

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 374
    :cond_6
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->clearModifierLatches()V

    .line 376
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 377
    .local v1, "pressedHere":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 378
    .local v3, "keycode":I
    invoke-direct {p0, p1, v1, v3}, Lcom/luo/atlasvm/qemudbus/MainActivity;->pressModifierIfNeeded(Ljava/util/List;Ljava/util/List;I)V

    .line 379
    .end local v3    # "keycode":I
    goto :goto_0

    .line 380
    :cond_7
    return-object v1
.end method

.method private toggleAlt()V
    .locals 1

    .line 284
    iget-boolean v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->altLatched:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->altLatched:Z

    .line 285
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->refreshModifierButtons()V

    .line 286
    return-void
.end method

.method private toggleControlPanel()V
    .locals 2

    .line 257
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getControlPanelVisible()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 258
    .local v0, "show":Z
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v1, v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setControlPanelVisible(Z)V

    .line 259
    if-nez v0, :cond_0

    .line 260
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->releaseLatchedModifiers()V

    .line 261
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayView:Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

    invoke-virtual {v1}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;->requestFocus()Z

    .line 263
    :cond_0
    return-void
.end method

.method private toggleCtrl()V
    .locals 1

    .line 279
    iget-boolean v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->ctrlLatched:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->ctrlLatched:Z

    .line 280
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->refreshModifierButtons()V

    .line 281
    return-void
.end method

.method private toggleShift()V
    .locals 1

    .line 289
    iget-boolean v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->shiftLatched:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->shiftLatched:Z

    .line 290
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->refreshModifierButtons()V

    .line 291
    return-void
.end method

.method private updateHomePreviewBitmap()V
    .locals 5

    .line 1841
    iget v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pageMode:I

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayedBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1844
    :cond_0
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayedBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    const/16 v1, 0x280

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 1845
    .local v0, "previewWidth":I
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayedBitmap:Landroid/graphics/Bitmap;

    .line 1846
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    int-to-float v2, v0

    iget-object v3, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayedBitmap:Landroid/graphics/Bitmap;

    .line 1847
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    mul-float/2addr v1, v2

    .line 1846
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 1845
    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 1848
    .local v1, "previewHeight":I
    iget-object v3, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayedBitmap:Landroid/graphics/Bitmap;

    invoke-static {v3, v0, v1, v2}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 1850
    .local v2, "scaled":Landroid/graphics/Bitmap;
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 1851
    .local v3, "snapshot":Landroid/graphics/Bitmap;
    iget-object v4, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayedBitmap:Landroid/graphics/Bitmap;

    if-eq v2, v4, :cond_1

    .line 1852
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 1854
    :cond_1
    if-eqz v3, :cond_2

    .line 1855
    iget-object v4, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v4, v3}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setHomePreviewBitmap(Landroid/graphics/Bitmap;)V

    .line 1857
    :cond_2
    return-void

    .line 1842
    .end local v0    # "previewWidth":I
    .end local v1    # "previewHeight":I
    .end local v2    # "scaled":Landroid/graphics/Bitmap;
    .end local v3    # "snapshot":Landroid/graphics/Bitmap;
    :cond_3
    :goto_0
    return-void
.end method

.method private updateKeepScreenOnFlag()V
    .locals 4

    .line 1671
    invoke-virtual {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 1672
    .local v0, "window":Landroid/view/Window;
    iget v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pageMode:I

    const/4 v2, 0x2

    const/16 v3, 0x80

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    .line 1673
    invoke-virtual {v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getKeepScreenOnWhileConnected()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1674
    invoke-virtual {v0, v3}, Landroid/view/Window;->addFlags(I)V

    goto :goto_0

    .line 1676
    :cond_0
    invoke-virtual {v0, v3}, Landroid/view/Window;->clearFlags(I)V

    .line 1678
    :goto_0
    return-void
.end method


# virtual methods
.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2
    .param p1, "event"    # Landroid/view/KeyEvent;

    .line 2308
    iget v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pageMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    invoke-direct {p0, p1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->dispatchGuestKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2309
    const/4 v0, 0x1

    return v0

    .line 2311
    :cond_0
    invoke-super {p0, p1}, Landroidx/activity/ComponentActivity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    return v0
.end method

.method synthetic lambda$createDisplayView$1$com-luo-atlasvm-qemudbus-MainActivity(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 1
    .param p1, "target"    # Landroid/view/View;
    .param p2, "keyCode"    # I
    .param p3, "event"    # Landroid/view/KeyEvent;

    .line 250
    invoke-direct {p0, p3}, Lcom/luo/atlasvm/qemudbus/MainActivity;->dispatchGuestKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    return v0
.end method

.method synthetic lambda$enqueueKeyStrokes$3$com-luo-atlasvm-qemudbus-MainActivity(Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;Ljava/util/List;Ljava/lang/String;)V
    .locals 4
    .param p1, "session"    # Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;
    .param p2, "keys"    # Ljava/util/List;
    .param p3, "successMessage"    # Ljava/lang/String;

    .line 410
    if-nez p1, :cond_0

    .line 411
    const-string v0, "\u6309\u952e\u672a\u53d1\u9001\uff1aD-Bus \u63a7\u5236\u53f0\u5c1a\u672a\u8fde\u63a5"

    invoke-direct {p0, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->appendDisplayLog(Ljava/lang/String;)V

    .line 412
    return-void

    .line 415
    :cond_0
    :try_start_0
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;

    .line 416
    .local v1, "key":Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;
    iget v2, v1, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;->keycode:I

    iget-boolean v3, v1, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;->pressed:Z

    invoke-virtual {p1, v2, v3}, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;->sendKeycode(IZ)V

    .line 417
    .end local v1    # "key":Lcom/luo/atlasvm/qemudbus/MainActivity$KeyStroke;
    goto :goto_0

    .line 418
    :cond_1
    if-eqz p3, :cond_2

    .line 419
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u53d1\u9001 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->appendDisplayLog(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 423
    :cond_2
    goto :goto_1

    .line 421
    :catch_0
    move-exception v0

    .line 422
    .local v0, "error":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u53d1\u9001\u6309\u952e\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->appendDisplayLog(Ljava/lang/String;)V

    .line 424
    .end local v0    # "error":Ljava/lang/Exception;
    :goto_1
    return-void
.end method

.method synthetic lambda$enqueueMouseButton$7$com-luo-atlasvm-qemudbus-MainActivity(Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;IZ)V
    .locals 3
    .param p1, "session"    # Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;
    .param p2, "button"    # I
    .param p3, "pressed"    # Z

    .line 692
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displaySession:Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;

    if-eq v0, p1, :cond_0

    .line 693
    return-void

    .line 696
    :cond_0
    :try_start_0
    invoke-virtual {p1, p2, p3}, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;->setMouseButton(IZ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 700
    goto :goto_1

    .line 697
    :catch_0
    move-exception v0

    .line 698
    .local v0, "error":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u9f20\u6807\u6309\u94ae"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz p3, :cond_1

    const-string v2, "\u6309\u4e0b"

    goto :goto_0

    :cond_1
    const-string v2, "\u91ca\u653e"

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 699
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 698
    invoke-direct {p0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->appendDisplayLog(Ljava/lang/String;)V

    .line 701
    .end local v0    # "error":Ljava/lang/Exception;
    :goto_1
    return-void
.end method

.method synthetic lambda$enqueueMouseClick$6$com-luo-atlasvm-qemudbus-MainActivity(Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;III)V
    .locals 3
    .param p1, "session"    # Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;
    .param p2, "button"    # I
    .param p3, "x"    # I
    .param p4, "y"    # I

    .line 671
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displaySession:Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;

    if-eq v0, p1, :cond_0

    .line 672
    return-void

    .line 675
    :cond_0
    :try_start_0
    invoke-virtual {p1, p2, p3, p4}, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;->clickMouse(III)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 678
    goto :goto_0

    .line 676
    :catch_0
    move-exception v0

    .line 677
    .local v0, "error":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u9f20\u6807\u70b9\u51fb\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->appendDisplayLog(Ljava/lang/String;)V

    .line 679
    .end local v0    # "error":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method synthetic lambda$enqueueMouseDragStart$8$com-luo-atlasvm-qemudbus-MainActivity(Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;IIII)V
    .locals 5
    .param p1, "session"    # Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;
    .param p2, "x"    # I
    .param p3, "y"    # I
    .param p4, "dx"    # I
    .param p5, "dy"    # I

    .line 714
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displaySession:Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;

    if-eq v0, p1, :cond_0

    .line 715
    return-void

    .line 717
    :cond_0
    const/4 v0, 0x0

    .line 719
    .local v0, "pressed":Z
    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {p1, v2, v1}, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;->setMouseButton(IZ)V

    .line 720
    const/4 v0, 0x1

    .line 721
    invoke-virtual {p1, p2, p3, p4, p5}, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;->moveMouse(IIII)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 731
    goto :goto_1

    .line 722
    :catch_0
    move-exception v1

    .line 723
    .local v1, "error":Ljava/lang/Exception;
    if-eqz v0, :cond_1

    .line 725
    :try_start_1
    invoke-virtual {p1, v2, v2}, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;->setMouseButton(IZ)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 728
    goto :goto_0

    .line 726
    :catch_1
    move-exception v2

    .line 727
    .local v2, "releaseError":Ljava/lang/Exception;
    const-string v3, "AtlasVM"

    const-string v4, "\u53cc\u51fb\u62d6\u52a8\u65f6\u91ca\u653e\u9f20\u6807\u5de6\u952e\u5931\u8d25"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 730
    .end local v2    # "releaseError":Ljava/lang/Exception;
    :cond_1
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5f00\u59cb\u9f20\u6807\u62d6\u52a8\u5931\u8d25\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/luo/atlasvm/qemudbus/MainActivity;->appendDisplayLog(Ljava/lang/String;)V

    .line 732
    .end local v1    # "error":Ljava/lang/Exception;
    :goto_1
    return-void
.end method

.method synthetic lambda$onDetectVulkanRequested$25$com-luo-atlasvm-qemudbus-MainActivity(Ljava/lang/String;)V
    .locals 1
    .param p1, "result"    # Ljava/lang/String;

    .line 2451
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->vulkanDetectionInProgress:Z

    .line 2452
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0, p1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setVulkanDetectionStatus(Ljava/lang/String;)V

    .line 2453
    return-void
.end method

.method synthetic lambda$onDetectVulkanRequested$26$com-luo-atlasvm-qemudbus-MainActivity()V
    .locals 4

    .line 2442
    :try_start_0
    invoke-static {}, Lcom/luo/atlasvm/qemudbus/QemuEnvironment;->detectVulkan()Ljava/lang/String;

    move-result-object v0

    .line 2443
    .local v0, "output":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "vulkaninfo \u672a\u8fd4\u56de\u6458\u8981\u3002"
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_0
    move-object v1, v0

    .line 2448
    .end local v0    # "output":Ljava/lang/String;
    .local v1, "outputResult":Ljava/lang/String;
    :goto_0
    goto :goto_2

    .line 2444
    .end local v1    # "outputResult":Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 2445
    .local v0, "error":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    .line 2446
    .local v1, "message":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "VK \u68c0\u6d4b\u5931\u8d25\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 2447
    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_1
    move-object v3, v1

    :goto_1
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v1, v2

    .line 2449
    .end local v0    # "error":Ljava/lang/Exception;
    .local v1, "outputResult":Ljava/lang/String;
    :goto_2
    move-object v0, v1

    .line 2450
    .local v0, "result":Ljava/lang/String;
    new-instance v2, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda4;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Lcom/luo/atlasvm/qemudbus/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2454
    return-void
.end method

.method synthetic lambda$onImagePicked$15$com-luo-atlasvm-qemudbus-MainActivity(Ljava/lang/String;)V
    .locals 1
    .param p1, "message"    # Ljava/lang/String;

    .line 1469
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0, p1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupMessage(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onImagePicked$16$com-luo-atlasvm-qemudbus-MainActivity(Ljava/lang/String;)V
    .locals 1
    .param p1, "message"    # Ljava/lang/String;

    .line 1469
    new-instance v0, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda24;

    invoke-direct {v0, p0, p1}, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda24;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$onImagePicked$17$com-luo-atlasvm-qemudbus-MainActivity(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .param p1, "selectedPath"    # Ljava/lang/String;
    .param p2, "displayName"    # Ljava/lang/String;
    .param p3, "verifiedSize"    # Ljava/lang/String;
    .param p4, "selectedFormat"    # Ljava/lang/String;

    .line 1476
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupBusy(Z)V

    .line 1477
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0, p1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupImagePath(Ljava/lang/String;)V

    .line 1478
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0, p2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setImageDisplayName(Ljava/lang/String;)V

    .line 1479
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0, p3}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setImageSize(Ljava/lang/String;)V

    .line 1480
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0, p4}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setImageFormat(Ljava/lang/String;)V

    .line 1481
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setImageReady(Z)V

    .line 1482
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v1, "\u68c0\u6d4b\u901a\u8fc7"

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setImageValidationStatus(Ljava/lang/String;)V

    .line 1483
    iget v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pageMode:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    .line 1485
    :try_start_0
    invoke-static {p0}, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->load(Landroid/content/Context;)Lcom/luo/atlasvm/qemudbus/VmSetupConfig;

    move-result-object v0

    .line 1486
    .local v0, "current":Lcom/luo/atlasvm/qemudbus/VmSetupConfig;
    new-instance v1, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;

    iget-object v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getStartupArgs()Ljava/lang/String;

    move-result-object v2

    iget-boolean v3, v0, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->licenseAccepted:Z

    iget-boolean v4, v0, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->complete:Z

    invoke-direct {v1, p1, v2, v3, v4}, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;-><init>(Ljava/lang/String;Ljava/lang/String;ZZ)V

    .line 1488
    invoke-virtual {v1, p0}, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->save(Landroid/content/Context;)V

    .line 1489
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v2, "\u955c\u50cf\u5df2\u9a8c\u8bc1\u5e76\u4fdd\u5b58"

    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupMessage(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .end local v0    # "current":Lcom/luo/atlasvm/qemudbus/VmSetupConfig;
    goto :goto_0

    .line 1490
    :catch_0
    move-exception v0

    .line 1491
    .local v0, "saveError":Ljava/lang/Exception;
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u955c\u50cf\u9a8c\u8bc1\u901a\u8fc7\uff0c\u4f46\u4fdd\u5b58\u5931\u8d25\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1492
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1491
    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupMessage(Ljava/lang/String;)V

    .line 1493
    .end local v0    # "saveError":Ljava/lang/Exception;
    :goto_0
    goto :goto_1

    .line 1495
    :cond_0
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupMessage(Ljava/lang/String;)V

    .line 1497
    :goto_1
    return-void
.end method

.method synthetic lambda$onImagePicked$18$com-luo-atlasvm-qemudbus-MainActivity(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V
    .locals 3
    .param p1, "failedName"    # Ljava/lang/String;
    .param p2, "failedSize"    # Ljava/lang/String;
    .param p3, "failedFormat"    # Ljava/lang/String;
    .param p4, "error"    # Ljava/lang/Exception;

    .line 1503
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupBusy(Z)V

    .line 1504
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setImageReady(Z)V

    .line 1505
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0, p1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setImageDisplayName(Ljava/lang/String;)V

    .line 1506
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0, p2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setImageSize(Ljava/lang/String;)V

    .line 1507
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0, p3}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setImageFormat(Ljava/lang/String;)V

    .line 1508
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v1, "\u68c0\u6d4b\u672a\u901a\u8fc7"

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setImageValidationStatus(Ljava/lang/String;)V

    .line 1509
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u955c\u50cf\u9009\u62e9\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p4}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupMessage(Ljava/lang/String;)V

    .line 1510
    return-void
.end method

.method synthetic lambda$onImagePicked$19$com-luo-atlasvm-qemudbus-MainActivity(Landroid/net/Uri;)V
    .locals 12
    .param p1, "uri"    # Landroid/net/Uri;

    .line 1441
    invoke-static/range {p0 .. p1}, Lcom/luo/atlasvm/qemudbus/VmImageImporter;->getDisplayName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v2

    .line 1442
    .local v2, "displayName":Ljava/lang/String;
    invoke-static/range {p0 .. p1}, Lcom/luo/atlasvm/qemudbus/VmImageImporter;->getSizeText(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v6

    .line 1443
    .local v6, "sourceSize":Ljava/lang/String;
    invoke-static/range {p0 .. p1}, Lcom/luo/atlasvm/qemudbus/VmImageImporter;->resolveDirectPath(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v3

    .line 1444
    .local v3, "path":Ljava/lang/String;
    const-string v4, ""

    .line 1446
    .local v4, "formatLabel":Ljava/lang/String;
    move-object v5, v2

    .line 1447
    .local v5, "formatSource":Ljava/lang/String;
    if-eqz v3, :cond_0

    .line 1449
    :try_start_0
    invoke-static {v3}, Lcom/luo/atlasvm/qemudbus/VmImageImporter;->getQemuFormat(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1450
    move-object v5, v3

    .line 1453
    move-object v7, v5

    goto :goto_0

    .line 1498
    .end local v5    # "formatSource":Ljava/lang/String;
    :catch_0
    move-exception v0

    move-object v5, v0

    move-object v11, v2

    move-object v9, v3

    move-object v8, v4

    goto/16 :goto_3

    .line 1451
    .restart local v5    # "formatSource":Ljava/lang/String;
    :catch_1
    move-exception v0

    .line 1452
    .local v0, "unsupportedPath":Ljava/io/IOException;
    const/4 v3, 0x0

    move-object v7, v5

    goto :goto_0

    .line 1447
    .end local v0    # "unsupportedPath":Ljava/io/IOException;
    :cond_0
    move-object v7, v5

    .line 1455
    .end local v5    # "formatSource":Ljava/lang/String;
    .local v7, "formatSource":Ljava/lang/String;
    :goto_0
    :try_start_1
    invoke-static {v7}, Lcom/luo/atlasvm/qemudbus/VmImageImporter;->getFormatLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_6

    move-object v8, v0

    .line 1456
    .end local v4    # "formatLabel":Ljava/lang/String;
    .local v8, "formatLabel":Ljava/lang/String;
    move-object v4, v6

    .line 1457
    .local v4, "imageSize":Ljava/lang/String;
    if-eqz v3, :cond_2

    .line 1459
    :try_start_2
    invoke-static {v3}, Lcom/luo/atlasvm/qemudbus/QemuEnvironment;->validateVmImage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    move-object v4, v0

    .line 1465
    goto :goto_1

    .line 1460
    :catch_2
    move-exception v0

    .line 1461
    .local v0, "directPathError":Ljava/lang/Exception;
    :try_start_3
    invoke-static {v0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->isInvalidImageContent(Ljava/lang/Exception;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 1464
    const/4 v3, 0x0

    goto :goto_1

    .line 1462
    :cond_1
    nop

    .end local v2    # "displayName":Ljava/lang/String;
    .end local v3    # "path":Ljava/lang/String;
    .end local v6    # "sourceSize":Ljava/lang/String;
    .end local v8    # "formatLabel":Ljava/lang/String;
    .end local p1    # "uri":Landroid/net/Uri;
    throw v0

    .line 1467
    .end local v0    # "directPathError":Ljava/lang/Exception;
    .restart local v2    # "displayName":Ljava/lang/String;
    .restart local v3    # "path":Ljava/lang/String;
    .restart local v6    # "sourceSize":Ljava/lang/String;
    .restart local v8    # "formatLabel":Ljava/lang/String;
    .restart local p1    # "uri":Landroid/net/Uri;
    :cond_2
    :goto_1
    if-nez v3, :cond_3

    .line 1468
    new-instance v0, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda29;

    invoke-direct {v0, p0}, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda29;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;)V

    invoke-static {p0, p1, v0}, Lcom/luo/atlasvm/qemudbus/VmImageImporter;->copyToPrivateStorage(Landroid/content/Context;Landroid/net/Uri;Lcom/luo/atlasvm/qemudbus/VmImageImporter$ProgressListener;)Ljava/lang/String;

    move-result-object v0

    move-object v3, v0

    .line 1470
    invoke-static {v3}, Lcom/luo/atlasvm/qemudbus/QemuEnvironment;->validateVmImage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    move-object v4, v0

    move-object v9, v3

    move-object v10, v4

    goto :goto_2

    .line 1498
    .end local v4    # "imageSize":Ljava/lang/String;
    .end local v7    # "formatSource":Ljava/lang/String;
    :catch_3
    move-exception v0

    move-object v5, v0

    move-object v11, v2

    move-object v9, v3

    goto :goto_3

    .line 1467
    .restart local v4    # "imageSize":Ljava/lang/String;
    .restart local v7    # "formatSource":Ljava/lang/String;
    :cond_3
    move-object v9, v3

    move-object v10, v4

    .line 1472
    .end local v3    # "path":Ljava/lang/String;
    .end local v4    # "imageSize":Ljava/lang/String;
    .local v9, "path":Ljava/lang/String;
    .local v10, "imageSize":Ljava/lang/String;
    :goto_2
    move-object v3, v2

    .end local v2    # "displayName":Ljava/lang/String;
    .local v3, "displayName":Ljava/lang/String;
    move-object v2, v9

    .line 1473
    .local v2, "selectedPath":Ljava/lang/String;
    move-object v4, v10

    .line 1474
    .local v4, "verifiedSize":Ljava/lang/String;
    move-object v5, v8

    .line 1475
    .local v5, "selectedFormat":Ljava/lang/String;
    :try_start_4
    new-instance v0, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda30;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda30;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_5

    move-object v11, v3

    .end local v3    # "displayName":Ljava/lang/String;
    .local v11, "displayName":Ljava/lang/String;
    :try_start_5
    invoke-virtual {p0, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_4

    .line 1511
    .end local v2    # "selectedPath":Ljava/lang/String;
    .end local v4    # "verifiedSize":Ljava/lang/String;
    .end local v5    # "selectedFormat":Ljava/lang/String;
    .end local v7    # "formatSource":Ljava/lang/String;
    .end local v10    # "imageSize":Ljava/lang/String;
    goto :goto_4

    .line 1498
    :catch_4
    move-exception v0

    move-object v5, v0

    goto :goto_3

    .end local v11    # "displayName":Ljava/lang/String;
    .restart local v3    # "displayName":Ljava/lang/String;
    :catch_5
    move-exception v0

    move-object v11, v3

    move-object v5, v0

    .end local v3    # "displayName":Ljava/lang/String;
    .restart local v11    # "displayName":Ljava/lang/String;
    goto :goto_3

    .end local v8    # "formatLabel":Ljava/lang/String;
    .end local v9    # "path":Ljava/lang/String;
    .end local v11    # "displayName":Ljava/lang/String;
    .local v2, "displayName":Ljava/lang/String;
    .local v3, "path":Ljava/lang/String;
    .local v4, "formatLabel":Ljava/lang/String;
    :catch_6
    move-exception v0

    move-object v11, v2

    move-object v5, v0

    move-object v9, v3

    move-object v8, v4

    .line 1499
    .end local v2    # "displayName":Ljava/lang/String;
    .end local v3    # "path":Ljava/lang/String;
    .end local v4    # "formatLabel":Ljava/lang/String;
    .local v5, "error":Ljava/lang/Exception;
    .restart local v8    # "formatLabel":Ljava/lang/String;
    .restart local v9    # "path":Ljava/lang/String;
    .restart local v11    # "displayName":Ljava/lang/String;
    :goto_3
    move-object v2, v11

    .line 1500
    .local v2, "failedName":Ljava/lang/String;
    move-object v3, v6

    .line 1501
    .local v3, "failedSize":Ljava/lang/String;
    move-object v4, v8

    .line 1502
    .local v4, "failedFormat":Ljava/lang/String;
    new-instance v0, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda1;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda1;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V

    invoke-virtual {p0, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1512
    .end local v2    # "failedName":Ljava/lang/String;
    .end local v3    # "failedSize":Ljava/lang/String;
    .end local v4    # "failedFormat":Ljava/lang/String;
    .end local v5    # "error":Ljava/lang/Exception;
    :goto_4
    return-void
.end method

.method synthetic lambda$onLoadVmModelsRequested$21$com-luo-atlasvm-qemudbus-MainActivity(Lcom/luo/atlasvm/qemudbus/QemuEnvironment$VmModels;Ljava/lang/String;)V
    .locals 3
    .param p1, "loaded"    # Lcom/luo/atlasvm/qemudbus/QemuEnvironment$VmModels;
    .param p2, "loadError"    # Ljava/lang/String;

    .line 2378
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setVmModelsLoading(Z)V

    .line 2379
    nop

    .line 2383
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    .line 2379
    if-nez p1, :cond_0

    .line 2380
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8bfb\u53d6\u53ef\u7528\u578b\u53f7\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setVmModelsError(Ljava/lang/String;)V

    .line 2381
    return-void

    .line 2383
    :cond_0
    iget-object v1, p1, Lcom/luo/atlasvm/qemudbus/QemuEnvironment$VmModels;->cpu:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setVmCpuModels(Ljava/util/List;)V

    .line 2384
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    iget-object v1, p1, Lcom/luo/atlasvm/qemudbus/QemuEnvironment$VmModels;->machine:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setVmMachineModels(Ljava/util/List;)V

    .line 2385
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    iget-object v1, p1, Lcom/luo/atlasvm/qemudbus/QemuEnvironment$VmModels;->gpu:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setVmGpuModels(Ljava/util/List;)V

    .line 2386
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    iget-object v1, p1, Lcom/luo/atlasvm/qemudbus/QemuEnvironment$VmModels;->network:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setVmNetworkModels(Ljava/util/List;)V

    .line 2387
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    iget-object v1, p1, Lcom/luo/atlasvm/qemudbus/QemuEnvironment$VmModels;->usb:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setVmUsbModels(Ljava/util/List;)V

    .line 2388
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setVmModelsLoaded(Z)V

    .line 2389
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setVmModelsError(Ljava/lang/String;)V

    .line 2390
    return-void
.end method

.method synthetic lambda$onLoadVmModelsRequested$22$com-luo-atlasvm-qemudbus-MainActivity()V
    .locals 5

    .line 2367
    const/4 v0, 0x0

    .line 2368
    .local v0, "models":Lcom/luo/atlasvm/qemudbus/QemuEnvironment$VmModels;
    const-string v1, ""

    .line 2370
    .local v1, "failure":Ljava/lang/String;
    :try_start_0
    invoke-static {}, Lcom/luo/atlasvm/qemudbus/QemuEnvironment;->loadVmModels()Lcom/luo/atlasvm/qemudbus/QemuEnvironment$VmModels;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v2

    .line 2374
    goto :goto_1

    .line 2371
    :catch_0
    move-exception v2

    .line 2372
    .local v2, "error":Ljava/lang/Exception;
    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    .line 2373
    .local v3, "message":Ljava/lang/String;
    if-nez v3, :cond_0

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :cond_0
    move-object v4, v3

    :goto_0
    move-object v1, v4

    .line 2375
    .end local v2    # "error":Ljava/lang/Exception;
    .end local v3    # "message":Ljava/lang/String;
    :goto_1
    move-object v2, v0

    .line 2376
    .local v2, "loaded":Lcom/luo/atlasvm/qemudbus/QemuEnvironment$VmModels;
    move-object v3, v1

    .line 2377
    .local v3, "loadError":Ljava/lang/String;
    new-instance v4, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda21;

    invoke-direct {v4, p0, v2, v3}, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda21;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;Lcom/luo/atlasvm/qemudbus/QemuEnvironment$VmModels;Ljava/lang/String;)V

    invoke-virtual {p0, v4}, Lcom/luo/atlasvm/qemudbus/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2391
    return-void
.end method

.method synthetic lambda$onSaveVmConfigurationRequested$23$com-luo-atlasvm-qemudbus-MainActivity(ILjava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "generation"    # I
    .param p2, "saveError"    # Ljava/lang/String;
    .param p3, "startupArgs"    # Ljava/lang/String;

    .line 2416
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->vmConfigSaveGeneration:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-eq p1, v0, :cond_0

    .line 2417
    return-void

    .line 2419
    :cond_0
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setVmConfigSaving(Z)V

    .line 2420
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    .line 2424
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    .line 2420
    if-nez v0, :cond_1

    .line 2421
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u4fdd\u5b58\u865a\u62df\u673a\u914d\u7f6e\u5931\u8d25\uff1a"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setVmConfigError(Ljava/lang/String;)V

    .line 2422
    return-void

    .line 2424
    :cond_1
    invoke-virtual {v1, p3}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setStartupArgs(Ljava/lang/String;)V

    .line 2425
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0, p3}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setVmConfigSavedStartupArgs(Ljava/lang/String;)V

    .line 2426
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setVmConfigError(Ljava/lang/String;)V

    .line 2427
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v1, "\u4fdd\u5b58\u6210\u529f"

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setVmConfigSaveStatus(Ljava/lang/String;)V

    .line 2428
    return-void
.end method

.method synthetic lambda$onSaveVmConfigurationRequested$24$com-luo-atlasvm-qemudbus-MainActivity(Ljava/lang/String;I)V
    .locals 6
    .param p1, "startupArgs"    # Ljava/lang/String;
    .param p2, "generation"    # I

    .line 2404
    const-string v0, ""

    .line 2406
    .local v0, "failure":Ljava/lang/String;
    :try_start_0
    invoke-static {p1}, Lcom/luo/atlasvm/qemudbus/QemuEnvironment;->validateStartupArgs(Ljava/lang/String;)V

    .line 2407
    invoke-static {p0}, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->load(Landroid/content/Context;)Lcom/luo/atlasvm/qemudbus/VmSetupConfig;

    move-result-object v1

    .line 2408
    .local v1, "current":Lcom/luo/atlasvm/qemudbus/VmSetupConfig;
    new-instance v2, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;

    iget-object v3, v1, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->imagePath:Ljava/lang/String;

    iget-boolean v4, v1, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->licenseAccepted:Z

    iget-boolean v5, v1, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->complete:Z

    invoke-direct {v2, v3, p1, v4, v5}, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;-><init>(Ljava/lang/String;Ljava/lang/String;ZZ)V

    .line 2409
    invoke-virtual {v2, p0}, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->save(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2413
    .end local v1    # "current":Lcom/luo/atlasvm/qemudbus/VmSetupConfig;
    goto :goto_1

    .line 2410
    :catch_0
    move-exception v1

    .line 2411
    .local v1, "error":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    .line 2412
    .local v2, "message":Ljava/lang/String;
    if-nez v2, :cond_0

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_0
    move-object v3, v2

    :goto_0
    move-object v0, v3

    .line 2414
    .end local v1    # "error":Ljava/lang/Exception;
    .end local v2    # "message":Ljava/lang/String;
    :goto_1
    move-object v1, v0

    .line 2415
    .local v1, "saveError":Ljava/lang/String;
    new-instance v2, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p2, v1, p1}, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;ILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Lcom/luo/atlasvm/qemudbus/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2429
    return-void
.end method

.method synthetic lambda$refreshExistingImageDetails$10$com-luo-atlasvm-qemudbus-MainActivity(Ljava/lang/String;Ljava/lang/Exception;)V
    .locals 4
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "error"    # Ljava/lang/Exception;

    .line 1376
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getSetupImagePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1377
    return-void

    .line 1379
    :cond_0
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setImageReady(Z)V

    .line 1380
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v2, "\u68c0\u6d4b\u672a\u901a\u8fc7"

    invoke-virtual {v0, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setImageValidationStatus(Ljava/lang/String;)V

    .line 1381
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u955c\u50cf\u9a8c\u8bc1\u5931\u8d25\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupMessage(Ljava/lang/String;)V

    .line 1382
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupBusy(Z)V

    .line 1383
    return-void
.end method

.method synthetic lambda$refreshExistingImageDetails$11$com-luo-atlasvm-qemudbus-MainActivity(Ljava/lang/String;)V
    .locals 2
    .param p1, "path"    # Ljava/lang/String;

    .line 1364
    :try_start_0
    invoke-static {p1}, Lcom/luo/atlasvm/qemudbus/QemuEnvironment;->validateVmImage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1365
    .local v0, "size":Ljava/lang/String;
    new-instance v1, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda5;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1384
    .end local v0    # "size":Ljava/lang/String;
    goto :goto_0

    .line 1374
    :catch_0
    move-exception v0

    .line 1375
    .local v0, "error":Ljava/lang/Exception;
    new-instance v1, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda6;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;Ljava/lang/String;Ljava/lang/Exception;)V

    invoke-virtual {p0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1385
    .end local v0    # "error":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method synthetic lambda$refreshExistingImageDetails$9$com-luo-atlasvm-qemudbus-MainActivity(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "size"    # Ljava/lang/String;

    .line 1366
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getSetupImagePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1367
    return-void

    .line 1369
    :cond_0
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0, p2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setImageSize(Ljava/lang/String;)V

    .line 1370
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setImageReady(Z)V

    .line 1371
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v1, "\u68c0\u6d4b\u901a\u8fc7"

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setImageValidationStatus(Ljava/lang/String;)V

    .line 1372
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupBusy(Z)V

    .line 1373
    return-void
.end method

.method synthetic lambda$requestRootCheck$12$com-luo-atlasvm-qemudbus-MainActivity(Ljava/lang/String;)V
    .locals 2
    .param p1, "manager"    # Ljava/lang/String;

    .line 1402
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupBusy(Z)V

    .line 1403
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setRootReady(Z)V

    .line 1404
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0, p1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setRootManager(Ljava/lang/String;)V

    .line 1405
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v1, "Root \u6743\u9650\u5df2\u6388\u4e88\uff08uid 0\uff09"

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setRootStatus(Ljava/lang/String;)V

    .line 1406
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupMessage(Ljava/lang/String;)V

    .line 1407
    return-void
.end method

.method synthetic lambda$requestRootCheck$13$com-luo-atlasvm-qemudbus-MainActivity(Ljava/lang/Exception;)V
    .locals 3
    .param p1, "error"    # Ljava/lang/Exception;

    .line 1410
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupBusy(Z)V

    .line 1411
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setRootReady(Z)V

    .line 1412
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v1, "\u672a\u68c0\u6d4b\u5230\u53ef\u7528\u7ba1\u7406\u5668"

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setRootManager(Ljava/lang/String;)V

    .line 1413
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    .line 1414
    const-string v1, "\u672a\u83b7\u5f97 Root \u6743\u9650"

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u672a\u83b7\u5f97 Root \u6743\u9650\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1413
    :goto_0
    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setRootStatus(Ljava/lang/String;)V

    .line 1415
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Root \u68c0\u6d4b\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupMessage(Ljava/lang/String;)V

    .line 1416
    return-void
.end method

.method synthetic lambda$requestRootCheck$14$com-luo-atlasvm-qemudbus-MainActivity()V
    .locals 2

    .line 1400
    :try_start_0
    invoke-static {}, Lcom/luo/atlasvm/qemudbus/QemuEnvironment;->checkRoot()Ljava/lang/String;

    move-result-object v0

    .line 1401
    .local v0, "manager":Ljava/lang/String;
    new-instance v1, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda16;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1417
    .end local v0    # "manager":Ljava/lang/String;
    goto :goto_0

    .line 1408
    :catch_0
    move-exception v0

    .line 1409
    .local v0, "error":Ljava/lang/Exception;
    new-instance v1, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda17;

    invoke-direct {v1, p0, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda17;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;Ljava/lang/Exception;)V

    invoke-virtual {p0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1418
    .end local v0    # "error":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method synthetic lambda$scheduleMouseMotionWorker$5$com-luo-atlasvm-qemudbus-MainActivity()V
    .locals 6

    .line 636
    nop

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pendingMouseMotion:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/luo/atlasvm/qemudbus/MainActivity$MouseMotion;

    .line 637
    .local v0, "motion":Lcom/luo/atlasvm/qemudbus/MainActivity$MouseMotion;
    if-eqz v0, :cond_1

    .line 638
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displaySession:Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;

    iget-object v2, v0, Lcom/luo/atlasvm/qemudbus/MainActivity$MouseMotion;->session:Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;

    if-ne v1, v2, :cond_0

    .line 640
    :try_start_0
    iget-object v1, v0, Lcom/luo/atlasvm/qemudbus/MainActivity$MouseMotion;->session:Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;

    iget v2, v0, Lcom/luo/atlasvm/qemudbus/MainActivity$MouseMotion;->x:I

    iget v3, v0, Lcom/luo/atlasvm/qemudbus/MainActivity$MouseMotion;->y:I

    iget v4, v0, Lcom/luo/atlasvm/qemudbus/MainActivity$MouseMotion;->dx:I

    iget v5, v0, Lcom/luo/atlasvm/qemudbus/MainActivity$MouseMotion;->dy:I

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;->moveMouse(IIII)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 642
    :catch_0
    move-exception v1

    .line 643
    .local v1, "error":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u9f20\u6807\u79fb\u52a8\u5931\u8d25\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/luo/atlasvm/qemudbus/MainActivity;->appendDisplayLog(Ljava/lang/String;)V

    .line 644
    .end local v1    # "error":Ljava/lang/Exception;
    :goto_1
    goto :goto_0

    .line 648
    :cond_1
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->mouseMotionWorkerScheduled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 649
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pendingMouseMotion:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->mouseMotionWorkerScheduled:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 650
    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_2

    .line 653
    .end local v0    # "motion":Lcom/luo/atlasvm/qemudbus/MainActivity$MouseMotion;
    :cond_2
    goto :goto_0

    .line 651
    .restart local v0    # "motion":Lcom/luo/atlasvm/qemudbus/MainActivity$MouseMotion;
    :cond_3
    :goto_2
    return-void
.end method

.method synthetic lambda$showSoftKeyboard$2$com-luo-atlasvm-qemudbus-MainActivity()V
    .locals 3

    .line 268
    nop

    .line 269
    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 270
    .local v0, "inputMethodManager":Landroid/view/inputmethod/InputMethodManager;
    if-eqz v0, :cond_0

    .line 271
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayView:Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 274
    :cond_0
    return-void
.end method

.method public onBackPressed()V
    .locals 3

    .line 2287
    iget v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pageMode:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 2288
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->moveSetupWizardBack()V

    goto :goto_0

    .line 2289
    :cond_0
    iget v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pageMode:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_1

    .line 2290
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->closeVmImageSelectionPage()V

    goto :goto_0

    .line 2291
    :cond_1
    iget v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pageMode:I

    const/4 v1, 0x4

    const/4 v2, 0x0

    if-ne v0, v1, :cond_3

    .line 2292
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getVmConfigSection()I

    move-result v0

    if-eqz v0, :cond_2

    .line 2293
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setVmConfigSection(I)V

    goto :goto_0

    .line 2295
    :cond_2
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->closeVmConfigurationPage()V

    goto :goto_0

    .line 2297
    :cond_3
    iget v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pageMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_4

    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getSettingsSection()I

    move-result v0

    if-eqz v0, :cond_4

    .line 2298
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSettingsSection(I)V

    goto :goto_0

    .line 2299
    :cond_4
    iget v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pageMode:I

    if-eqz v0, :cond_5

    .line 2300
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->showHomePage()V

    goto :goto_0

    .line 2302
    :cond_5
    invoke-super {p0}, Landroidx/activity/ComponentActivity;->onBackPressed()V

    .line 2304
    :goto_0
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 2
    .param p1, "newConfig"    # Landroid/content/res/Configuration;

    .line 2240
    invoke-super {p0, p1}, Landroidx/activity/ComponentActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 2241
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayMouseTouchListener:Lcom/luo/atlasvm/qemudbus/MainActivity$DisplayMouseTouchListener;

    if-eqz v0, :cond_0

    .line 2242
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayMouseTouchListener:Lcom/luo/atlasvm/qemudbus/MainActivity$DisplayMouseTouchListener;

    invoke-static {v0}, Lcom/luo/atlasvm/qemudbus/MainActivity$DisplayMouseTouchListener;->-$$Nest$mresetGesture(Lcom/luo/atlasvm/qemudbus/MainActivity$DisplayMouseTouchListener;)V

    .line 2244
    :cond_0
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayView:Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

    if-eqz v0, :cond_1

    .line 2245
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayView:Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;->resetTouchpadMotion()V

    .line 2246
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayView:Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;->requestLayout()V

    .line 2247
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayView:Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;->invalidate()V

    .line 2249
    :cond_1
    iget v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pageMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 2250
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->hideSystemBars()V

    goto :goto_0

    .line 2252
    :cond_2
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->showSystemBars()V

    .line 2254
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 7
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 141
    invoke-super {p0, p1}, Landroidx/activity/ComponentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 142
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$OpenDocument;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContracts$OpenDocument;-><init>()V

    new-instance v1, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda25;

    invoke-direct {v1, p0}, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda25;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    iput-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->imagePickerLauncher:Landroidx/activity/result/ActivityResultLauncher;

    .line 144
    invoke-static {p0}, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->load(Landroid/content/Context;)Lcom/luo/atlasvm/qemudbus/VmSetupConfig;

    move-result-object v0

    .line 145
    .local v0, "setup":Lcom/luo/atlasvm/qemudbus/VmSetupConfig;
    new-instance v1, Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    .line 146
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Lcom/luo/atlasvm/qemudbus/MainActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "address"

    const-string v5, "unix:path=/data/user/0/com.luo.atlasvm.qemudbus/cache/qemu-session-bus.sock"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 147
    invoke-virtual {p0, v2}, Lcom/luo/atlasvm/qemudbus/MainActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v5, "keepScreenOnWhileConnected"

    const/4 v6, 0x1

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    invoke-direct {v1, v3, v4}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;-><init>(Ljava/lang/String;Z)V

    iput-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    .line 149
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    iget-object v3, v0, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->imagePath:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setSetupImagePath(Ljava/lang/String;)V

    .line 150
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    iget-object v3, v0, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->startupArgs:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setStartupArgs(Ljava/lang/String;)V

    .line 151
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    iget-boolean v3, v0, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->licenseAccepted:Z

    invoke-virtual {v1, v3}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setLicenseAccepted(Z)V

    .line 152
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->isComplete()Z

    move-result v3

    invoke-virtual {v1, v3}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setImageReady(Z)V

    .line 153
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->readProcessorInfo()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setProcessorInfo(Ljava/lang/String;)V

    .line 154
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->readMemoryInfo()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setMemoryInfo(Ljava/lang/String;)V

    .line 155
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->readStorageInfo()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setStorageInfo(Ljava/lang/String;)V

    .line 156
    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/VmSetupConfig;->isComplete()Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    const/4 v1, 0x3

    :goto_0
    iput v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pageMode:I

    .line 157
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    iget v3, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pageMode:I

    invoke-virtual {v1, v3}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setPageMode(I)V

    .line 158
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->updateKeepScreenOnFlag()V

    .line 159
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setWizardStep(I)V

    .line 160
    iput-boolean v2, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->setupEditing:Z

    .line 161
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->createDisplayView()Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

    move-result-object v1

    iput-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayView:Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

    .line 162
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-static {p0, v1, p0}, Lcom/luo/atlasvm/qemudbus/MiuixUiHost;->install(Lcom/luo/atlasvm/qemudbus/MainActivity;Lcom/luo/atlasvm/qemudbus/MiuixUiState;Lcom/luo/atlasvm/qemudbus/MiuixUiActions;)V

    .line 163
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->showSystemBars()V

    .line 164
    invoke-direct {p0, v2}, Lcom/luo/atlasvm/qemudbus/MainActivity;->setHomeActionsEnabled(Z)V

    .line 165
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda26;

    invoke-direct {v2}, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda26;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 176
    iget v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pageMode:I

    if-nez v1, :cond_1

    .line 177
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->refreshHomeStatus()V

    .line 179
    :cond_1
    return-void
.end method

.method public onDeployRequested()V
    .locals 0

    .line 2321
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->deployEnvironment()V

    .line 2322
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 2581
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->stopHomePreviewRefresh()V

    .line 2582
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->previewHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->vmStatusMonitor:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2583
    invoke-virtual {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 2584
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displaySession:Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;

    .line 2585
    .local v0, "session":Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displaySession:Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;

    .line 2586
    if-eqz v0, :cond_0

    .line 2587
    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/QemuDbusClient$DisplaySession;->close()V

    .line 2589
    :cond_0
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->worker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 2590
    invoke-super {p0}, Landroidx/activity/ComponentActivity;->onDestroy()V

    .line 2591
    return-void
.end method

.method public onDetectVulkanRequested()V
    .locals 2

    .line 2434
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->vulkanDetectionInProgress:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2437
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->vulkanDetectionInProgress:Z

    .line 2438
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v1, "\u6b63\u5728\u6267\u884c qemu-launcher --summary\u2026"

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setVulkanDetectionStatus(Ljava/lang/String;)V

    .line 2439
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda23;

    invoke-direct {v1, p0}, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda23;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 2455
    return-void

    .line 2435
    :cond_1
    :goto_0
    return-void
.end method

.method public onLoadVmModelsRequested()V
    .locals 2

    .line 2361
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getVmModelsLoading()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->getVmModelsLoaded()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2364
    :cond_0
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setVmModelsLoading(Z)V

    .line 2365
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setVmModelsError(Ljava/lang/String;)V

    .line 2366
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda8;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 2392
    return-void

    .line 2362
    :cond_1
    :goto_0
    return-void
.end method

.method public onOpenBackgroundSettingsRequested()V
    .locals 4

    .line 2459
    new-instance v0, Landroid/content/Intent;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "package:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 2460
    invoke-virtual {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 2462
    .local v0, "intent":Landroid/content/Intent;
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2465
    goto :goto_0

    .line 2463
    :catch_0
    move-exception v1

    .line 2464
    .local v1, "error":Landroid/content/ActivityNotFoundException;
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.settings.SETTINGS"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Lcom/luo/atlasvm/qemudbus/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 2466
    .end local v1    # "error":Landroid/content/ActivityNotFoundException;
    :goto_0
    return-void
.end method

.method public onOpenDisplayRequested()V
    .locals 0

    .line 2501
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->openDisplayPage()V

    .line 2502
    return-void
.end method

.method public onOpenSettingsRequested()V
    .locals 0

    .line 2341
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->openSettingsPage()V

    .line 2342
    return-void
.end method

.method public onOpenVmConfigurationRequested()V
    .locals 0

    .line 2346
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->openVmConfigurationPage()V

    invoke-static {p0}, Lcom/luo/atlasvm/qemudbus/MaliExtras;->onVmSettings(Landroid/app/Activity;)V

    .line 2347
    return-void
.end method

.method public onOpenVmImageSelectionRequested()V
    .locals 0

    .line 2546
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->openVmImageSelectionPage()V

    .line 2547
    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 2271
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->activityResumed:Z

    .line 2272
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->previewHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->vmStatusMonitor:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2273
    invoke-super {p0}, Landroidx/activity/ComponentActivity;->onPause()V

    .line 2274
    return-void
.end method

.method public onPickImageRequested()V
    .locals 0

    .line 2571
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->pickVmImage()V

    .line 2572
    return-void
.end method

.method public onPrepareEnvironmentRequested()V
    .locals 0

    .line 2566
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->prepareEnvironmentForSetup()V

    .line 2567
    return-void
.end method

.method public onRequestBatteryOptimizationExemption()V
    .locals 5

    .line 2470
    const-string v0, "power"

    invoke-virtual {p0, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 2471
    .local v0, "powerManager":Landroid/os/PowerManager;
    if-eqz v0, :cond_0

    .line 2472
    invoke-virtual {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2473
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setBatteryOptimizationIgnored(Z)V

    .line 2474
    return-void

    .line 2476
    :cond_0
    new-instance v1, Landroid/content/Intent;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "package:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 2477
    invoke-virtual {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const-string v3, "android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS"

    invoke-direct {v1, v3, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 2479
    .local v1, "request":Landroid/content/Intent;
    :try_start_0
    invoke-virtual {p0, v1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2482
    goto :goto_0

    .line 2480
    :catch_0
    move-exception v2

    .line 2481
    .local v2, "error":Landroid/content/ActivityNotFoundException;
    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Lcom/luo/atlasvm/qemudbus/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 2483
    .end local v2    # "error":Landroid/content/ActivityNotFoundException;
    :goto_0
    return-void
.end method

.method public onRestartRequested()V
    .locals 0

    .line 2336
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->restartVirtualMachine()V

    .line 2337
    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 2258
    invoke-super {p0}, Landroidx/activity/ComponentActivity;->onResume()V

    .line 2259
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->activityResumed:Z

    .line 2260
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->updateKeepScreenOnFlag()V

    .line 2261
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->refreshBatteryOptimizationStatus()V

    .line 2262
    iget v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->pageMode:I

    if-nez v0, :cond_0

    .line 2263
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->refreshHomeStatus()V

    goto :goto_0

    .line 2265
    :cond_0
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->scheduleVmStatusMonitor()V

    .line 2267
    :goto_0
    return-void
.end method

.method public onReturnHomeRequested()V
    .locals 0

    .line 2506
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->showHomePage()V

    .line 2507
    return-void
.end method

.method public onRootCheckRequested()V
    .locals 0

    .line 2576
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->requestRootCheck()V

    .line 2577
    return-void
.end method

.method public onSaveSettingsRequested(Ljava/lang/String;)V
    .locals 0
    .param p1, "address"    # Ljava/lang/String;

    .line 2487
    invoke-direct {p0, p1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->saveConnectionSettings(Ljava/lang/String;)V

    .line 2488
    return-void
.end method

.method public onSaveVmConfigurationRequested(Ljava/lang/String;)V
    .locals 3
    .param p1, "startupArgs"    # Ljava/lang/String;

    .line 2396
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    if-nez v0, :cond_0

    .line 2397
    return-void

    .line 2399
    :cond_0
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->vmConfigSaveGeneration:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    .line 2400
    .local v0, "generation":I
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setVmConfigSaving(Z)V

    .line 2401
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    const-string v2, ""

    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setVmConfigError(Ljava/lang/String;)V

    .line 2402
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v1, v2}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setVmConfigSaveStatus(Ljava/lang/String;)V

    .line 2403
    iget-object v1, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0, p1, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity$$ExternalSyntheticLambda7;-><init>(Lcom/luo/atlasvm/qemudbus/MainActivity;Ljava/lang/String;I)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 2430
    return-void
.end method

.method public onSendCtrlAltDeleteRequested()V
    .locals 0

    .line 2536
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->sendCtrlAltDelete()V

    .line 2537
    return-void
.end method

.method public onSendTapRequested(I)V
    .locals 0
    .param p1, "keycode"    # I

    .line 2541
    invoke-direct {p0, p1}, Lcom/luo/atlasvm/qemudbus/MainActivity;->sendTap(I)V

    .line 2542
    return-void
.end method

.method public onSetKeepScreenOnWhileConnectedRequested(Z)V
    .locals 2
    .param p1, "enabled"    # Z

    .line 2492
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 2493
    const-string v1, "keepScreenOnWhileConnected"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 2494
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2495
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->uiState:Lcom/luo/atlasvm/qemudbus/MiuixUiState;

    invoke-virtual {v0, p1}, Lcom/luo/atlasvm/qemudbus/MiuixUiState;->setKeepScreenOnWhileConnected(Z)V

    .line 2496
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->updateKeepScreenOnFlag()V

    .line 2497
    return-void
.end method

.method public onShowKeyboardRequested()V
    .locals 0

    .line 2511
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->showSoftKeyboard()V

    .line 2512
    return-void
.end method

.method public onStartRequested()V
    .locals 0

    .line 2326
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->startVirtualMachine()V

    .line 2327
    return-void
.end method

.method public onStopRequested()V
    .locals 0

    .line 2331
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->stopVirtualMachine()V

    .line 2332
    return-void
.end method

.method public onToggleAltRequested()V
    .locals 0

    .line 2526
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->toggleAlt()V

    .line 2527
    return-void
.end method

.method public onToggleControlPanelRequested()V
    .locals 0

    .line 2516
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->toggleControlPanel()V

    .line 2517
    return-void
.end method

.method public onToggleCtrlRequested()V
    .locals 0

    .line 2521
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->toggleCtrl()V

    .line 2522
    return-void
.end method

.method public onToggleShiftRequested()V
    .locals 0

    .line 2531
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->toggleShift()V

    .line 2532
    return-void
.end method

.method public onVmConfigurationBackRequested()V
    .locals 0

    .line 2356
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->closeVmConfigurationPage()V

    .line 2357
    return-void
.end method

.method public onVmImageSelectionBackRequested()V
    .locals 0

    .line 2351
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->closeVmImageSelectionPage()V

    .line 2352
    return-void
.end method

.method public onWizardBackRequested()V
    .locals 0

    .line 2551
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->moveSetupWizardBack()V

    .line 2552
    return-void
.end method

.method public onWizardFinishRequested()V
    .locals 0

    .line 2561
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->finishSetupWizard()V

    .line 2562
    return-void
.end method

.method public onWizardNextRequested()V
    .locals 0

    .line 2556
    invoke-direct {p0}, Lcom/luo/atlasvm/qemudbus/MainActivity;->advanceSetupWizard()V

    .line 2557
    return-void
.end method

.method public provideDisplayView()Landroid/view/View;
    .locals 1

    .line 2316
    iget-object v0, p0, Lcom/luo/atlasvm/qemudbus/MainActivity;->displayView:Lcom/luo/atlasvm/qemudbus/MainActivity$KeyboardDisplayView;

    return-object v0
.end method
