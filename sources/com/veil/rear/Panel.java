package com.veil.rear;

import android.R;
import android.animation.ValueAnimator;
import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.app.KeyguardManager;
import android.appwidget.AppWidgetHost;
import android.appwidget.AppWidgetHostView;
import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProviderInfo;
import android.content.ActivityNotFoundException;
import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.ContentValues;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.IntentSender;
import android.content.SharedPreferences;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.pm.ShortcutInfo;
import android.content.pm.ShortcutManager;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.ImageDecoder;
import android.graphics.Insets;
import android.graphics.Paint;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.Icon;
import android.hardware.display.DisplayManager;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.provider.MediaStore;
import android.text.Editable;
import android.text.InputFilter;
import android.text.TextWatcher;
import android.util.DisplayMetrics;
import android.view.ContextThemeWrapper;
import android.view.Display;
import android.view.DisplayCutout;
import android.view.MotionEvent;
import android.view.PixelCopy;
import android.view.RoundedCorner;
import android.view.Surface;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowInsets;
import android.view.WindowManager;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.RemoteViews;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.Toast;
import com.veil.license.LicenseClient;
import com.veil.rear.CarCatalog;
import com.veil.rear.CarWidgetButtons;
import com.veil.rear.CastGpuView;
import com.veil.rear.Dots;
import com.veil.rear.FramePicker;
import com.veil.rear.Panel;
import com.veil.rear.PresetStore;
import com.veil.rear.ShellDisplay;
import com.veil.rear.Shizuku;
import com.veil.rear.Ui;
import java.io.BufferedOutputStream;
import java.io.ByteArrayOutputStream;
import java.io.DataOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.text.Collator;
import java.text.DecimalFormat;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Date;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ForkJoinPool;
import java.util.function.BiConsumer;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;
import java.util.function.Predicate;
import java.util.function.ToIntFunction;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import org.lsposed.hiddenapibypass.HiddenApiBypass;

/* loaded from: classes.dex */
public class Panel extends Activity {
    static final String AUTO_CAST = "autoCast";
    private static final int BIND_REAR_WIDGET = 44;
    private static final String CAST_3D = "3d";
    private static final int CONFIG_CAR_WIDGET = 45;
    static final int HALF_DPI = 259;
    static final int HALF_H = 1324;
    static final int HALF_W = 608;
    static final String ICON_SCALE = "iconScale";
    private static final String NO_INPUT = "VEIL_NO_INPUT";
    static final int PICK_BACKGROUND = 42;
    static final int PICK_CAR = 41;
    static final int PICK_PRESET = 45;
    static final int REAR_H = 572;
    static final int REAR_W = 904;
    private static final int REAR_WIDGET_HOST_ID = 17240;
    private static final String SHOP = "https://wzyp.cn/shop/C6U21XEL";
    private static final String UNLOCKS;
    private static final long WIDGET_LOADING_MS = 15000;
    static Panel active;
    private static volatile String debugInput;
    TextView actionButton;
    private boolean adopted;
    LinearLayout advancedBody;
    ScrollView advancedScroll;
    private Runnable afterInput;
    private boolean allApps;
    boolean autoProjected;
    private volatile boolean backgroundAllowed;
    private LinearLayout backgroundBox;
    LinearLayout backgroundCard;
    LinearLayout backgroundRow;
    private boolean backgroundsUnlocked;
    private TextView bindButton;
    private boolean bindingCarWidget;
    LinearLayout body;
    private float boxH;
    private float boxW;
    private float boxX;
    private float boxY;
    private boolean broughtBack;
    private LinearLayout carBox;
    private TextView carFacts;
    private TextView carNote;
    private TextView carRange;
    private LinearLayout carRow;
    private boolean castAsked;
    private LinearLayout castBox;
    RearClock castClock;
    private TextView castHint;
    boolean chargePreview;
    private boolean checkingInput;
    boolean closed;
    ShellDisplay.Codes codes;
    SeekBar cropH;
    TextView cropValues;
    SeekBar cropW;
    private int cutH;
    private ValueAnimator cutMove;
    private boolean cutOpen;
    private boolean cutWatch;
    private int cutY;
    volatile DebugLink debug;
    TextView debugButton;
    private String debugCharge;
    private String debugSummary;
    TextView diagText;
    private FramePicker framer;
    private TextView framingCover;
    LinearLayout homeBody;
    TextView homeDetail;
    private int homePolls;
    TextView homePresetDetail;
    TextView homePresetName;
    ScrollView homeScroll;
    TextView homeState;
    private TextView iconScaleLabel;
    private boolean inputAsked;
    boolean inputBlocked;
    Bitmap lastFrame;
    private ShellDisplay launching;
    float left;
    private long logoFirstTap;
    private int logoTaps;
    private LinearLayout lookBox;
    private LinearLayout makerBox;
    private SharedCard makerCard;
    private boolean makerOpen;
    private boolean makerRefused;
    private Bitmap makerShown;
    private FrameLayout makerSlot;
    private ImageView makerTile;
    private int makerTries;
    String mode;
    TextView mode3d;
    TextView modeNote;
    TextView modeStatic;
    private AlertDialog officialControlDialog;
    private Bitmap ownSmall;
    Surface pending;
    private boolean permissionsAsked;
    private float pickAppH;
    private float pickAppW;
    private float pickAppX;
    private float pickAppY;
    private TextView pickApply;
    private TextView pickCancel;
    private float pickDownX;
    private float pickDownY;
    private float pickFit;
    private TextView pickStart;
    private boolean picking;
    private boolean pinAsked;
    private LinearLayout pinBox;
    private String pinNote;
    PinPad pinPad;
    DataOutputStream pipe;
    SharedPreferences prefs;
    private boolean pressingLink;
    ImageView preview;
    private volatile float[] prompt;
    private boolean promptAgain;
    private boolean promptWatch;
    private boolean quiet;
    Screen rear;
    private volatile boolean rearHomeRequested;
    private FrameLayout rearWidgetCanvas;
    private AppWidgetHost rearWidgetHost;
    private AppWidgetHostView rearWidgetView;
    private boolean refreshingCatalog;
    private boolean refreshingLink;
    private int restarts;
    private boolean retrying;
    boolean running;
    private int saveH;
    private float saveLeft;
    private float saveScale;
    private float saveTop;
    private int saveW;
    private CastSaver saver;
    float scale;
    LinearLayout settingsBody;
    ScrollView settingsScroll;
    private LinearLayout setupBody;
    private boolean setupNoShortcut;
    private String setupNote;
    private boolean setupPicked;
    private ScrollView setupScroll;
    private String setupShown;
    private boolean shizukuLost;
    TextView shortcutButton;
    String shortcutPackage;
    boolean shown;
    private String shownCar;
    private Bitmap shownWidgetPhoto;
    TextView sideScaleLabel;
    volatile boolean staging;
    LinearLayout staticBox;
    StaticView staticView;
    private AppWidgetHostView staticWidget;
    private FrameLayout staticWidgetParent;
    TextView status;
    TextView stopButton;
    Surface surface;
    float top;
    private CastGpuView topKnown;
    float touchStartX;
    float touchStartY;
    boolean tracking;
    Ui ui;
    private LinearLayout unlockRow;
    private Dialog unlockSheet;
    private boolean updateRequired;
    TextView values;
    CastGpuView video;
    volatile ShellDisplay virtual;
    private CarWidgetCache widgetCache;
    private ImageView widgetCarPhoto;
    private long widgetGapSince;
    private JSONObject widgetLast;
    private boolean widgetMode;
    private long widgetSince;
    private float widgetX;
    private float widgetY;
    TextView zoomValue;
    String pageName = "home";
    int width = HALF_W;
    int height = REAR_H;
    final int vw = HALF_W;
    final int vh = HALF_H;
    final int vdpi = HALF_DPI;
    ExecutorService worker = Executors.newSingleThreadExecutor();
    Handler handler = new Handler(Looper.getMainLooper());
    private final int[] castDisplayStates = {0, 0};
    private final DisplayManager.DisplayListener castDisplayListener = new DisplayManager.DisplayListener() { // from class: com.veil.rear.Panel.1
        @Override // android.hardware.display.DisplayManager.DisplayListener
        public void onDisplayAdded(int i) {
        }

        @Override // android.hardware.display.DisplayManager.DisplayListener
        public void onDisplayRemoved(int i) {
        }

        @Override // android.hardware.display.DisplayManager.DisplayListener
        public void onDisplayChanged(int i) {
            String str;
            if (i == 0 || i == 1) {
                int i2 = Panel.this.castDisplayStates[i];
                int[] iArr = Panel.this.castDisplayStates;
                int castDisplayState = Panel.this.castDisplayState(i);
                iArr[i] = castDisplayState;
                if (i2 != castDisplayState) {
                    String str2 = i == 0 ? "main" : "rear";
                    if (castDisplayState == 2) {
                        str = "on";
                    } else {
                        str = castDisplayState == 1 ? "off" : "state " + castDisplayState;
                    }
                    Log.i("VeilPanel", str2 + " screen " + str);
                }
                if (i == 1 && castDisplayState != 2) {
                    Panel.this.lockRear();
                }
                if (i == 1 && Panel.this.saver != null) {
                    if ((i2 == 2) != (castDisplayState == 2)) {
                        Panel.this.saver.rearChanged(castDisplayState == 2);
                    }
                }
                if (i2 != 0 && i2 != 2 && castDisplayState == 2 && !((KeyguardManager) Panel.this.getSystemService(KeyguardManager.class)).isKeyguardLocked()) {
                    Panel.this.restoreAfterHome();
                }
            }
        }
    };
    private final BroadcastReceiver unlockReceiver = new BroadcastReceiver() { // from class: com.veil.rear.Panel.2
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if ("android.intent.action.USER_PRESENT".equals(intent.getAction())) {
                Log.i("VeilPanel", "unlocked");
                Panel.this.restoreAfterHome();
            }
        }
    };
    private final TouchLock touchLock = new TouchLock(new BooleanSupplier() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda125
        @Override // java.util.function.BooleanSupplier
        public final boolean getAsBoolean() {
            return Panel.this.m201lambda$new$0$comveilrearPanel();
        }
    }, new BooleanSupplier() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda126
        @Override // java.util.function.BooleanSupplier
        public final boolean getAsBoolean() {
            boolean askUnlockPin;
            askUnlockPin = Panel.this.askUnlockPin();
            return askUnlockPin;
        }
    }, new Consumer() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda127
        @Override // java.util.function.Consumer
        public final void accept(Object obj) {
            Panel.this.castHint((String) obj);
        }
    });
    private final Runnable hideCastHint = new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda128
        @Override // java.lang.Runnable
        public final void run() {
            Panel.this.m202lambda$new$1$comveilrearPanel();
        }
    };
    private final Runnable hideStatus = new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda129
        @Override // java.lang.Runnable
        public final void run() {
            Panel.this.m203lambda$new$11$comveilrearPanel();
        }
    };
    final Runnable homePoll = new AnonymousClass4();
    private String unlockShown = "";
    private String trialShown = "";
    private final long[] strayed = new long[3];
    private final Runnable makerAgain = new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda130
        @Override // java.lang.Runnable
        public final void run() {
            Panel.this.m204lambda$new$49$comveilrearPanel();
        }
    };
    private long catalogAt = -1;
    private int rearCamera = 296;
    private float cutShown = 1.0f;
    private float widgetZoom = 1.0f;
    private float widgetFit = 1.0f;
    private int pendingWidgetId = 0;
    private final Runnable widgetStatePoll = new Runnable() { // from class: com.veil.rear.Panel.10
        @Override // java.lang.Runnable
        public void run() {
            if (Panel.this.staticWidget == null || !Panel.this.running || !Panel.this.isStatic()) {
                return;
            }
            Panel.this.publishStaticState();
            Panel.this.handler.postDelayed(this, 1800L);
        }
    };
    private final Set<String> autoBound = new HashSet();
    private String workAsked = "";
    private String widgetLogged = "";
    private final CarWidgetButtons widgetButtons = new CarWidgetButtons();
    private final WidgetWaker waker = new WidgetWaker(this);
    final Runnable refreshPreview = new AnonymousClass13();
    private long restartsSince = -120000;
    private String keeping = "";
    final ExecutorService inputs = Executors.newSingleThreadExecutor();
    private String ownSmallOf = "";

    interface IntChange {
        void on(int i);
    }

    static {
        try {
            HiddenApiBypass.addHiddenApiExemptions("Landroid/view/", "Landroid/window/", "Landroid/os/", "Landroid/hardware/display/");
        } catch (Throwable th) {
        }
        UNLOCKS = String.join("、", UnlockPreviews.ORDER);
    }

    float fw() {
        return 1220.0f;
    }

    float fh() {
        return (fw() * 1324.0f) / 608.0f;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int castDisplayState(int i) {
        Display display = ((DisplayManager) getSystemService(DisplayManager.class)).getDisplay(i);
        if (display == null) {
            return 0;
        }
        return display.getState();
    }

    /* renamed from: lambda$new$0$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ boolean m201lambda$new$0$comveilrearPanel() {
        return this.saver == null || this.saver.fresh();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean askUnlockPin() {
        if (!PinPad.needed(this.prefs) || this.pinPad == null) {
            return false;
        }
        PinPad pinPad = this.pinPad;
        final TouchLock touchLock = this.touchLock;
        Objects.requireNonNull(touchLock);
        pinPad.ask(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda57
            @Override // java.lang.Runnable
            public final void run() {
                TouchLock.this.unlock();
            }
        });
        return true;
    }

    private boolean castLocks() {
        return this.prefs.getBoolean("touchLock", true) || PinPad.needed(this.prefs);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void lockRear() {
        this.touchLock.reset();
        if (this.pinPad != null) {
            this.pinPad.dismiss();
        }
    }

    /* renamed from: lambda$new$1$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m202lambda$new$1$comveilrearPanel() {
        if (this.castHint != null) {
            this.castHint.setVisibility(8);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void castHint(String str) {
        if (this.castHint == null) {
            return;
        }
        this.castHint.setText(str);
        this.castHint.setVisibility(0);
        this.handler.removeCallbacks(this.hideCastHint);
        this.handler.postDelayed(this.hideCastHint, 1600L);
    }

    boolean rearOn() {
        return castDisplayState(1) == 2;
    }

    boolean castDraws() {
        return (!this.running || this.staging || isStatic() || this.widgetMode || this.virtual == null || this.surface == null || this.framer != null) ? false : true;
    }

    void drawCast(boolean z) {
        if (this.virtual != null) {
            this.virtual.setSurface((z && this.surface != null && this.surface.isValid()) ? this.surface : null);
        }
    }

    void saveByMode(boolean z, int i) {
        if (z) {
            if (!castDraws() || boundCarWidgetId() <= 0 || !CarWidgetProfile.supports(castPackage())) {
                return;
            }
            setMode("static");
            this.prefs.edit().putBoolean("saverStatic", true).apply();
            this.status.setText("电量 " + i + "%，已自动转为静态");
            return;
        }
        setMode(CAST_3D);
        this.status.setText("已恢复 3D 投屏");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void restoreAfterHome() {
        if (!this.running || !this.rearHomeRequested) {
            return;
        }
        start();
    }

    File carFile() {
        return new File(getFilesDir(), "car-" + castPackage() + ".png");
    }

    boolean widgetHasPicture() {
        return CarWidgetPhoto.rule(castPackage()) != null;
    }

    private static String ownCarKey(String str) {
        return "ownCar:" + str;
    }

    boolean ownCar() {
        if (License.unlocked) {
            return (!widgetHasPicture() || this.prefs.getBoolean(ownCarKey(castPackage()), false)) && carFile().isFile();
        }
        return false;
    }

    int dp(int i) {
        return Math.round(i * getResources().getDisplayMetrics().density);
    }

    TextView label(String str, int i) {
        int i2;
        if (i >= 20) {
            i2 = 24;
        } else if (i >= 16) {
            i2 = 17;
        } else {
            i2 = 15;
            if (i >= 15) {
                i2 = 16;
            } else if (i < 14) {
                i2 = 13;
                if (i >= 13) {
                    i2 = 14;
                }
            }
        }
        TextView text = this.ui.text(str, i2, i >= 14 ? -1184279 : -7500398);
        if (i >= 20) {
            text.setTypeface(Ui.BOLD);
        }
        text.setPadding(0, dp(i < 20 ? 9 : 16), 0, dp(3));
        this.body.addView(text, new LinearLayout.LayoutParams(-1, -2));
        return text;
    }

    LinearLayout row() {
        LinearLayout row = this.ui.row();
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = dp(6);
        layoutParams.bottomMargin = dp(4);
        this.body.addView(row, layoutParams);
        return row;
    }

    TextView rowButton(LinearLayout linearLayout, String str, Runnable runnable) {
        TextView fit = fit(this.ui.button(str, 0, null, runnable));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, dp(46), 1.0f);
        if (linearLayout.getChildCount() > 0) {
            layoutParams.leftMargin = dp(6);
        }
        linearLayout.addView(fit, layoutParams);
        return fit;
    }

    TextView fit(TextView textView) {
        textView.setPadding(dp(6), 0, dp(6), 0);
        textView.setMinHeight(dp(46));
        textView.setMinimumHeight(dp(46));
        textView.setSingleLine(false);
        textView.setMaxLines(1);
        textView.setAutoSizeTextTypeUniformWithConfiguration(10, 15, 1, 2);
        return textView;
    }

    TextView section(String str) {
        TextView bold = this.ui.bold(str, 17.0f, -1184279);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = dp(22);
        layoutParams.bottomMargin = dp(4);
        this.body.addView(bold, layoutParams);
        return bold;
    }

    void button(LinearLayout linearLayout, String str, Runnable runnable) {
        rowButton(linearLayout, str, runnable);
    }

    LinearLayout card(LinearLayout linearLayout) {
        LinearLayout card = this.ui.card();
        card.setPadding(dp(18), dp(16), dp(18), dp(16));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = dp(14);
        linearLayout.addView(card, layoutParams);
        return card;
    }

    ScrollView pageScroll(LinearLayout linearLayout) {
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(18), dp(12), dp(18), dp(40));
        ScrollView scrollView = new ScrollView(this);
        scrollView.setFillViewport(true);
        scrollView.setClipToPadding(false);
        scrollView.addView(linearLayout, new FrameLayout.LayoutParams(-1, -2));
        scrollView.setVisibility(8);
        return scrollView;
    }

    void pageHeader(LinearLayout linearLayout, String str, String str2, Runnable runnable, String str3, Runnable runnable2) {
        LinearLayout row = this.ui.row();
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = dp(4);
        layoutParams.bottomMargin = dp(8);
        linearLayout.addView(row, layoutParams);
        row.addView(this.ui.small(this.ui.button(str2, 0, null, runnable)), new LinearLayout.LayoutParams(-2, dp(PICK_BACKGROUND)));
        row.addView(this.ui.spacer());
        if (str3 != null) {
            row.addView(this.ui.small(this.ui.button(str3, 0, null, runnable2)), new LinearLayout.LayoutParams(-2, dp(PICK_BACKGROUND)));
        }
        View bold = this.ui.bold(str, 24.0f, -1184279);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams2.topMargin = dp(2);
        layoutParams2.bottomMargin = dp(8);
        linearLayout.addView(bold, layoutParams2);
        linearLayout.addView(this.ui.hline(), new LinearLayout.LayoutParams(-1, dp(1)));
    }

    void showPage(String str) {
        if (!"setup".equals(str)) {
            str = "home";
        }
        this.pageName = str;
        this.setupScroll.setVisibility("setup".equals(str) ? 0 : 8);
        this.homeScroll.setVisibility("home".equals(str) ? 0 : 8);
        this.settingsScroll.setVisibility("settings".equals(str) ? 0 : 8);
        this.advancedScroll.setVisibility("advanced".equals(str) ? 0 : 8);
        if (!"setup".equals(str)) {
            if (!"home".equals(str)) {
                if ("advanced".equals(str)) {
                    updateHome();
                    return;
                }
                return;
            }
            updateHome();
            return;
        }
        buildSetup();
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        if ("settings".equals(this.pageName) || "advanced".equals(this.pageName)) {
            showPage("advanced".equals(this.pageName) ? "settings" : "home");
        } else {
            super.onBackPressed();
        }
    }

    @Override // android.app.Activity
    public void onCreate(Bundle bundle) {
        Log.i("VeilPanel", "create" + (bundle == null ? "" : " again") + (getIntent().getBooleanExtra("quiet", false) ? " quiet" : ""));
        super.onCreate(bundle);
        if (bundle != null) {
            this.pendingWidgetId = bundle.getInt("pendingWidgetId", 0);
            this.bindingCarWidget = bundle.getBoolean("bindingCarWidget");
        }
        Panel panel = active;
        if (panel != null && panel != this) {
            if (panel.canHandOver()) {
                takeOver(panel);
            } else {
                panel.shutdown(false);
            }
        }
        if (getIntent().getBooleanExtra("quiet", false)) {
            this.broughtBack = true;
            this.quiet = true;
            moveTaskToBack(true);
            getIntent().removeExtra("quiet");
        }
        getApplicationContext().registerReceiver(this.unlockReceiver, new IntentFilter("android.intent.action.USER_PRESENT"));
        this.castDisplayStates[0] = castDisplayState(0);
        this.castDisplayStates[1] = castDisplayState(1);
        ((DisplayManager) getSystemService(DisplayManager.class)).registerDisplayListener(this.castDisplayListener, this.handler);
        this.saver = new CastSaver(this);
        active = this;
        this.prefs = getSharedPreferences("published", 0);
        License.resume(this, this.prefs.getBoolean("licenseTest", false));
        License.unlocked = License.ok();
        PresetStore.active(this, this.prefs);
        KeepAlive.applyHidden(this);
        this.width = this.prefs.getInt("cropW", HALF_W);
        this.height = this.prefs.getInt("cropH", REAR_H);
        this.left = this.prefs.getFloat("left", 0.0f);
        this.top = this.prefs.getFloat("top", -64.0f);
        this.prefs.contains("scale");
        this.scale = this.prefs.getFloat("scale", 0.49836066f);
        this.cutY = this.prefs.getInt("cutY", 0);
        this.cutH = this.prefs.getInt("cutH", 0);
        this.mode = CarWidgetProfile.supports(activePreset().pkg) ? this.prefs.getString("mode", "static") : CAST_3D;
        loadView(viewOf(activePreset()));
        this.ui = new Ui(this);
        FrameLayout frameLayout = new FrameLayout(this);
        frameLayout.setBackgroundColor(-16777216);
        this.homeBody = new LinearLayout(this);
        this.settingsBody = new LinearLayout(this);
        this.advancedBody = new LinearLayout(this);
        this.homeScroll = pageScroll(this.homeBody);
        this.settingsScroll = pageScroll(this.settingsBody);
        this.advancedScroll = pageScroll(this.advancedBody);
        this.setupBody = new LinearLayout(this);
        this.setupScroll = pageScroll(this.setupBody);
        frameLayout.addView(this.setupScroll, new FrameLayout.LayoutParams(-1, -1));
        frameLayout.addView(this.homeScroll, new FrameLayout.LayoutParams(-1, -1));
        frameLayout.addView(this.settingsScroll, new FrameLayout.LayoutParams(-1, -1));
        frameLayout.addView(this.advancedScroll, new FrameLayout.LayoutParams(-1, -1));
        setContentView(frameLayout);
        getWindow().setDecorFitsSystemWindows(false);
        getWindow().setNavigationBarColor(0);
        getWindow().setNavigationBarContrastEnforced(false);
        frameLayout.setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda66
            @Override // android.view.View.OnApplyWindowInsetsListener
            public final WindowInsets onApplyWindowInsets(View view, WindowInsets windowInsets) {
                return Panel.this.m208lambda$onCreate$2$comveilrearPanel(view, windowInsets);
            }
        });
        buildHome();
        showPage(this.prefs.getBoolean("setupDone", false) ? "home" : "setup");
        Shizuku.setListener(new Shizuku.Listener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda67
            @Override // com.veil.rear.Shizuku.Listener
            public final void onShizukuChanged() {
                Panel.this.m209lambda$onCreate$3$comveilrearPanel();
            }
        });
        Shizuku.connect(this);
        if (Shizuku.granted()) {
            int i = this.prefs.getInt("lastDisplay", -1);
            this.status.setText(i > 1 ? "Shizuku 已授权 · 上次虚拟屏 " + i : "Shizuku 已授权");
        }
        apply();
        applyMode();
        updateHome();
        Updater.check(this, new Ui(this), ForkJoinPool.commonPool(), new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda68
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m210lambda$onCreate$4$comveilrearPanel();
            }
        });
        if (this.adopted) {
            attach(this.rear);
            this.status.setText("");
            updateHome();
        }
        autoProject();
    }

    /* renamed from: lambda$onCreate$2$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ WindowInsets m208lambda$onCreate$2$comveilrearPanel(View view, WindowInsets windowInsets) {
        Insets insets = windowInsets.getInsets(WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
        view.setPadding(insets.left, insets.top, insets.right, 0);
        ScrollView[] scrollViewArr = {this.setupScroll, this.homeScroll, this.settingsScroll, this.advancedScroll};
        for (int i = 0; i < 4; i++) {
            ScrollView scrollView = scrollViewArr[i];
            scrollView.setClipToPadding(false);
            scrollView.setPadding(scrollView.getPaddingLeft(), scrollView.getPaddingTop(), scrollView.getPaddingRight(), insets.bottom);
        }
        return windowInsets;
    }

    /* renamed from: lambda$onCreate$3$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m209lambda$onCreate$3$comveilrearPanel() {
        if (!Shizuku.alive() && this.running) {
            this.shizukuLost = true;
        } else if (this.shizukuLost && Shizuku.granted()) {
            this.shizukuLost = false;
            if (this.running) {
                recast();
            }
        }
        this.status.setText(Shizuku.granted() ? "Shizuku 已授权" : "请检查 Shizuku 授权");
        autoProject();
        updateHome();
    }

    /* renamed from: lambda$onCreate$4$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m210lambda$onCreate$4$comveilrearPanel() {
        this.updateRequired = true;
        stop();
    }

    void buildHome() {
        this.body = this.homeBody;
        LinearLayout row = this.ui.row();
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = dp(6);
        layoutParams.bottomMargin = dp(4);
        this.body.addView(row, layoutParams);
        Dots.Text text = new Dots.Text(this, 4.1f);
        text.text("VEIL").color(-1184279).red("V");
        text.setPadding(dp(2), dp(8), dp(2), dp(8));
        text.setClickable(true);
        text.setOnClickListener(new View.OnClickListener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda158
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                Panel.this.m156lambda$buildHome$5$comveilrearPanel(view);
            }
        });
        row.addView(text);
        row.addView(this.ui.spacer());
        LinearLayout card = card(this.homeBody);
        LinearLayout row2 = this.ui.row();
        LinearLayout col = this.ui.col();
        card.addView(row2);
        this.homePresetName = this.ui.bold("", 22.0f, -1184279);
        this.homeState = this.ui.medium("", 14.0f, -7500398);
        col.addView(this.homePresetName);
        col.addView(this.homeState);
        col.setOnClickListener(new View.OnClickListener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda159
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                Panel.this.m157lambda$buildHome$7$comveilrearPanel(view);
            }
        });
        row2.addView(col, this.ui.weight(1.0f));
        row2.addView(this.ui.small(this.ui.button("切换应用", 0, null, new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda160
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.showPresetPicker();
            }
        })), new LinearLayout.LayoutParams(-2, dp(PICK_BACKGROUND)));
        buildCar(card);
        this.body = card;
        LinearLayout row3 = row();
        ((LinearLayout.LayoutParams) row3.getLayoutParams()).topMargin = dp(14);
        this.mode3d = rowButton(row3, "3D 投屏", new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda161
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m158lambda$buildHome$8$comveilrearPanel();
            }
        });
        this.modeStatic = rowButton(row3, "静态", new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda162
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m159lambda$buildHome$9$comveilrearPanel();
            }
        });
        this.modeNote = label("", 13);
        this.homePresetDetail = this.ui.sub("取景有改动，还没保存");
        this.homeDetail = this.ui.sub("");
        this.status = this.ui.text("", 14.0f, -7500398);
        this.status.setLineSpacing(0.0f, 1.15f);
        this.ui.add(card, this.homePresetDetail, 8);
        this.ui.add(card, this.homeDetail, 8);
        this.ui.add(card, this.status, 8);
        this.status.setVisibility(8);
        this.status.addTextChangedListener(new TextWatcher() { // from class: com.veil.rear.Panel.3
            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
                String obj = editable.toString();
                if (!obj.isEmpty()) {
                    Log.i("VeilPanel", "status: " + obj);
                }
                Panel.this.handler.removeCallbacks(Panel.this.hideStatus);
                boolean z = obj.isEmpty() || obj.startsWith("Shizuku 已授权") || obj.startsWith("已切换到：");
                boolean matches = obj.matches("(?s).*(失败|无法|请|未|没有|错误).*");
                Panel.this.status.setVisibility((z || !matches) ? 8 : 0);
                if (z || matches) {
                    return;
                }
                Panel.this.handler.postDelayed(Panel.this.hideStatus, 5000L);
            }
        });
        this.actionButton = this.ui.button("开始投屏", 1, null, new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda163
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.onPrimaryAction();
            }
        });
        this.actionButton.setMinHeight(dp(56));
        this.actionButton.setMinimumHeight(dp(56));
        this.actionButton.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda164
            @Override // android.view.View.OnLongClickListener
            public final boolean onLongClick(View view) {
                return Panel.this.m155lambda$buildHome$10$comveilrearPanel(view);
            }
        });
        LinearLayout row4 = this.ui.row();
        this.stopButton = this.ui.button("停止投屏", 0, null, new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda165
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.userStop();
            }
        });
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, dp(56), 1.0f);
        layoutParams2.rightMargin = dp(8);
        row4.addView(this.stopButton, layoutParams2);
        row4.addView(this.actionButton, new LinearLayout.LayoutParams(0, dp(56), 1.0f));
        this.ui.add(card, row4, 16);
        this.body = this.homeBody;
        this.lookBox = new LinearLayout(this);
        this.lookBox.setOrientation(1);
        this.homeBody.addView(this.lookBox, new LinearLayout.LayoutParams(-1, -2));
        buildLook();
        if (this.pendingWidgetId <= 0) {
            dropUnusedWidgets();
        }
        dropHomeCards();
        buildBackground();
        this.handler.post(this.homePoll);
    }

    /* renamed from: lambda$buildHome$5$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m156lambda$buildHome$5$comveilrearPanel(View view) {
        onLogoTap();
    }

    private /* synthetic */ void lambda$buildHome$6() {
        showPage("settings");
    }

    /* renamed from: lambda$buildHome$7$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m157lambda$buildHome$7$comveilrearPanel(View view) {
        showPresetPicker();
    }

    /* renamed from: lambda$buildHome$8$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m158lambda$buildHome$8$comveilrearPanel() {
        setMode(CAST_3D);
    }

    /* renamed from: lambda$buildHome$9$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m159lambda$buildHome$9$comveilrearPanel() {
        setMode("static");
    }

    /* renamed from: lambda$buildHome$10$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ boolean m155lambda$buildHome$10$comveilrearPanel(View view) {
        if (this.running || this.staging) {
            userStop();
            return true;
        }
        return false;
    }

    /* renamed from: lambda$new$11$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m203lambda$new$11$comveilrearPanel() {
        this.status.setVisibility(8);
    }

    private void buildCar(LinearLayout linearLayout) {
        this.carBox = this.ui.col();
        this.ui.add(linearLayout, this.carBox, 12);
        LinearLayout row = this.ui.row();
        LinearLayout col = this.ui.col();
        this.carRange = this.ui.bold("", 32.0f, -1184279);
        this.carFacts = this.ui.text("", 14.0f, -1184279);
        this.carNote = this.ui.text("", 13.0f, -7500398);
        col.addView(this.carRange);
        this.ui.add(col, this.carFacts, 2);
        this.ui.add(col, this.carNote, 4);
        row.addView(col, this.ui.weight(1.0f));
        this.widgetCarPhoto = new ImageView(this);
        this.widgetCarPhoto.setScaleType(ImageView.ScaleType.FIT_CENTER);
        this.widgetCarPhoto.setContentDescription("车图");
        this.widgetCarPhoto.setVisibility(8);
        row.addView(this.widgetCarPhoto, new LinearLayout.LayoutParams(dp(150), dp(92)));
        this.carBox.addView(row);
        this.bindButton = this.ui.button("绑定小组件", 0, null, new Panel$$ExternalSyntheticLambda85(this));
        this.ui.add(this.carBox, this.bindButton, 12);
    }

    private void showCar() {
        Bitmap bitmap;
        String str;
        String str2;
        if (this.carBox == null) {
            return;
        }
        syncMakerCard();
        String castPackage = castPackage();
        boolean z = isStatic() && CarWidgetProfile.supports(castPackage);
        boolean z2 = z && boundCarWidgetId() > 0;
        this.carBox.setVisibility(z ? 0 : 8);
        if (z) {
            if (z2 && (this.widgetCache == null || !this.widgetCache.pkg.equals(castPackage))) {
                this.widgetCache = new CarWidgetCache(this, castPackage);
            }
            JSONObject jSONObject = z2 ? this.widgetCache.data : null;
            if (ownCar()) {
                bitmap = ownCarSmall();
            } else {
                bitmap = z2 ? this.widgetCache.photo : null;
            }
            previewOfficialCar(bitmap);
            fillUnlock();
            if (jSONObject != null) {
                str = jSONObject.optString("updated");
            } else if (z2) {
                str = this.running ? "等待小组件更新，请确认应用已登录并绑定车辆" : "投屏后显示车况";
            } else {
                str = this.pinNote != null ? this.pinNote : "绑定" + castAppName() + "的桌面小组件后显示车况";
            }
            String str3 = castPackage + z2 + String.valueOf(jSONObject) + str;
            if (str3.equals(this.shownCar)) {
                return;
            }
            this.shownCar = str3;
            StringBuilder sb = new StringBuilder();
            JSONArray optJSONArray = jSONObject != null ? jSONObject.optJSONArray("readings") : null;
            for (int i = 0; optJSONArray != null && i < optJSONArray.length(); i++) {
                JSONObject optJSONObject = optJSONArray.optJSONObject(i);
                if (optJSONObject != null) {
                    if (sb.length() > 0) {
                        sb.append("  ·  ");
                    }
                    sb.append("fuel".equals(optJSONObject.optString("icon")) ? "油 " : "电 ").append(optJSONObject.optString("text"));
                }
            }
            String optString = jSONObject == null ? "" : jSONObject.optString("range");
            TextView textView = this.carRange;
            if (!optString.isEmpty()) {
                str2 = optString + (jSONObject.has("gauge") ? "" : " ") + jSONObject.optString("unit", "km");
            }
            textView.setText(str2);
            this.carRange.setVisibility(optString.isEmpty() ? 8 : 0);
            this.carFacts.setText(sb);
            this.carFacts.setVisibility(sb.length() == 0 ? 8 : 0);
            this.carNote.setText(str);
            this.carNote.setVisibility(str.isEmpty() ? 8 : 0);
            this.bindButton.setVisibility(z2 ? 8 : 0);
        }
    }

    /* renamed from: com.veil.rear.Panel$4, reason: invalid class name */
    class AnonymousClass4 implements Runnable {
        AnonymousClass4() {
        }

        @Override // java.lang.Runnable
        public void run() {
            if (Panel.this.shown) {
                Panel.this.updateHome();
            }
            if (Panel.this.homePolls % 5 == 0) {
                Panel.this.watchLicense();
            }
            Panel panel = Panel.this;
            int i = panel.homePolls + 1;
            panel.homePolls = i;
            if (i % 50 == 0 && Panel.this.running && !Panel.this.staging && Panel.this.rear != null && !Panel.this.rearHomeRequested && Shizuku.granted() && !Shizuku.keepAliveRunning()) {
                ExecutorService executorService = Panel.this.worker;
                final Panel panel2 = Panel.this;
                executorService.execute(new Runnable() { // from class: com.veil.rear.Panel$4$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        Panel.this.startRearGuard();
                    }
                });
            }
            Panel.this.handler.postDelayed(this, 600L);
        }
    }

    private void retryLater() {
        if (this.shown || this.retrying || !KeepAlive.enabled(this) || !KeepAlive.wanted(this)) {
            return;
        }
        this.retrying = true;
        this.handler.postDelayed(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda36
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m233lambda$retryLater$12$comveilrearPanel();
            }
        }, LicenseClient.RETRY_MS);
    }

    /* renamed from: lambda$retryLater$12$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m233lambda$retryLater$12$comveilrearPanel() {
        this.retrying = false;
        if (this.closed || this.running || this.shown || !KeepAlive.wanted(this)) {
            return;
        }
        start();
    }

    private void buildSetup() {
        LinearLayout linearLayout;
        String str;
        String str2;
        if (this.setupBody == null) {
            return;
        }
        boolean installed = Shizuku.installed(this);
        boolean alive = Shizuku.alive();
        boolean granted = Shizuku.granted();
        String str3 = installed + "|" + alive + "|" + granted + "|" + this.setupPicked + "|" + activePreset().id + "|" + this.setupNote + "|" + (this.setupPicked && shortcutPinned(castPackage())) + "|" + License.unlocked + "|" + boundCarWidgetId() + "|" + this.setupNoShortcut + "|" + this.pinAsked + "|" + this.pinNote;
        if (!str3.equals(this.setupShown) || this.setupBody.getChildCount() <= 0) {
            this.setupShown = str3;
            this.setupBody.removeAllViews();
            TextView bold = this.ui.bold("开始使用", 28.0f, -1184279);
            bold.setPadding(0, dp(18), 0, dp(4));
            this.setupBody.addView(bold);
            givePermissions();
            LinearLayout linearLayout2 = setupStep("1", "授权 Shizuku", granted ? "已授权" : !installed ? "未安装" : alive ? "未授权" : "未启动", granted, true);
            if (!granted) {
                linearLayout2.addView(this.ui.sub(!installed ? "Veil 通过 Shizuku 把应用放到背屏。" : alive ? "在弹窗里选「始终允许」。" : "打开 Shizuku，按里面的说明启动服务。"));
                this.ui.add(linearLayout2, this.ui.button(!installed ? "下载 Shizuku" : alive ? "授权" : "打开 Shizuku", 1, null, new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda109
                    @Override // java.lang.Runnable
                    public final void run() {
                        Panel.this.setupShizuku();
                    }
                }), 14);
            }
            this.ui.add(linearLayout2, this.ui.sub(granted ? "需要的权限已通过 Shizuku 自动开启，不用再去设置里找。" : "授权后会自动开启需要的权限：桌面快捷方式、锁屏显示、后台弹出界面和悬浮窗。"), 8);
            if (this.setupNote != null && !granted) {
                this.ui.add(linearLayout2, this.ui.sub(this.setupNote), 8);
            }
            LinearLayout linearLayout3 = setupStep("2", "选择应用", this.setupPicked ? activePreset().name : "", this.setupPicked, granted);
            if (granted && this.setupPicked) {
                this.ui.add(linearLayout3, this.ui.option(castAppName(), "", true, new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda112
                    @Override // java.lang.Runnable
                    public final void run() {
                        Panel.lambda$buildSetup$13();
                    }
                }), 8);
                TextView medium = this.ui.medium("重新选择", 14.0f, -7500398);
                medium.setPadding(0, dp(12), 0, dp(8));
                medium.setOnClickListener(new View.OnClickListener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda113
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        Panel.this.m164lambda$buildSetup$14$comveilrearPanel(view);
                    }
                });
                this.ui.add(linearLayout3, medium, 4);
            } else if (granted) {
                appOptions(linearLayout3, false, new Consumer() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda114
                    @Override // java.util.function.Consumer
                    public final void accept(Object obj) {
                        Panel.this.m165lambda$buildSetup$15$comveilrearPanel((PresetStore.Preset) obj);
                    }
                }, new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda115
                    @Override // java.lang.Runnable
                    public final void run() {
                        Panel.this.m166lambda$buildSetup$16$comveilrearPanel();
                    }
                });
            }
            boolean z = granted && this.setupPicked;
            boolean isStatic = isStatic();
            boolean z2 = z && (!isStatic ? !shortcutPinned(castPackage()) : boundCarWidgetId() <= 0);
            boolean z3 = z && !(isStatic && z2);
            if (z3) {
                String str4 = isStatic ? "绑定官方小组件" : "创建桌面快捷方式";
                if (z2) {
                    str2 = "已创建";
                } else if (this.setupNoShortcut) {
                    str2 = "已跳过";
                } else {
                    str = "";
                    linearLayout = setupStep("3", str4, str, z2, true);
                }
                str = str2;
                linearLayout = setupStep("3", str4, str, z2, true);
            } else {
                linearLayout = null;
            }
            if (z3 && isStatic) {
                this.ui.add(linearLayout, this.ui.sub("没能自动绑定「" + shortcutLabel(castPackage()) + "」的桌面小组件，请手动绑定一次。"), 8);
                this.ui.add(linearLayout, this.ui.button("绑定小组件", !this.setupNoShortcut ? 1 : 0, null, new Panel$$ExternalSyntheticLambda85(this)), 14);
                if (this.pinNote != null) {
                    this.ui.add(linearLayout, this.ui.sub(this.pinNote), 8);
                }
                if (!this.setupNoShortcut) {
                    this.ui.add(linearLayout, this.ui.button("暂不绑定", 0, null, new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda116
                        @Override // java.lang.Runnable
                        public final void run() {
                            Panel.this.m167lambda$buildSetup$17$comveilrearPanel();
                        }
                    }), 8);
                }
            } else if (z3) {
                this.ui.add(linearLayout, this.ui.sub("背屏投的就是「" + shortcutLabel(castPackage()) + "」本身。在主屏直接点它原来的图标，会和背屏冲突，背屏画面会被抢走。\n以后在主屏请用这个快捷方式打开：Veil 会先处理好背屏，用完离开后自动回到背屏。"), 8);
                if (!z2) {
                    this.ui.add(linearLayout, this.ui.button(this.pinAsked ? "重新创建" : "创建快捷方式", !this.setupNoShortcut ? 1 : 0, null, new Panel$$ExternalSyntheticLambda80(this)), 14);
                    if (this.pinNote != null) {
                        this.ui.add(linearLayout, this.ui.sub(this.pinNote), 8);
                    }
                    if (this.pinAsked) {
                        this.ui.add(linearLayout, this.ui.button("手动开启权限", 0, null, new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda117
                            @Override // java.lang.Runnable
                            public final void run() {
                                Panel.this.openShortcutPermission();
                            }
                        }), 8);
                    }
                    if (!this.setupNoShortcut) {
                        this.ui.add(linearLayout, this.ui.button("暂不创建", 0, null, new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda118
                            @Override // java.lang.Runnable
                            public final void run() {
                                Panel.this.m168lambda$buildSetup$18$comveilrearPanel();
                            }
                        }), 8);
                    }
                }
            }
            boolean z4 = z && (z2 || this.setupNoShortcut);
            LinearLayout linearLayout4 = setupStep(z3 ? "4" : "3", "投到背屏", "", false, z4);
            if (z4) {
                this.ui.add(linearLayout4, this.ui.sub("投屏后，点背屏右上角的时间可以返回系统背屏；重新亮屏或解锁时会自动回来。"), 8);
            }
            TextView button = this.ui.button("开始投屏", 1, null, new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda110
                @Override // java.lang.Runnable
                public final void run() {
                    Panel.this.m169lambda$buildSetup$19$comveilrearPanel();
                }
            });
            if (z4) {
                backgroundToggles(linearLayout4);
            }
            this.ui.enable(button, z4);
            this.ui.add(linearLayout4, button, 18);
            TextView medium2 = this.ui.medium("遇到问题？上报日志", 14.0f, -7500398);
            medium2.setGravity(17);
            medium2.setPadding(0, dp(16), 0, dp(16));
            medium2.setOnClickListener(new View.OnClickListener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda111
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    Panel.this.m170lambda$buildSetup$20$comveilrearPanel(view);
                }
            });
            this.ui.add(this.setupBody, medium2, 8);
        }
    }

    static /* synthetic */ void lambda$buildSetup$13() {
    }

    /* renamed from: lambda$buildSetup$14$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m164lambda$buildSetup$14$comveilrearPanel(View view) {
        this.setupPicked = false;
        buildSetup();
    }

    /* renamed from: lambda$buildSetup$15$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m165lambda$buildSetup$15$comveilrearPanel(PresetStore.Preset preset) {
        this.setupPicked = true;
        this.pinAsked = false;
        this.setupNoShortcut = false;
        this.pinNote = null;
        this.autoBound.remove(preset.pkg);
        m194lambda$handleDebugCommand$171$comveilrearPanel(preset.id);
        buildSetup();
    }

    /* renamed from: lambda$buildSetup$16$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m166lambda$buildSetup$16$comveilrearPanel() {
        this.setupShown = null;
        buildSetup();
    }

    /* renamed from: lambda$buildSetup$17$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m167lambda$buildSetup$17$comveilrearPanel() {
        this.setupNoShortcut = true;
        buildSetup();
    }

    /* renamed from: lambda$buildSetup$18$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m168lambda$buildSetup$18$comveilrearPanel() {
        this.setupNoShortcut = true;
        buildSetup();
    }

    /* renamed from: lambda$buildSetup$19$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m169lambda$buildSetup$19$comveilrearPanel() {
        this.prefs.edit().putBoolean("setupDone", true).apply();
        buildBackground();
        showPage("home");
        this.autoProjected = true;
        castByUser(new Panel$$ExternalSyntheticLambda1(this));
    }

    /* renamed from: lambda$buildSetup$20$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m170lambda$buildSetup$20$comveilrearPanel(View view) {
        LogReport.ask(this);
    }

    private void appOptions(LinearLayout linearLayout, boolean z, final Consumer<PresetStore.Preset> consumer, final Runnable runnable) {
        HashSet hashSet = new HashSet();
        Iterator<ResolveInfo> it = getPackageManager().queryIntentActivities(new Intent("android.intent.action.MAIN").addCategory("android.intent.category.LAUNCHER"), 0).iterator();
        while (it.hasNext()) {
            hashSet.add(it.next().activityInfo.packageName);
        }
        ArrayList arrayList = new ArrayList();
        int i = 0;
        for (final PresetStore.Preset preset : PresetStore.apps(this, this.prefs)) {
            if (hashSet.contains(preset.pkg)) {
                i++;
                boolean z2 = z && preset.pkg.equals(castPackage());
                final boolean z3 = (License.unlocked || CarWidgetProfile.supports(preset.pkg)) ? false : true;
                this.ui.add(linearLayout, this.ui.option(appName(preset), z3 ? "只支持 3D，需要激活完整版" : "", z2, new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda144
                    @Override // java.lang.Runnable
                    public final void run() {
                        Panel.this.m138lambda$appOptions$21$comveilrearPanel(z3, consumer, preset);
                    }
                }), 8);
            } else {
                arrayList.add(preset);
            }
        }
        if (i == 0) {
            this.ui.add(linearLayout, this.ui.sub("手机上没有找到支持的车控应用，请先安装并登录。"), 8);
        }
        if (arrayList.isEmpty()) {
            return;
        }
        TextView medium = this.ui.medium(this.allApps ? "收起" : "查看其他支持的品牌（" + arrayList.size() + "）", 14.0f, -7500398);
        medium.setPadding(0, dp(12), 0, dp(8));
        medium.setOnClickListener(new View.OnClickListener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda145
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                Panel.this.m139lambda$appOptions$22$comveilrearPanel(runnable, view);
            }
        });
        this.ui.add(linearLayout, medium, 4);
        if (this.allApps) {
            Iterator it2 = arrayList.iterator();
            while (it2.hasNext()) {
                LinearLayout option = this.ui.option(appName((PresetStore.Preset) it2.next()), "未安装", false, new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda146
                    @Override // java.lang.Runnable
                    public final void run() {
                        Panel.lambda$appOptions$23();
                    }
                });
                this.ui.enable(option, false);
                this.ui.add(linearLayout, option, 8);
            }
        }
    }

    /* renamed from: lambda$appOptions$21$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m138lambda$appOptions$21$comveilrearPanel(boolean z, Consumer consumer, PresetStore.Preset preset) {
        if (!z) {
            consumer.accept(preset);
        } else {
            showUnlock();
        }
    }

    /* renamed from: lambda$appOptions$22$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m139lambda$appOptions$22$comveilrearPanel(Runnable runnable, View view) {
        this.allApps = !this.allApps;
        runnable.run();
    }

    static /* synthetic */ void lambda$appOptions$23() {
    }

    void showUnlock() {
        if (this.unlockSheet == null || !this.unlockSheet.isShowing()) {
            LinearLayout col = this.ui.col();
            final Dialog sheet = sheet(col, "激活完整版");
            this.unlockSheet = sheet;
            this.ui.add(col, this.ui.text(UNLOCKS, 14.0f, -7500398), 8);
            final EditText field = this.ui.field("设备标识", License.saved(this));
            field.setInputType(528401);
            field.setImeOptions(-2147483642);
            field.setFilters(new InputFilter[]{new InputFilter.LengthFilter(32)});
            this.ui.add(col, field, 14);
            final TextView text = this.ui.text(License.problem, 14.0f, -1026226);
            text.setVisibility(License.problem.isEmpty() ? 8 : 0);
            this.ui.add(col, text, 8);
            this.ui.add(col, this.ui.text("本版本为完整功能，无需激活。", 13.0f, -7500398), 8);
            TextView medium = this.ui.medium("完整功能已解锁", 14.0f, -1184279);
            medium.setPadding(0, dp(10), 0, dp(6));
            medium.setOnClickListener(new View.OnClickListener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda55
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    Panel.this.m247lambda$showUnlock$24$comveilrearPanel(view);
                }
            });
            this.ui.add(col, medium, 4);
            final TextView button = this.ui.button("激活", 1, null, null);
            button.setOnClickListener(new View.OnClickListener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda56
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    Panel.this.m250lambda$showUnlock$27$comveilrearPanel(text, field, button, sheet, view);
                }
            });
            Ui ui = this.ui;
            Objects.requireNonNull(sheet);
            sheetRow(col, ui.button("取消", 0, null, new LogReport$$ExternalSyntheticLambda1(sheet)), button);
            sheet.show();
        }
    }

    /* renamed from: lambda$showUnlock$24$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m247lambda$showUnlock$24$comveilrearPanel(View view) {
        openShop();
    }

    /* renamed from: lambda$showUnlock$27$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m250lambda$showUnlock$27$comveilrearPanel(final TextView textView, EditText editText, final TextView textView2, final Dialog dialog, View view) {
        if (!Shizuku.granted()) {
            textView.setText("请先启动并授权 Shizuku");
            textView.setVisibility(0);
            return;
        }
        final String obj = editText.getText().toString();
        this.ui.enable(textView2, false);
        textView2.setText("正在激活…");
        textView.setVisibility(8);
        new Thread(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m249lambda$showUnlock$26$comveilrearPanel(obj, dialog, textView2, textView);
            }
        }, "activate").start();
    }

    /* renamed from: lambda$showUnlock$26$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m249lambda$showUnlock$26$comveilrearPanel(String str, final Dialog dialog, final TextView textView, final TextView textView2) {
        final String activate = License.activate(this, str);
        this.handler.post(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda49
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m248lambda$showUnlock$25$comveilrearPanel(activate, dialog, textView, textView2);
            }
        });
    }

    /* renamed from: lambda$showUnlock$25$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m248lambda$showUnlock$25$comveilrearPanel(String str, Dialog dialog, TextView textView, TextView textView2) {
        if (isFinishing() || isDestroyed()) {
            return;
        }
        if (str == null) {
            syncUnlock();
            dialog.dismiss();
            Toast.makeText(this, "已激活，全部功能已解锁", 0).show();
        } else {
            this.ui.enable(textView, true);
            textView.setText("激活");
            textView2.setText(str);
            textView2.setVisibility(0);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void openShop() {
        try {
            startActivity(new Intent("android.intent.action.VIEW", Uri.parse(SHOP)));
        } catch (RuntimeException e) {
            Toast.makeText(this, "打不开浏览器，请手动访问 https://wzyp.cn/shop/C6U21XEL", 1).show();
        }
    }

    private void buildUnlockCard() {
        LinearLayout card = card(this.lookBox);
        LinearLayout row = this.ui.row();
        row.addView(this.ui.medium("完整版", 16.0f, -1184279), this.ui.weight(1.0f));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, dp(PICK_BACKGROUND));
        layoutParams.rightMargin = dp(8);
        row.addView(this.ui.small(this.ui.button("购买", 0, null, new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda150
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.openShop();
            }
        })), layoutParams);
        row.addView(this.ui.small(this.ui.button("激活", 1, null, new Panel$$ExternalSyntheticLambda119(this))), new LinearLayout.LayoutParams(-2, dp(PICK_BACKGROUND)));
        card.addView(row, new LinearLayout.LayoutParams(-1, -2));
        this.ui.add(card, this.ui.text(UNLOCKS, 13.0f, -7500398), 8);
        HorizontalScrollView horizontalScrollView = new HorizontalScrollView(this);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        this.unlockRow = this.ui.row();
        horizontalScrollView.addView(this.unlockRow);
        this.ui.add(card, horizontalScrollView, 12);
        this.unlockShown = "";
        fillUnlock();
    }

    private void fillUnlock() {
        if (this.unlockRow == null) {
            return;
        }
        CarWidgetCache carWidgetCache = (this.widgetCache == null || !this.widgetCache.pkg.equals(castPackage())) ? null : this.widgetCache;
        final Bitmap bitmap = carWidgetCache != null ? carWidgetCache.photo : null;
        final ArrayList arrayList = new ArrayList();
        if (carWidgetCache != null) {
            for (CarWidgetButtons.Button button : carWidgetCache.buttons) {
                if (button.icon != null) {
                    arrayList.add(button.icon);
                }
            }
        }
        final String str = castPackage() + "|" + (bitmap == null ? 0 : System.identityHashCode(bitmap)) + "|" + arrayList.size();
        if (str.equals(this.unlockShown)) {
            return;
        }
        this.unlockShown = str;
        final String optString = (carWidgetCache == null || carWidgetCache.data == null || carWidgetCache.data.has("gauge")) ? "" : carWidgetCache.data.optString("range");
        final LinearLayout linearLayout = this.unlockRow;
        new Thread(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda87
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m191lambda$fillUnlock$31$comveilrearPanel(bitmap, optString, arrayList, linearLayout, str);
            }
        }, "unlock previews").start();
    }

    /* renamed from: lambda$fillUnlock$31$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m191lambda$fillUnlock$31$comveilrearPanel(Bitmap bitmap, String str, List list, final LinearLayout linearLayout, final String str2) {
        final Map<String, Bitmap> draw = UnlockPreviews.draw(this, bitmap == null ? null : StaticView.trim(bitmap), str, list);
        this.handler.post(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda100
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m190lambda$fillUnlock$30$comveilrearPanel(linearLayout, str2, draw);
            }
        });
    }

    /* renamed from: lambda$fillUnlock$30$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m190lambda$fillUnlock$30$comveilrearPanel(final LinearLayout linearLayout, String str, Map map) {
        if (linearLayout != this.unlockRow || !str.equals(this.unlockShown)) {
            return;
        }
        linearLayout.removeAllViews();
        map.forEach(new BiConsumer() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda26
            @Override // java.util.function.BiConsumer
            public final void accept(Object obj, Object obj2) {
                Panel.this.m189lambda$fillUnlock$29$comveilrearPanel(linearLayout, (String) obj, (Bitmap) obj2);
            }
        });
    }

    /* renamed from: lambda$fillUnlock$29$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m189lambda$fillUnlock$29$comveilrearPanel(LinearLayout linearLayout, final String str, final Bitmap bitmap) {
        ImageView tile = tile(linearLayout, "预览：", str, 124, 78, new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda28
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m188lambda$fillUnlock$28$comveilrearPanel(str, bitmap);
            }
        });
        tile.setImageBitmap(bitmap);
        if ("3D 投屏".equals(str)) {
            ViewGroup viewGroup = (ViewGroup) tile.getParent();
            ViewGroup.LayoutParams layoutParams = tile.getLayoutParams();
            viewGroup.removeView(tile);
            viewGroup.addView(moving(tile), 0, layoutParams);
        }
    }

    private FrameLayout moving(ImageView imageView) {
        FrameLayout frameLayout = new FrameLayout(this);
        frameLayout.setBackground(this.ui.round(-14277079, 0, 6.0f));
        frameLayout.setClipToOutline(true);
        frameLayout.addView(imageView, new FrameLayout.LayoutParams(-1, -1));
        frameLayout.addView(new LoopVideo(this, "unlock-3d.mp4"), new FrameLayout.LayoutParams(-1, -1));
        return frameLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: showUnlockPreview, reason: merged with bridge method [inline-methods] */
    public void m188lambda$fillUnlock$28$comveilrearPanel(String str, Bitmap bitmap) {
        LinearLayout col = this.ui.col();
        final Dialog sheet = sheet(col, str);
        ImageView imageView = new ImageView(this);
        imageView.setScaleType(ImageView.ScaleType.FIT_XY);
        imageView.setBackground(this.ui.round(-14277079, 0, 6.0f));
        imageView.setClipToOutline(true);
        imageView.setImageBitmap(bitmap);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, ((Math.min(getResources().getDisplayMetrics().widthPixels - dp(32), dp(360)) - dp(36)) * 286) / 452);
        layoutParams.topMargin = dp(14);
        View view = imageView;
        if ("3D 投屏".equals(str)) {
            view = moving(imageView);
        }
        col.addView(view, layoutParams);
        Ui ui = this.ui;
        Objects.requireNonNull(sheet);
        sheetRow(col, ui.button("关闭", 0, null, new LogReport$$ExternalSyntheticLambda1(sheet)), this.ui.button("激活", 1, null, new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda137
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m251lambda$showUnlockPreview$32$comveilrearPanel(sheet);
            }
        }));
        sheet.show();
    }

    /* renamed from: lambda$showUnlockPreview$32$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m251lambda$showUnlockPreview$32$comveilrearPanel(Dialog dialog) {
        dialog.dismiss();
        showUnlock();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void watchLicense() {
        License.maintain(this);
        syncUnlock();
        if (this.running && isStatic()) {
            Trial.maintain(this, new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda33
                @Override // java.lang.Runnable
                public final void run() {
                    Panel.this.m264lambda$watchLicense$33$comveilrearPanel();
                }
            });
        }
        syncTrial();
    }

    /* renamed from: lambda$watchLicense$33$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m264lambda$watchLicense$33$comveilrearPanel() {
        this.handler.post(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda40
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.syncTrial();
            }
        });
    }

    private String trialState() {
        if (License.unlocked) {
            return "";
        }
        if (!Trial.running(this)) {
            return "over";
        }
        return "on " + (Trial.ends(this) / 3600000);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void syncTrial() {
        if (this.trialShown.equals(trialState())) {
            return;
        }
        if (!Trial.open(this)) {
            this.chargePreview = false;
        }
        buildLook();
        applyMode();
        if (this.staticView != null) {
            this.staticView.chargeSwitched();
        }
        reloadStatic();
    }

    private void syncUnlock() {
        boolean ok = License.ok();
        if (ok != License.unlocked) {
            if (!ok && !License.refused()) {
                return;
            }
            if (!ok && this.framer != null) {
                endFraming();
            }
            if (!ok) {
                this.chargePreview = false;
            }
            License.unlocked = ok;
            Log.i("VeilLicense", "unlocked " + ok);
            rebuildSettings();
            applyMode();
            if (this.staticView != null) {
                this.staticView.chargeSwitched();
            }
            reloadStatic();
            this.setupShown = null;
            updateHome();
        }
    }

    private LinearLayout setupStep(String str, String str2, String str3, boolean z, boolean z2) {
        LinearLayout card = card(this.setupBody);
        LinearLayout row = this.ui.row();
        row.addView(this.ui.mono(str, 17.0f, z ? -1184279 : -7500398), new LinearLayout.LayoutParams(dp(28), -2));
        row.addView(this.ui.bold(str2, 19.0f, -1184279), this.ui.weight(1.0f));
        if (!str3.isEmpty()) {
            row.addView(this.ui.medium((z ? "✓ " : "") + str3, 14.0f, z ? -1184279 : -7500398));
        }
        card.addView(row);
        card.setAlpha(z2 ? 1.0f : 0.45f);
        return card;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setupShizuku() {
        try {
            if (!Shizuku.installed(this)) {
                startActivity(new Intent("android.intent.action.VIEW", Uri.parse("https://shizuku.rikka.app/zh-hans/download/")));
            } else if (Shizuku.connect(this)) {
                this.setupNote = Shizuku.requestPermission(this);
            } else {
                startActivity(getPackageManager().getLaunchIntentForPackage("moe.shizuku.privileged.api"));
            }
        } catch (RuntimeException e) {
            this.setupNote = "无法打开，请手动打开 Shizuku";
        }
        buildSetup();
    }

    private void buildBackground() {
        if (this.backgroundBox == null) {
            this.backgroundBox = card(this.homeBody);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.topMargin = dp(14);
            this.homeBody.addView(this.ui.button("上报日志", 0, null, new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda64
                @Override // java.lang.Runnable
                public final void run() {
                    Panel.this.m147lambda$buildBackground$34$comveilrearPanel();
                }
            }), layoutParams);
            TextView text = this.ui.text("Veil · 光幕", 13.0f, -7500398);
            text.setGravity(17);
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams2.topMargin = dp(20);
            layoutParams2.bottomMargin = dp(8);
            this.homeBody.addView(text, layoutParams2);
        }
        this.backgroundBox.removeAllViews();
        backgroundToggle(this.backgroundBox, "自动投屏", "打开 Veil 就开始投屏", this.prefs.getBoolean(AUTO_CAST, true), new Consumer() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda65
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                Panel.this.m148lambda$buildBackground$35$comveilrearPanel((Boolean) obj);
            }
        });
        backgroundToggles(this.backgroundBox);
        flush(this.backgroundBox);
        this.pinBox = this.ui.col();
        this.backgroundBox.addView(this.pinBox, new LinearLayout.LayoutParams(-1, -2));
        buildPin();
    }

    /* renamed from: lambda$buildBackground$34$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m147lambda$buildBackground$34$comveilrearPanel() {
        LogReport.ask(this);
    }

    /* renamed from: lambda$buildBackground$35$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m148lambda$buildBackground$35$comveilrearPanel(Boolean bool) {
        this.prefs.edit().putBoolean(AUTO_CAST, bool.booleanValue()).apply();
    }

    private static void flush(LinearLayout linearLayout) {
        if (linearLayout.getChildCount() > 0) {
            ((LinearLayout.LayoutParams) linearLayout.getChildAt(0).getLayoutParams()).topMargin = 0;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildPin() {
        if (this.pinBox == null) {
            return;
        }
        this.pinBox.removeAllViews();
        boolean on = PinPad.on(this.prefs);
        backgroundToggle(this.pinBox, "操作密码", "", on, new Consumer() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda104
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                Panel.this.m161lambda$buildPin$36$comveilrearPanel((Boolean) obj);
            }
        });
        if (on) {
            int i = this.prefs.getInt("pinKeep", 5);
            LinearLayout row = this.ui.row();
            row.addView(this.ui.text("输对后免密", 14.0f, -7500398), this.ui.weight(1.0f));
            TextView medium = this.ui.medium("修改密码", 14.0f, -1184279);
            medium.setPadding(dp(12), dp(8), 0, dp(8));
            medium.setOnClickListener(new View.OnClickListener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda105
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    Panel.this.m162lambda$buildPin$37$comveilrearPanel(view);
                }
            });
            row.addView(medium);
            this.ui.add(this.pinBox, row, 8);
            LinearLayout row2 = this.ui.row();
            int[] iArr = {0, 1, 5, 30};
            for (int i2 = 0; i2 < 4; i2++) {
                final int i3 = iArr[i2];
                LinearLayout.LayoutParams weight = this.ui.weight(1.0f);
                if (i3 > 0) {
                    weight.leftMargin = dp(8);
                }
                TextView button = this.ui.button(i3 == 0 ? "每次" : i3 + " 分钟", i3 == i ? 1 : 0, null, new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda106
                    @Override // java.lang.Runnable
                    public final void run() {
                        Panel.this.m163lambda$buildPin$38$comveilrearPanel(i3);
                    }
                });
                button.setPadding(0, 0, 0, 0);
                button.setTextSize(15.0f);
                row2.addView(button, weight);
            }
            this.ui.add(this.pinBox, row2, 4);
        }
    }

    /* renamed from: lambda$buildPin$36$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m161lambda$buildPin$36$comveilrearPanel(Boolean bool) {
        if (!bool.booleanValue()) {
            PinPad.set(this.prefs, null);
            lockRear();
            this.handler.post(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda143
                @Override // java.lang.Runnable
                public final void run() {
                    Panel.this.buildPin();
                }
            });
            return;
        }
        editPin();
    }

    /* renamed from: lambda$buildPin$37$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m162lambda$buildPin$37$comveilrearPanel(View view) {
        editPin();
    }

    /* renamed from: lambda$buildPin$38$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m163lambda$buildPin$38$comveilrearPanel(int i) {
        this.prefs.edit().putInt("pinKeep", i).apply();
        PinPad.forget();
        buildPin();
    }

    private void editPin() {
        LinearLayout col = this.ui.col();
        final Dialog sheet = sheet(col, "设置操作密码");
        final EditText field = this.ui.field("4 位数字", "");
        field.setInputType(18);
        field.setFilters(new InputFilter[]{new InputFilter.LengthFilter(4)});
        this.ui.add(col, field, 14);
        this.ui.add(col, this.ui.text("忘记密码时，在这里关掉再重新设置。", 13.0f, -7500398), 10);
        this.ui.add(col, this.ui.button("保存", 1, null, new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda14
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m178lambda$editPin$39$comveilrearPanel(field, sheet);
            }
        }), 16);
        sheet.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda15
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                Panel.this.m179lambda$editPin$40$comveilrearPanel(dialogInterface);
            }
        });
        sheet.show();
    }

    /* renamed from: lambda$editPin$39$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m178lambda$editPin$39$comveilrearPanel(EditText editText, Dialog dialog) {
        String obj = editText.getText().toString();
        if (!obj.matches("[0-9]{4}")) {
            editText.setError("请输入 4 位数字");
            return;
        }
        PinPad.set(this.prefs, obj);
        lockRear();
        dialog.dismiss();
    }

    /* renamed from: lambda$editPin$40$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m179lambda$editPin$40$comveilrearPanel(DialogInterface dialogInterface) {
        buildPin();
    }

    private void backgroundToggles(LinearLayout linearLayout) {
        backgroundToggle(linearLayout, "后台保活", "关闭 Veil 后继续投屏", KeepAlive.enabled(this), new Consumer() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda91
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                Panel.this.m145lambda$backgroundToggles$42$comveilrearPanel((Boolean) obj);
            }
        });
        backgroundToggle(linearLayout, "在最近任务中隐藏", "", KeepAlive.hidden(this), new Consumer() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda92
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                Panel.this.m146lambda$backgroundToggles$43$comveilrearPanel((Boolean) obj);
            }
        });
    }

    /* renamed from: lambda$backgroundToggles$42$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m145lambda$backgroundToggles$42$comveilrearPanel(final Boolean bool) {
        this.prefs.edit().putBoolean("keepAlive", bool.booleanValue()).apply();
        if (!bool.booleanValue()) {
            KeepAlive.stop(this);
        } else if (this.running) {
            KeepAlive.start(this);
        }
        this.worker.execute(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m144lambda$backgroundToggles$41$comveilrearPanel(bool);
            }
        });
    }

    /* renamed from: lambda$backgroundToggles$41$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m144lambda$backgroundToggles$41$comveilrearPanel(Boolean bool) {
        if (Shizuku.granted()) {
            KeepAlive.allow(getApplicationContext(), bool.booleanValue());
        }
    }

    /* renamed from: lambda$backgroundToggles$43$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m146lambda$backgroundToggles$43$comveilrearPanel(Boolean bool) {
        this.prefs.edit().putBoolean("hideRecents", bool.booleanValue()).apply();
        KeepAlive.applyHidden(this);
    }

    private void backgroundToggle(LinearLayout linearLayout, String str, String str2, boolean z, final Consumer<Boolean> consumer) {
        LinearLayout row = this.ui.row();
        LinearLayout col = this.ui.col();
        col.addView(this.ui.medium(str, 16.0f, -1184279));
        if (!str2.isEmpty()) {
            col.addView(this.ui.text(str2, 13.0f, -7500398));
        }
        row.addView(col, this.ui.weight(1.0f));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.leftMargin = dp(14);
        final Ui.Toggle toggle = this.ui.toggle(z, str, new Ui.Toggle.Listener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda138
            @Override // com.veil.rear.Ui.Toggle.Listener
            public final void changed(Ui.Toggle toggle2, boolean z2) {
                consumer.accept(Boolean.valueOf(z2));
            }
        });
        row.addView(toggle, layoutParams);
        col.setOnClickListener(new View.OnClickListener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda139
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                toggle.performClick();
            }
        });
        this.ui.add(linearLayout, row, 14);
    }

    void userStop() {
        Log.i("VeilPanel", "the user ends the cast");
        KeepAlive.wanted(this, false);
        stop();
        this.status.setText("已停止投屏");
        updateHome();
    }

    static void pictureStrayed() {
        final Panel panel = active;
        if (panel != null) {
            panel.handler.post(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda131
                @Override // java.lang.Runnable
                public final void run() {
                    Panel.lambda$pictureStrayed$46(Panel.this);
                }
            });
        }
    }

    static /* synthetic */ void lambda$pictureStrayed$46(Panel panel) {
        long elapsedRealtime = SystemClock.elapsedRealtime();
        if (panel.running && !panel.staging && panel == active) {
            if (panel.strayed[0] != 0 && elapsedRealtime - panel.strayed[0] < 120000) {
                Log.w("VeilPanel", "picture on the main display again, left alone");
                return;
            }
            panel.strayed[0] = panel.strayed[1];
            panel.strayed[1] = panel.strayed[2];
            panel.strayed[2] = elapsedRealtime;
            Log.w("VeilPanel", "picture on the main display, casting again");
            panel.recast();
        }
    }

    private void recast() {
        stop();
        this.handler.postDelayed(new Panel$$ExternalSyntheticLambda1(this), 500L);
    }

    void buildLook() {
        this.lookBox.removeAllViews();
        this.body = this.lookBox;
        this.castBox = null;
        this.shortcutButton = null;
        this.staticBox = null;
        this.carRow = null;
        this.makerTile = null;
        this.unlockRow = null;
        if (this.backgroundsUnlocked != License.unlocked || !this.trialShown.equals(trialState())) {
            this.backgroundsUnlocked = License.unlocked;
            this.trialShown = trialState();
            if (this.backgroundCard != null && this.backgroundCard.getParent() != null) {
                ((ViewGroup) this.backgroundCard.getParent()).removeView(this.backgroundCard);
            }
            this.backgroundCard = null;
        }
        if (License.unlocked) {
            if (CarWidgetProfile.supports(castPackage())) {
                buildStaticBox();
            }
            buildCastBox();
        } else {
            if (CarWidgetProfile.supports(castPackage())) {
                buildFreeBackgrounds();
            }
            buildUnlockCard();
        }
        buildMakerCard();
    }

    private void dropHomeCards() {
        SharedPreferences.Editor editor = null;
        for (String str : this.prefs.getAll().keySet()) {
            if (str.startsWith("homeWidget:")) {
                if (editor == null) {
                    editor = this.prefs.edit();
                }
                editor.remove(str);
            }
        }
        if (editor == null) {
            return;
        }
        new AppWidgetHost(this, 17241).deleteHost();
        editor.apply();
    }

    /* renamed from: com.veil.rear.Panel$5, reason: invalid class name */
    class AnonymousClass5 implements View.OnTouchListener {
        float lastX;
        float lastY;

        /* renamed from: com.veil.rear.Panel$5$1, reason: invalid class name */
        class AnonymousClass1 extends AppWidgetHostView {
            AnonymousClass1(Context context) {
                super(context);
            }

            @Override // android.appwidget.AppWidgetHostView
            public void updateAppWidget(RemoteViews remoteViews) {
                super.updateAppWidget(remoteViews);
                if (remoteViews == null) {
                    return;
                }
                Panel.this.makerFilled = true;
                AnonymousClass5.this.val$wait.setVisibility(8);
                setVisibility(0);
            }
        }

        AnonymousClass5() {
        }

        @Override // android.view.View.OnTouchListener
        public boolean onTouch(View view, MotionEvent motionEvent) {
            view.getParent().requestDisallowInterceptTouchEvent(true);
            if (Panel.this.picking) {
                Panel.this.pickTouch(view, motionEvent);
                return true;
            }
            if (motionEvent.getAction() == 2) {
                float width = 904.0f / view.getWidth();
                if (Panel.this.widgetMode) {
                    Panel.this.widgetX += (motionEvent.getX() - this.lastX) * width;
                    Panel.this.widgetY += (motionEvent.getY() - this.lastY) * width;
                    Panel.this.applyWidgetPlacement(true);
                    this.lastX = motionEvent.getX();
                    this.lastY = motionEvent.getY();
                    return true;
                }
                Panel.this.left += (motionEvent.getX() - this.lastX) * width;
                Panel.this.top += (motionEvent.getY() - this.lastY) * width;
                Panel.this.apply();
            }
            this.lastX = motionEvent.getX();
            this.lastY = motionEvent.getY();
            return true;
        }
    }

    private void buildMakerCard() {
        this.makerCard = null;
        this.makerBox = null;
        this.makerRefused = false;
        if (!License.unlocked || !CarWidgetProfile.supports(castPackage())) {
            return;
        }
        this.makerBox = card(this.lookBox);
        LinearLayout row = this.ui.row();
        row.addView(this.ui.medium("官方卡片", 16.0f, -1184279), this.ui.weight(1.0f));
        final TextView medium = this.ui.medium(this.makerOpen ? "收起" : "展开", 14.0f, -7500398);
        row.addView(medium);
        row.setPadding(0, dp(4), 0, dp(4));
        row.setOnClickListener(new View.OnClickListener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda86
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                Panel.this.m160lambda$buildMakerCard$47$comveilrearPanel(medium, view);
            }
        });
        this.makerBox.addView(row, new LinearLayout.LayoutParams(-1, -2));
        this.makerSlot = new FrameLayout(this);
        this.makerSlot.setFilterTouchesWhenObscured(true);
        this.ui.add(this.makerBox, this.makerSlot, 12);
        this.makerBox.setVisibility(8);
        syncMakerCard();
    }

    /* renamed from: lambda$buildMakerCard$47$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m160lambda$buildMakerCard$47$comveilrearPanel(TextView textView, View view) {
        this.makerOpen = !this.makerOpen;
        textView.setText(this.makerOpen ? "收起" : "展开");
        syncMakerCard();
    }

    private void syncMakerCard() {
        if (this.makerBox == null) {
            this.makerCard = null;
            restWidgetHost();
            return;
        }
        boolean z = isStatic() && boundCarWidgetId() > 0 && !this.makerRefused;
        boolean z2 = this.shown && z && this.makerOpen;
        this.makerBox.setVisibility(z ? 0 : 8);
        this.makerSlot.setVisibility(this.makerOpen ? 0 : 8);
        if (!z2) {
            this.handler.removeCallbacks(this.makerAgain);
            this.makerSlot.removeAllViews();
            this.makerCard = null;
            restWidgetHost();
            return;
        }
        if (this.makerCard != null) {
            return;
        }
        AppWidgetManager appWidgetManager = AppWidgetManager.getInstance(this);
        int boundCarWidgetId = boundCarWidgetId();
        AppWidgetProviderInfo appWidgetInfo = appWidgetManager.getAppWidgetInfo(boundCarWidgetId);
        if (appWidgetInfo == null) {
            return;
        }
        final TextView text = this.ui.text("正在加载…", 14.0f, -7500398);
        text.setGravity(17);
        try {
            final SharedCard sharedCard = (SharedCard) rearWidgetHost().createView(this, boundCarWidgetId, appWidgetInfo);
            sharedCard.setVisibility(sharedCard.filled ? 0 : 4);
            text.setVisibility(sharedCard.filled ? 8 : 0);
            sharedCard.onContent = new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda39
                @Override // java.lang.Runnable
                public final void run() {
                    Panel.lambda$syncMakerCard$48(text, sharedCard);
                }
            };
            this.makerSlot.removeAllViews();
            this.makerSlot.addView(text, new FrameLayout.LayoutParams(-1, -1));
            int i = getResources().getConfiguration().screenWidthDp - 72;
            CarWidgetProfile forProvider = "com.lynkco.customer".equals(castPackage()) ? null : CarWidgetProfile.forProvider(appWidgetInfo);
            int max = Math.max(i, forProvider == null ? 384 : forProvider.widthDp);
            int max2 = forProvider == null ? 164 : Math.max(170, forProvider.heightDp);
            float f = i / max;
            sharedCard.setPadding(0, 0, 0, 0);
            sharedCard.setPivotX(0.0f);
            sharedCard.setPivotY(0.0f);
            sharedCard.setScaleX(f);
            sharedCard.setScaleY(f);
            this.makerSlot.addView(sharedCard, new FrameLayout.LayoutParams(dp(max), dp(max2)));
            this.makerSlot.getLayoutParams().height = dp(Math.round(max2 * f));
            CarWidgetProfile forProvider2 = CarWidgetProfile.forProvider(appWidgetInfo);
            sharedCard.updateAppWidgetSize(new Bundle(), forProvider2.widthDp, forProvider2.heightDp, forProvider2.widthDp, forProvider2.heightDp);
            rearWidgetHost().startListening();
            this.makerCard = sharedCard;
            this.handler.removeCallbacks(this.makerAgain);
            if (sharedCard.filled) {
                this.makerTries = 0;
            } else {
                this.handler.postDelayed(this.makerAgain, 2000L);
            }
        } catch (RuntimeException e) {
            Log.w("VeilWidget", "maker's card on the home page", e);
            this.makerRefused = true;
            this.makerCard = null;
            restWidgetHost();
            this.makerBox.setVisibility(8);
        }
    }

    static /* synthetic */ void lambda$syncMakerCard$48(TextView textView, SharedCard sharedCard) {
        textView.setVisibility(8);
        sharedCard.setVisibility(0);
    }

    /* renamed from: lambda$new$49$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m204lambda$new$49$comveilrearPanel() {
        if (this.makerCard == null || this.makerCard.filled) {
            this.makerTries = 0;
            return;
        }
        int i = this.makerTries + 1;
        this.makerTries = i;
        if (i > 10) {
            this.makerTries = 0;
            ((TextView) this.makerSlot.getChildAt(0)).setText("没有加载出来，请打开一次" + castAppName() + "再试");
            return;
        }
        this.makerCard = null;
        syncMakerCard();
    }

    void buildSettings() {
    }

    private /* synthetic */ void lambda$buildSettings$50() {
        showPage("home");
    }

    private /* synthetic */ void lambda$buildSettings$51() {
        showPage("advanced");
    }

    private /* synthetic */ void lambda$buildSettings$52() {
        zoomTo(zoomNow() - 0.01f);
    }

    private /* synthetic */ void lambda$buildSettings$53() {
        zoomTo(zoomNow() - 0.01f);
    }

    private /* synthetic */ void lambda$buildSettings$54() {
        zoomTo(zoomNow() + 0.01f);
    }

    private /* synthetic */ void lambda$buildSettings$55() {
        zoomTo(zoomNow() + 0.01f);
    }

    private /* synthetic */ void lambda$buildSettings$56() {
        this.left -= 5.0f;
        apply();
    }

    private /* synthetic */ void lambda$buildSettings$57() {
        this.top -= 5.0f;
        apply();
    }

    private /* synthetic */ void lambda$buildSettings$58() {
        this.top += 5.0f;
        apply();
    }

    private /* synthetic */ void lambda$buildSettings$59() {
        this.left += 5.0f;
        apply();
    }

    private /* synthetic */ void lambda$buildSettings$60(int i) {
        this.width = i + 160;
        applyCrop();
    }

    private /* synthetic */ void lambda$buildSettings$61(int i) {
        this.height = i + 160;
        applyCrop();
    }

    private /* synthetic */ void lambda$buildSettings$62() {
        this.scale = this.height / fh();
        this.left = (this.width - (fw() * this.scale)) / 2.0f;
        this.top = 0.0f;
        apply();
    }

    private float zoomNow() {
        return this.widgetMode ? this.widgetZoom : this.scale;
    }

    private static String percent(float f) {
        return new DecimalFormat("0.#").format(f * 100.0f) + "%";
    }

    void zoomTo(float f) {
        float round = Math.round(clampFloat(f, 0.15f, 2.0f) * 1000.0f) / 1000.0f;
        if (this.widgetMode) {
            this.widgetZoom = round;
            applyWidgetPlacement(true);
        } else {
            this.top = (this.height / 2.0f) + (((this.top - (this.height / 2.0f)) * round) / this.scale);
            this.scale = round;
            this.left = this.width - (fw() * this.scale);
            apply();
        }
    }

    void askZoom() {
        LinearLayout col = this.ui.col();
        final Dialog sheet = sheet(col, "缩放（15–200%）");
        final EditText field = this.ui.field("例如 44.5", percent(zoomNow()).replace("%", ""));
        field.setInputType(8194);
        field.setSelectAllOnFocus(true);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = dp(12);
        col.addView(field, layoutParams);
        Ui ui = this.ui;
        Objects.requireNonNull(sheet);
        sheetRow(col, ui.button("取消", 0, null, new LogReport$$ExternalSyntheticLambda1(sheet)), this.ui.button("确定", 1, null, new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda79
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m140lambda$askZoom$63$comveilrearPanel(field, sheet);
            }
        }));
        sheet.getWindow().setSoftInputMode(4);
        sheet.show();
        field.requestFocus();
    }

    /* renamed from: lambda$askZoom$63$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m140lambda$askZoom$63$comveilrearPanel(EditText editText, Dialog dialog) {
        try {
            float parseFloat = Float.parseFloat(editText.getText().toString().trim());
            if (parseFloat < 15.0f || parseFloat > 200.0f) {
                throw new NumberFormatException();
            }
            zoomTo(parseFloat / 100.0f);
            dialog.dismiss();
        } catch (NumberFormatException e) {
            Toast.makeText(this, "请输入 15 到 200 之间的数字", 0).show();
        }
    }

    private void repeat(TextView textView, final Runnable runnable) {
        textView.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda99
            @Override // android.view.View.OnLongClickListener
            public final boolean onLongClick(View view) {
                return Panel.this.m232lambda$repeat$64$comveilrearPanel(runnable, view);
            }
        });
    }

    /* renamed from: lambda$repeat$64$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ boolean m232lambda$repeat$64$comveilrearPanel(final Runnable runnable, final View view) {
        view.post(new Runnable(this) { // from class: com.veil.rear.Panel.6
            final /* synthetic */ Panel this$0;

            {
                this.this$0 = this;
            }

            @Override // java.lang.Runnable
            public void run() {
                if (!view.isPressed() || !view.isAttachedToWindow()) {
                    return;
                }
                runnable.run();
                view.postDelayed(this, 90L);
            }
        });
        return true;
    }

    void rebuildSettings() {
        this.settingsBody.removeAllViews();
        buildLook();
    }

    void buildAdvanced() {
    }

    private /* synthetic */ void lambda$buildAdvanced$65() {
        showPage("settings");
    }

    private /* synthetic */ void lambda$buildAdvanced$66() {
        showPage("home");
    }

    private /* synthetic */ void lambda$buildAdvanced$67() {
        String requestPermission = Shizuku.requestPermission(this);
        TextView textView = this.status;
        if (requestPermission == null) {
            requestPermission = "已授权";
        }
        textView.setText(requestPermission);
        updateHome();
    }

    private /* synthetic */ void lambda$buildAdvanced$68() {
        if (this.debug != null) {
            this.debug.show();
        } else if (Shizuku.granted()) {
            beginAssistance(true);
        } else {
            this.status.setText("请先授权 Shizuku");
        }
    }

    private /* synthetic */ boolean lambda$buildAdvanced$69(View view) {
        if (this.debug != null || !Shizuku.granted()) {
            return true;
        }
        beginAssistance(false);
        return true;
    }

    void updateHome() {
        String str;
        String str2;
        boolean z;
        String str3;
        String str4;
        givePermissions();
        if (this.ui == null || this.homePresetName == null) {
            return;
        }
        if ("setup".equals(this.pageName)) {
            buildSetup();
            return;
        }
        PresetStore.Preset activePreset = activePreset();
        this.homePresetName.setText(castAppName());
        this.homePresetDetail.setVisibility(8);
        showCar();
        boolean granted = Shizuku.granted();
        if (this.updateRequired) {
            str3 = "需要更新应用";
            str = "当前版本需要更新后才能继续投屏";
            str2 = "请先更新";
            z = false;
        } else {
            String str5 = "";
            if (this.staging) {
                str3 = "正在启动投屏…";
                str = "";
                str2 = "正在启动…";
                z = false;
            } else if (!granted) {
                str2 = "授权 Shizuku";
                str = "首次授权后会自动投屏";
                z = true;
                str3 = !Shizuku.installed(this) ? "未安装 Shizuku" : Shizuku.alive() ? "Shizuku 未授权" : "Shizuku 未运行";
            } else if (this.running && this.rearHomeRequested) {
                str2 = "回到投屏";
                str = "重新亮屏或解锁时也会自动回来";
                z = true;
                str3 = "已返回系统背屏";
            } else {
                if (this.running && this.rear == null) {
                    z = true;
                    str3 = "正在准备投屏";
                    str = "";
                    str2 = "重新投屏";
                } else if (this.running) {
                    String str6 = this.widgetMode ? "小组件显示中" : "投屏中";
                    String str7 = this.widgetMode ? "切回车控" : "重新投屏";
                    if (this.inputBlocked && !this.widgetMode) {
                        str5 = "没有打开「USB 调试（安全设置）」，3D 点按和自动亮屏不可用";
                    } else if (!this.widgetMode) {
                        str5 = "点背屏右上角的时间，返回系统背屏";
                    }
                    String str8 = str6;
                    z = true;
                    str3 = str8;
                    String str9 = str7;
                    str = str5;
                    str2 = str9;
                } else {
                    str = "";
                    str2 = "开始投屏";
                    z = true;
                    str3 = "未投屏";
                }
            }
        }
        this.homeState.setText(str3);
        this.homeDetail.setText(str);
        this.homeDetail.setVisibility(str.isEmpty() ? 8 : 0);
        this.actionButton.setText(str2);
        this.actionButton.setContentDescription(str2);
        this.ui.enable(this.actionButton, z);
        this.stopButton.setVisibility(this.running ? 0 : 8);
        "com.lynkco.customer".equals(activePreset.pkg);
        if (this.shortcutButton != null && !activePreset.pkg.equals(this.shortcutButton.getTag())) {
            this.shortcutButton.setTag(activePreset.pkg);
            String shortcutLabel = shortcutLabel(activePreset.pkg);
            this.shortcutButton.setText("添加到桌面");
            this.shortcutButton.setContentDescription(this.shortcutButton.getText());
            if (!activePreset.pkg.equals(this.shortcutPackage)) {
                try {
                    ShortcutManager shortcutManager = (ShortcutManager) getSystemService(ShortcutManager.class);
                    if (resolveLauncher(activePreset.pkg) == null) {
                        shortcutManager.removeAllDynamicShortcuts();
                    } else {
                        shortcutManager.setDynamicShortcuts(Collections.singletonList(appShortcut(activePreset.pkg, shortcutLabel)));
                    }
                    this.shortcutPackage = activePreset.pkg;
                } catch (RuntimeException e) {
                    Log.w("Veil", "shortcut", e);
                }
            }
        }
        if (this.diagText != null) {
            TextView textView = this.diagText;
            String str10 = granted ? "已授权" : Shizuku.installed(this) ? "未授权 / 未运行" : "未安装";
            String str11 = activePreset.name;
            String str12 = activePreset.pkg;
            if (this.virtual != null) {
                str4 = this.virtual.id + " (608×1324 · 259 dpi)" + (validSession() ? " · 正常" : " · 待确认");
            } else {
                str4 = "—";
            }
            textView.setText("Shizuku：" + str10 + "\n当前预设：" + str11 + " · " + str12 + "\n虚拟屏：" + str4 + "\n投屏状态：" + (this.running ? isStatic() ? "静态" : "3D" : "未投屏") + " · 显示模式：" + (isStatic() ? "静态" : "3D") + "\n上次虚拟屏：" + this.prefs.getInt("lastDisplay", -1));
        }
    }

    void onPrimaryAction() {
        if (this.updateRequired) {
            this.status.setText("请先更新应用");
            return;
        }
        if (this.staging) {
            return;
        }
        if (!Shizuku.granted()) {
            this.castAsked = true;
            String requestPermission = Shizuku.requestPermission(this);
            TextView textView = this.status;
            if (requestPermission == null) {
                requestPermission = "已授权，正在准备投屏";
            }
            textView.setText(requestPermission);
            if (Shizuku.granted()) {
                autoProject();
            }
            updateHome();
            return;
        }
        if (this.running && this.rearHomeRequested) {
            this.status.setText("正在回到背屏");
            start();
        } else if (this.running) {
            castByUser(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda44
                @Override // java.lang.Runnable
                public final void run() {
                    Panel.this.m211lambda$onPrimaryAction$70$comveilrearPanel();
                }
            });
        } else {
            castByUser(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda45
                @Override // java.lang.Runnable
                public final void run() {
                    Panel.this.m212lambda$onPrimaryAction$71$comveilrearPanel();
                }
            });
        }
        this.handler.postDelayed(new Panel$$ExternalSyntheticLambda46(this), 200L);
    }

    /* renamed from: lambda$onPrimaryAction$70$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m211lambda$onPrimaryAction$70$comveilrearPanel() {
        boolean z = this.widgetMode;
        stop();
        if (z) {
            this.widgetMode = false;
        }
        this.status.setText(z ? "正在切回车控" : "正在重新投屏");
        this.handler.postDelayed(new Panel$$ExternalSyntheticLambda1(this), 500L);
        this.handler.postDelayed(new Panel$$ExternalSyntheticLambda46(this), 700L);
    }

    /* renamed from: lambda$onPrimaryAction$71$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m212lambda$onPrimaryAction$71$comveilrearPanel() {
        this.widgetMode = false;
        start();
    }

    private void keepCatalog() {
        long elapsedRealtime = SystemClock.elapsedRealtime();
        if (this.catalogAt < 0 || elapsedRealtime - this.catalogAt >= 60000) {
            this.catalogAt = elapsedRealtime;
            refreshCatalog(false);
        }
    }

    private void refreshCatalog(final boolean z) {
        if (this.refreshingCatalog) {
            if (z) {
                showPresetPicker();
            }
        } else {
            this.refreshingCatalog = true;
            if (z) {
                this.status.setText("正在刷新应用列表…");
            }
            ForkJoinPool.commonPool().execute(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda141
                @Override // java.lang.Runnable
                public final void run() {
                    Panel.this.m231lambda$refreshCatalog$74$comveilrearPanel(z);
                }
            });
        }
    }

    /* renamed from: lambda$refreshCatalog$74$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m231lambda$refreshCatalog$74$comveilrearPanel(final boolean z) {
        try {
            final String fetch = PublishedPresets.fetch();
            final List<PresetStore.Preset> parse = PublishedPresets.parse(fetch);
            this.handler.post(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda53
                @Override // java.lang.Runnable
                public final void run() {
                    Panel.this.m229lambda$refreshCatalog$72$comveilrearPanel(fetch, parse, z);
                }
            });
        } catch (Exception e) {
            Log.w("Veil", "更新车型预设失败", e);
            this.handler.post(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda54
                @Override // java.lang.Runnable
                public final void run() {
                    Panel.this.m230lambda$refreshCatalog$73$comveilrearPanel(z);
                }
            });
        }
    }

    /* renamed from: lambda$refreshCatalog$72$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m229lambda$refreshCatalog$72$comveilrearPanel(String str, List list, boolean z) {
        this.refreshingCatalog = false;
        if (isFinishing() || isDestroyed()) {
            return;
        }
        String castPackage = castPackage();
        if (PresetStore.publish(this.prefs, str, list)) {
            m194lambda$handleDebugCommand$171$comveilrearPanel(activePreset().id);
            if (!castPackage.equals(castPackage()) && this.prefs.getBoolean("setupDone", false)) {
                userStop();
                this.prefs.edit().putBoolean("setupDone", false).apply();
                this.setupPicked = false;
                showPage("setup");
            }
        }
        if (z) {
            this.status.setText("已刷新 " + list.size() + " 个应用");
            showPresetPicker();
        }
    }

    /* renamed from: lambda$refreshCatalog$73$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m230lambda$refreshCatalog$73$comveilrearPanel(boolean z) {
        this.refreshingCatalog = false;
        if (z && !isFinishing() && !isDestroyed()) {
            Toast.makeText(this, "刷新失败，继续使用现有列表", 0).show();
            showPresetPicker();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: fillApps, reason: merged with bridge method [inline-methods] */
    public void m181lambda$fillApps$76$comveilrearPanel(final LinearLayout linearLayout, final Dialog dialog) {
        linearLayout.removeAllViews();
        appOptions(linearLayout, true, new Consumer() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda3
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                Panel.this.m180lambda$fillApps$75$comveilrearPanel(dialog, (PresetStore.Preset) obj);
            }
        }, new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m181lambda$fillApps$76$comveilrearPanel(linearLayout, dialog);
            }
        });
    }

    /* renamed from: lambda$fillApps$75$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m180lambda$fillApps$75$comveilrearPanel(Dialog dialog, PresetStore.Preset preset) {
        dialog.dismiss();
        switchPreset(preset);
    }

    void showPresetPicker() {
        final Dialog dialog = new Dialog(this);
        dialog.requestWindowFeature(1);
        LinearLayout col = this.ui.col();
        col.setPadding(dp(18), dp(18), dp(18), dp(16));
        col.setBackground(this.ui.round(-15921906, -14803423, 6.0f));
        col.addView(this.ui.bold("选择应用", 22.0f, -1184279));
        ScrollView scrollView = new ScrollView(this);
        scrollView.setClipToPadding(false);
        LinearLayout col2 = this.ui.col();
        col2.setPadding(0, dp(4), 0, dp(4));
        m181lambda$fillApps$76$comveilrearPanel(col2, dialog);
        scrollView.addView(col2, new FrameLayout.LayoutParams(-1, -2));
        col.addView(scrollView, new LinearLayout.LayoutParams(-1, dp(320)));
        LinearLayout row = this.ui.row();
        rowButton(row, "刷新", new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda31
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m239lambda$showPresetPicker$78$comveilrearPanel(dialog);
            }
        });
        Ui ui = this.ui;
        Objects.requireNonNull(dialog);
        TextView button = ui.button("关闭", 0, null, new LogReport$$ExternalSyntheticLambda1(dialog));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, dp(48), 1.0f);
        layoutParams.leftMargin = dp(6);
        fit(button);
        row.addView(button, layoutParams);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams2.topMargin = dp(12);
        col.addView(row, layoutParams2);
        dialog.setContentView(col);
        Window window = dialog.getWindow();
        if (window != null) {
            window.setBackgroundDrawable(new ColorDrawable(0));
            window.setLayout(Math.min(getResources().getDisplayMetrics().widthPixels - dp(32), dp(360)), -2);
            window.setDimAmount(0.6f);
            window.addFlags(2);
        }
        dialog.show();
    }

    private /* synthetic */ void lambda$showPresetPicker$77(Dialog dialog) {
        dialog.dismiss();
        pickCastApp();
    }

    /* renamed from: lambda$showPresetPicker$78$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m239lambda$showPresetPicker$78$comveilrearPanel(Dialog dialog) {
        dialog.dismiss();
        refreshCatalog(true);
    }

    void pickCastApp() {
        final PackageManager packageManager = getPackageManager();
        final ArrayList arrayList = new ArrayList();
        HashSet hashSet = new HashSet();
        for (ResolveInfo resolveInfo : packageManager.queryIntentActivities(new Intent("android.intent.action.MAIN").addCategory("android.intent.category.LAUNCHER"), 0)) {
            ActivityInfo activityInfo = resolveInfo.activityInfo;
            if (activityInfo != null && activityInfo.exported && !activityInfo.packageName.equals(getPackageName()) && !activityInfo.packageName.equals("com.lynkco.customer") && hashSet.add(activityInfo.packageName)) {
                arrayList.add(resolveInfo);
            }
        }
        final Collator collator = Collator.getInstance(Locale.getDefault());
        arrayList.sort(new Comparator() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda151
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                int compare;
                compare = collator.compare(((ResolveInfo) obj).loadLabel(r1).toString(), ((ResolveInfo) obj2).loadLabel(packageManager).toString());
                return compare;
            }
        });
        final String[] strArr = new String[arrayList.size() + 1];
        strArr[0] = "领克 · 默认车型";
        int i = 0;
        while (i < arrayList.size()) {
            ResolveInfo resolveInfo2 = (ResolveInfo) arrayList.get(i);
            i++;
            strArr[i] = String.valueOf(resolveInfo2.loadLabel(packageManager)) + " · " + resolveInfo2.activityInfo.packageName;
        }
        LinearLayout col = this.ui.col();
        col.setPadding(dp(14), 0, dp(14), 0);
        final EditText editText = new EditText(this);
        editText.setHint("搜索应用名或包名");
        editText.setHintTextColor(-10987427);
        editText.setTextColor(-1184279);
        editText.setSingleLine(true);
        col.addView(editText, new LinearLayout.LayoutParams(-1, -2));
        final ListView listView = new ListView(this);
        listView.setChoiceMode(1);
        col.addView(listView, new LinearLayout.LayoutParams(-1, dp(320)));
        TextView text = this.ui.text("没有匹配的应用", 14.0f, -7500398);
        text.setGravity(17);
        text.setVisibility(8);
        col.addView(text, new LinearLayout.LayoutParams(-1, dp(64)));
        listView.setEmptyView(text);
        final ArrayList arrayList2 = new ArrayList();
        final ArrayAdapter arrayAdapter = new ArrayAdapter(this, R.layout.simple_list_item_single_choice);
        listView.setAdapter((ListAdapter) arrayAdapter);
        final Runnable runnable = new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda152
            @Override // java.lang.Runnable
            public final void run() {
                Panel.lambda$pickCastApp$80(editText, arrayList2, strArr, arrayAdapter, listView);
            }
        };
        editText.addTextChangedListener(new TextWatcher(this) { // from class: com.veil.rear.Panel.7
            final /* synthetic */ Panel this$0;

            {
                this.this$0 = this;
            }

            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i2, int i3, int i4) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i2, int i3, int i4) {
                runnable.run();
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
            }
        });
        final Dialog dialog = new Dialog(this);
        dialog.requestWindowFeature(1);
        LinearLayout col2 = this.ui.col();
        col2.setPadding(dp(18), dp(18), dp(18), dp(16));
        col2.setBackground(this.ui.round(-15921906, -14803423, 6.0f));
        col2.addView(this.ui.bold("选择已安装应用", 22.0f, -1184279));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = dp(10);
        col2.addView(col, layoutParams);
        Ui ui = this.ui;
        Objects.requireNonNull(dialog);
        View button = ui.button("取消", 0, null, new LogReport$$ExternalSyntheticLambda1(dialog));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, dp(48));
        layoutParams2.topMargin = dp(10);
        col2.addView(button, layoutParams2);
        dialog.setContentView(col2);
        listView.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda153
            @Override // android.widget.AdapterView.OnItemClickListener
            public final void onItemClick(AdapterView adapterView, View view, int i2, long j) {
                Panel.this.m224lambda$pickCastApp$82$comveilrearPanel(arrayList2, dialog, arrayList, packageManager, adapterView, view, i2, j);
            }
        });
        runnable.run();
        Window window = dialog.getWindow();
        if (window != null) {
            window.setBackgroundDrawable(new ColorDrawable(0));
            window.setLayout(Math.min(getResources().getDisplayMetrics().widthPixels - dp(32), dp(360)), -2);
            window.setDimAmount(0.6f);
            window.addFlags(2);
            window.setSoftInputMode(19);
        }
        dialog.show();
    }

    static /* synthetic */ void lambda$pickCastApp$80(EditText editText, List list, String[] strArr, ArrayAdapter arrayAdapter, ListView listView) {
        String lowerCase = editText.getText().toString().trim().toLowerCase(Locale.ROOT);
        ArrayList arrayList = new ArrayList();
        list.clear();
        for (int i = 0; i < strArr.length; i++) {
            if ((i == 0 ? strArr[i] + " com.lynkco.customer" : strArr[i]).toLowerCase(Locale.ROOT).contains(lowerCase)) {
                list.add(Integer.valueOf(i));
                arrayList.add(strArr[i]);
            }
        }
        arrayAdapter.setNotifyOnChange(false);
        arrayAdapter.clear();
        arrayAdapter.addAll(arrayList);
        arrayAdapter.notifyDataSetChanged();
        listView.clearChoices();
        listView.setSelection(0);
    }

    /* renamed from: lambda$pickCastApp$82$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m224lambda$pickCastApp$82$comveilrearPanel(List list, Dialog dialog, final ArrayList arrayList, final PackageManager packageManager, AdapterView adapterView, View view, int i, long j) {
        final int intValue = ((Integer) list.get(i)).intValue();
        dialog.dismiss();
        keepChanges(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m223lambda$pickCastApp$81$comveilrearPanel(intValue, arrayList, packageManager);
            }
        });
    }

    /* renamed from: lambda$pickCastApp$81$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m223lambda$pickCastApp$81$comveilrearPanel(int i, ArrayList arrayList, PackageManager packageManager) {
        try {
            if (i == 0) {
                m194lambda$handleDebugCommand$171$comveilrearPanel("lynk");
            } else {
                ResolveInfo resolveInfo = (ResolveInfo) arrayList.get(i - 1);
                ActivityInfo activityInfo = resolveInfo.activityInfo;
                m194lambda$handleDebugCommand$171$comveilrearPanel(PresetStore.addApp(this, this.prefs, resolveInfo.loadLabel(packageManager).toString(), activityInfo.packageName, new ComponentName(activityInfo.packageName, activityInfo.name).flattenToString()).id);
            }
            if (this.running || this.staging || !Shizuku.granted() || this.updateRequired) {
                return;
            }
            start();
        } catch (Exception e) {
            this.status.setText("切换应用失败：" + e.getMessage());
            updateHome();
        }
    }

    PresetStore.View currentView() {
        return new PresetStore.View(this.scale, this.left, this.top, this.width, this.height, this.cutY, this.cutH, this.mode);
    }

    PresetStore.View defaultView(PresetStore.Preset preset) {
        String str = CarWidgetProfile.supports(preset.pkg) ? "static" : CAST_3D;
        return "com.lynkco.customer".equals(preset.pkg) ? new PresetStore.View(0.52f, 278.0f, -227.0f, 892, REAR_H, str) : new PresetStore.View(0.49836066f, 0.0f, -64.0f, HALF_W, REAR_H, str);
    }

    void loadView(PresetStore.View view) {
        this.scale = view.scale;
        this.left = view.left;
        this.top = view.top;
        this.width = view.cropW;
        this.height = view.cropH;
        this.cutY = view.cutY;
        this.cutH = view.cutH;
        resetCut();
        if (this.cropW != null) {
            this.cropW.setProgress(this.width - 160);
        }
        if (this.cropH != null) {
            this.cropH.setProgress(this.height - 160);
        }
        applyCrop();
    }

    void keepChanges(Runnable runnable) {
        runnable.run();
    }

    void switchPreset(final PresetStore.Preset preset) {
        if (preset.id.equals(activePreset().id)) {
            return;
        }
        keepChanges(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda136
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m256lambda$switchPreset$83$comveilrearPanel(preset);
            }
        });
    }

    /* renamed from: lambda$switchPreset$83$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m256lambda$switchPreset$83$comveilrearPanel(PresetStore.Preset preset) {
        m194lambda$handleDebugCommand$171$comveilrearPanel(preset.id);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: applyPreset, reason: merged with bridge method [inline-methods] */
    public void m194lambda$handleDebugCommand$171$comveilrearPanel(String str) {
        PresetStore.Preset select = PresetStore.select(this, this.prefs, str);
        Log.i("VeilPanel", "app " + select.name + " " + select.pkg);
        boolean z = this.running;
        if (this.running && this.widgetMode) {
            stop();
            this.widgetMode = false;
        }
        PresetStore.View viewOf = viewOf(select);
        this.mode = !CarWidgetProfile.supports(select.pkg) ? CAST_3D : this.prefs.getString("mode", "static");
        rebuildSettings();
        loadView(viewOf);
        applyMode();
        reloadStatic();
        this.status.setText("已切换到：" + appName(select));
        if (this.running) {
            if (this.virtual != null) {
                launch();
            }
        } else if (z) {
            this.handler.post(new Panel$$ExternalSyntheticLambda1(this));
        }
        updateHome();
    }

    Dialog sheet(LinearLayout linearLayout, String str) {
        Dialog dialog = new Dialog(this);
        dialog.requestWindowFeature(1);
        linearLayout.setPadding(dp(18), dp(18), dp(18), dp(16));
        linearLayout.setBackground(this.ui.round(-15921906, -14803423, 6.0f));
        linearLayout.addView(this.ui.bold(str, 22.0f, -1184279));
        dialog.setContentView(linearLayout);
        Window window = dialog.getWindow();
        if (window != null) {
            window.setBackgroundDrawable(new ColorDrawable(0));
            window.setLayout(Math.min(getResources().getDisplayMetrics().widthPixels - dp(32), dp(360)), -2);
            window.setDimAmount(0.6f);
            window.addFlags(2);
        }
        return dialog;
    }

    void sheetRow(LinearLayout linearLayout, TextView... textViewArr) {
        LinearLayout row = this.ui.row();
        for (TextView textView : textViewArr) {
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, dp(48), 1.0f);
            if (row.getChildCount() > 0) {
                layoutParams.leftMargin = dp(6);
            }
            row.addView(fit(textView), layoutParams);
        }
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams2.topMargin = dp(12);
        linearLayout.addView(row, layoutParams2);
    }

    private void actionFeedback(String str) {
        Log.i("VeilPanel", "said: " + str);
        if (this.shown) {
            Toast.makeText(this, str, 0).show();
        }
    }

    private void showPresets() {
        LinearLayout col = this.ui.col();
        final Dialog sheet = sheet(col, "预设");
        this.ui.add(col, this.ui.sub("长按自己存的预设可以删除"), 6);
        LinearLayout col2 = this.ui.col();
        for (final PresetStore.Preset preset : PresetStore.all(this, this.prefs)) {
            boolean equals = preset.id.equals(activePreset().id);
            if (!preset.builtIn || equals) {
                LinearLayout option = this.ui.option(preset.name, preset.pkg, equals, new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda88
                    @Override // java.lang.Runnable
                    public final void run() {
                        Panel.this.m240lambda$showPresets$84$comveilrearPanel(sheet, preset);
                    }
                });
                if (!preset.builtIn && !equals) {
                    option.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda89
                        @Override // android.view.View.OnLongClickListener
                        public final boolean onLongClick(View view) {
                            return Panel.this.m242lambda$showPresets$86$comveilrearPanel(preset, sheet, view);
                        }
                    });
                }
                this.ui.add(col2, option, 8);
            }
        }
        ScrollView scrollView = new ScrollView(this);
        scrollView.addView(col2);
        col.addView(scrollView, new LinearLayout.LayoutParams(-1, dp(320)));
        TextView button = this.ui.button("导入预设", 0, null, new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda90
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m244lambda$showPresets$88$comveilrearPanel(sheet);
            }
        });
        Ui ui = this.ui;
        Objects.requireNonNull(sheet);
        sheetRow(col, button, ui.button("关闭", 0, null, new LogReport$$ExternalSyntheticLambda1(sheet)));
        sheet.show();
    }

    /* renamed from: lambda$showPresets$84$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m240lambda$showPresets$84$comveilrearPanel(Dialog dialog, PresetStore.Preset preset) {
        dialog.dismiss();
        switchPreset(preset);
    }

    /* renamed from: lambda$showPresets$86$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ boolean m242lambda$showPresets$86$comveilrearPanel(final PresetStore.Preset preset, final Dialog dialog, View view) {
        new AlertDialog.Builder(this).setMessage("删除预设「" + preset.name + "」？").setPositiveButton("删除", new DialogInterface.OnClickListener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda37
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                Panel.this.m241lambda$showPresets$85$comveilrearPanel(preset, dialog, dialogInterface, i);
            }
        }).setNegativeButton("取消", (DialogInterface.OnClickListener) null).show();
        return true;
    }

    /* renamed from: lambda$showPresets$85$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m241lambda$showPresets$85$comveilrearPanel(PresetStore.Preset preset, Dialog dialog, DialogInterface dialogInterface, int i) {
        PresetStore.delete(this, this.prefs, preset.id);
        dialog.dismiss();
        showPresets();
    }

    /* renamed from: lambda$showPresets$88$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m244lambda$showPresets$88$comveilrearPanel(Dialog dialog) {
        dialog.dismiss();
        keepChanges(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda47
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m243lambda$showPresets$87$comveilrearPanel();
            }
        });
    }

    /* renamed from: lambda$showPresets$87$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m243lambda$showPresets$87$comveilrearPanel() {
        startActivityForResult(new Intent("android.intent.action.OPEN_DOCUMENT").addCategory("android.intent.category.OPENABLE").setType("*/*"), 45);
    }

    void showSavePreset() {
    }

    private /* synthetic */ void lambda$showSavePreset$89(EditText editText, Dialog dialog) {
        try {
            PresetStore.Preset saveAs = PresetStore.saveAs(this, this.prefs, editText.getText().toString(), currentView());
            dialog.dismiss();
            this.status.setText("已存为新预设：" + saveAs.name);
            updateHome();
        } catch (Exception e) {
            Toast.makeText(this, e.getMessage(), 0).show();
        }
    }

    private /* synthetic */ void lambda$showSavePreset$90(PresetStore.Preset preset, EditText editText, Dialog dialog) {
        try {
            PresetStore.Preset saveView = PresetStore.saveView(this, this.prefs, preset.id, editText.getText().toString(), currentView());
            dialog.dismiss();
            this.status.setText("已保存预设：" + saveView.name);
            updateHome();
        } catch (Exception e) {
            Toast.makeText(this, e.getMessage(), 0).show();
        }
    }

    void showReportPreset() {
    }

    private /* synthetic */ void lambda$showReportPreset$93(final TextView textView, final String str, final PresetStore.Preset preset, final Dialog dialog, View view) {
        this.ui.enable(textView, false);
        textView.setText("正在上报…");
        new Thread(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda25
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m246lambda$showReportPreset$92$comveilrearPanel(str, preset, dialog, textView);
            }
        }, "preset-report").start();
    }

    /* renamed from: lambda$showReportPreset$92$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m246lambda$showReportPreset$92$comveilrearPanel(String str, final PresetStore.Preset preset, final Dialog dialog, final TextView textView) {
        String exc;
        try {
            report(str);
            exc = null;
        } catch (Exception e) {
            exc = e.getMessage() == null ? e.toString() : e.getMessage();
        }
        final String str2 = exc;
        this.handler.post(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda32
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m245lambda$showReportPreset$91$comveilrearPanel(str2, preset, dialog, textView);
            }
        });
    }

    /* renamed from: lambda$showReportPreset$91$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m245lambda$showReportPreset$91$comveilrearPanel(String str, PresetStore.Preset preset, Dialog dialog, TextView textView) {
        StringBuilder append;
        if (isDestroyed()) {
            return;
        }
        TextView textView2 = this.status;
        if (str == null) {
            append = new StringBuilder().append("已上报：").append(preset.name);
        } else {
            append = new StringBuilder().append("上报失败：").append(str);
        }
        textView2.setText(append.toString());
        if (str == null) {
            dialog.dismiss();
            return;
        }
        if (dialog.isShowing()) {
            Toast.makeText(this, "上报失败：" + str, 1).show();
        }
        textView.setText("重试");
        this.ui.enable(textView, true);
    }

    private /* synthetic */ void lambda$showReportPreset$94(String str) {
        startActivity(Intent.createChooser(new Intent("android.intent.action.SEND").setType("text/plain").putExtra("android.intent.extra.TEXT", str), "分享预设"));
    }

    private void report(String str) throws Exception {
    }

    private void buildFreeBackgrounds() {
        this.staticBox = card(this.lookBox);
        buildBackgrounds();
        flush(this.staticBox);
        if (this.backgroundRow.getChildCount() == 0) {
            fillBackgrounds();
        }
    }

    void buildBackgrounds() {
        if (this.backgroundCard != null) {
            if (this.backgroundCard.getParent() != null) {
                ((ViewGroup) this.backgroundCard.getParent()).removeView(this.backgroundCard);
            }
            this.ui.add(this.staticBox, this.backgroundCard, 12);
            return;
        }
        this.backgroundCard = this.ui.col();
        this.ui.add(this.staticBox, this.backgroundCard, 12);
        HorizontalScrollView horizontalScrollView = new HorizontalScrollView(this);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        this.backgroundRow = this.ui.row();
        horizontalScrollView.addView(this.backgroundRow);
        this.backgroundCard.addView(horizontalScrollView, new LinearLayout.LayoutParams(-1, -2));
        if (Trial.open(this)) {
            if (!License.unlocked) {
                this.ui.add(this.backgroundCard, this.ui.text("「极夜逆光」和充电效果免费体验到 " + new SimpleDateFormat("M月d日 HH:mm", Locale.CHINA).format(new Date(Trial.ends(this))), 13.0f, -7500398), 10);
            }
            backgroundToggle(this.backgroundCard, "充电时切换背景", "", this.prefs.getBoolean("chargeGreen", true), new Consumer() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda60
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    Panel.this.m149lambda$buildBackgrounds$95$comveilrearPanel((Boolean) obj);
                }
            });
            backgroundToggle(this.backgroundCard, "预览充电效果", "", this.chargePreview, new Consumer() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda61
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    Panel.this.m150lambda$buildBackgrounds$96$comveilrearPanel((Boolean) obj);
                }
            });
        }
    }

    /* renamed from: lambda$buildBackgrounds$95$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m149lambda$buildBackgrounds$95$comveilrearPanel(Boolean bool) {
        this.prefs.edit().putBoolean("chargeGreen", bool.booleanValue()).apply();
        if (this.staticView != null) {
            this.staticView.chargeSwitched();
        }
        renderPreview();
    }

    /* renamed from: lambda$buildBackgrounds$96$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m150lambda$buildBackgrounds$96$comveilrearPanel(Boolean bool) {
        this.chargePreview = bool.booleanValue();
        if (this.staticView != null) {
            this.staticView.chargeSwitched();
        } else if (bool.booleanValue()) {
            Toast.makeText(this, "开始投屏后就能看到充电效果", 0).show();
        }
        renderPreview();
    }

    private void fillBackgrounds() {
        if (this.backgroundRow == null) {
            return;
        }
        this.backgroundRow.removeAllViews();
        final LinkedHashMap linkedHashMap = new LinkedHashMap();
        SideBackground[] values = SideBackground.values();
        int length = values.length;
        for (int i = 0; i < length; i++) {
            final SideBackground sideBackground = values[i];
            boolean z = sideBackground == SideBackground.BACKLIGHT && !sideBackground.available(this);
            if (z || sideBackground.available(this)) {
                String str = sideBackground.label;
                if (z) {
                    str = str + " · 激活";
                }
                ImageView backgroundTile = backgroundTile(str, z ? new Panel$$ExternalSyntheticLambda119(this) : new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda120
                    @Override // java.lang.Runnable
                    public final void run() {
                        Panel.this.m183lambda$fillBackgrounds$97$comveilrearPanel(sideBackground);
                    }
                });
                backgroundTile.setTag(sideBackground);
                linkedHashMap.put(sideBackground, backgroundTile);
            }
        }
        if (License.unlocked) {
            ImageView backgroundTile2 = backgroundTile("导入图片", new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda121
                @Override // java.lang.Runnable
                public final void run() {
                    Panel.this.m184lambda$fillBackgrounds$98$comveilrearPanel();
                }
            });
            backgroundTile2.setScaleType(ImageView.ScaleType.CENTER);
            backgroundTile2.setImageResource(R.drawable.ic_input_add);
            backgroundTile2.setImageTintList(ColorStateList.valueOf(-7500398));
        }
        markBackground();
        final int dp = dp(104);
        final int dp2 = dp(66);
        new Thread(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda122
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m182lambda$fillBackgrounds$100$comveilrearPanel(linkedHashMap, dp, dp2);
            }
        }, "backgrounds").start();
    }

    /* renamed from: lambda$fillBackgrounds$98$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m184lambda$fillBackgrounds$98$comveilrearPanel() {
        pick(PICK_BACKGROUND);
    }

    /* renamed from: lambda$fillBackgrounds$100$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m182lambda$fillBackgrounds$100$comveilrearPanel(Map map, int i, int i2) {
        for (final Map.Entry entry : map.entrySet()) {
            final Bitmap cover = ((SideBackground) entry.getKey()).cover(this, i, i2, true);
            this.handler.post(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda7
                @Override // java.lang.Runnable
                public final void run() {
                    ((ImageView) entry.getValue()).setImageBitmap(cover);
                }
            });
        }
    }

    private ImageView backgroundTile(String str, Runnable runnable) {
        return tile(this.backgroundRow, "背景：", str, 104, 66, runnable);
    }

    private ImageView tile(LinearLayout linearLayout, String str, String str2, int i, int i2, final Runnable runnable) {
        LinearLayout col = this.ui.col();
        ImageView imageView = new ImageView(this);
        imageView.setBackground(this.ui.round(-14277079, 0, 6.0f));
        imageView.setClipToOutline(true);
        imageView.setScaleType(ImageView.ScaleType.FIT_XY);
        col.addView(imageView, new LinearLayout.LayoutParams(dp(i), dp(i2)));
        TextView text = this.ui.text(str2, 12.0f, -7500398);
        text.setGravity(17);
        text.setPadding(0, dp(5), 0, 0);
        col.addView(text, new LinearLayout.LayoutParams(dp(i), -2));
        col.setContentDescription(str + str2);
        col.setFocusable(true);
        col.setOnClickListener(new View.OnClickListener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda133
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        if (linearLayout.getChildCount() > 0) {
            layoutParams.leftMargin = dp(8);
        }
        linearLayout.addView(col, layoutParams);
        return imageView;
    }

    private void markBackground() {
        if (this.backgroundRow == null) {
            return;
        }
        SideBackground selected = SideBackground.selected(this);
        for (int i = 0; i < this.backgroundRow.getChildCount(); i++) {
            LinearLayout linearLayout = (LinearLayout) this.backgroundRow.getChildAt(i);
            markTile(linearLayout, linearLayout.getChildAt(0).getTag() == selected);
        }
    }

    private void markTile(LinearLayout linearLayout, boolean z) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(dp(6));
        gradientDrawable.setStroke(dp(2), -1184279);
        View childAt = linearLayout.getChildAt(0);
        if (!z) {
            gradientDrawable = null;
        }
        childAt.setForeground(gradientDrawable);
        ((TextView) linearLayout.getChildAt(1)).setTextColor(z ? -1184279 : -7500398);
        linearLayout.setSelected(z);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* renamed from: selectBackground, reason: merged with bridge method [inline-methods] */
    public void m183lambda$fillBackgrounds$97$comveilrearPanel(SideBackground sideBackground) {
        SideBackground.select(this, sideBackground);
        if (this.staticView != null) {
            this.staticView.backgroundPicked();
        }
        markBackground();
        reloadStatic();
    }

    ShellDisplay castForShortcut(String str) {
        if (this.running && !this.widgetMode && str.equals(castPackage())) {
            return this.virtual;
        }
        return null;
    }

    String shortcutLabel(String str) {
        ComponentName castComponent = castComponent();
        if (castComponent == null) {
            castComponent = resolveLauncher(str);
        }
        if (castComponent != null) {
            try {
                PackageManager packageManager = getPackageManager();
                return packageManager.getActivityInfo(castComponent, 0).loadLabel(packageManager).toString();
            } catch (PackageManager.NameNotFoundException e) {
            }
        }
        String appLabel = PresetStore.appLabel(this, str);
        return appLabel.equals(str) ? activePreset().name.split(" · ", 2)[0] : appLabel;
    }

    ShortcutInfo appShortcut(String str, String str2) {
        Icon createWithResource;
        try {
            Drawable applicationIcon = getPackageManager().getApplicationIcon(str);
            Bitmap createBitmap = Bitmap.createBitmap(192, 192, Bitmap.Config.ARGB_8888);
            applicationIcon.setBounds(0, 0, 192, 192);
            applicationIcon.draw(new Canvas(createBitmap));
            createWithResource = Icon.createWithBitmap(createBitmap);
        } catch (Exception e) {
            createWithResource = Icon.createWithResource(this, R.drawable.sym_def_app_icon);
        }
        return new ShortcutInfo.Builder(this, shortcutId(str)).setShortLabel(str2).setLongLabel(str2).setIcon(createWithResource).setIntent(new Intent("android.intent.action.MAIN").setClass(this, OpenLynk.class).putExtra("app", str)).build();
    }

    private static String shortcutId(String str) {
        return "com.lynkco.customer".equals(str) ? "open-lynk" : "open-" + str;
    }

    boolean shortcutPinned(String str) {
        try {
            Iterator<ShortcutInfo> it = ((ShortcutManager) getSystemService(ShortcutManager.class)).getPinnedShortcuts().iterator();
            while (it.hasNext()) {
                if (it.next().getId().equals(shortcutId(str))) {
                    return true;
                }
            }
            return false;
        } catch (RuntimeException e) {
            Log.w("Veil", "pinned", e);
            return false;
        }
    }

    private void pinFeedback(String str) {
        this.pinNote = str;
        if (!"setup".equals(this.pageName)) {
            actionFeedback(str);
        } else {
            buildSetup();
        }
    }

    void pinShortcut() {
        final String castPackage = castPackage();
        this.worker.execute(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda103
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m227lambda$pinShortcut$103$comveilrearPanel(castPackage);
            }
        });
    }

    /* renamed from: lambda$pinShortcut$103$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m227lambda$pinShortcut$103$comveilrearPanel(final String str) {
        if (Shizuku.granted()) {
            Shizuku.Result helper = Shizuku.helper(getApplicationContext(), "cmd", "appops", "set", getPackageName(), "10017", "allow");
            Log.i("Veil", "shortcut permission " + helper.code + " " + helper.out);
        }
        runOnUiThread(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda38
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m226lambda$pinShortcut$102$comveilrearPanel(str);
            }
        });
    }

    /* renamed from: lambda$pinShortcut$102$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m226lambda$pinShortcut$102$comveilrearPanel(String str) {
        if (this.closed || !str.equals(castPackage())) {
            return;
        }
        requestPin(str);
    }

    private void requestPin(String str) {
        this.pinAsked = true;
        ShortcutManager shortcutManager = (ShortcutManager) getSystemService(ShortcutManager.class);
        if (shortcutManager == null || !shortcutManager.isRequestPinShortcutSupported()) {
            pinFeedback("桌面不支持添加快捷方式，可长按 Veil 图标使用");
            return;
        }
        if (resolveLauncher(str) == null) {
            pinFeedback("找不到应用的桌面入口");
            return;
        }
        try {
            ShortcutInfo appShortcut = appShortcut(str, shortcutLabel(str));
            shortcutManager.updateShortcuts(Collections.singletonList(appShortcut));
            pinFeedback(shortcutManager.requestPinShortcut(appShortcut, null) ? "已请求添加，如有系统弹窗请确认" : "桌面未接受快捷方式请求，请检查权限");
        } catch (RuntimeException e) {
            pinFeedback("无法添加快捷方式，请检查桌面权限");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void openShortcutPermission() {
        try {
            startActivity(new Intent("miui.intent.action.APP_PERM_EDITOR").putExtra("extra_pkgname", getPackageName()));
        } catch (RuntimeException e) {
            startActivity(new Intent("android.settings.APPLICATION_DETAILS_SETTINGS", Uri.parse("package:" + getPackageName())));
        }
    }

    private void givePermissions() {
        if (this.permissionsAsked || !Shizuku.granted()) {
            return;
        }
        this.permissionsAsked = true;
        this.worker.execute(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda101
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m193lambda$givePermissions$105$comveilrearPanel();
            }
        });
    }

    /* renamed from: lambda$givePermissions$105$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m193lambda$givePermissions$105$comveilrearPanel() {
        KeepAlive.permissions(getApplicationContext());
        Shizuku.Result helper = Shizuku.helper(getApplicationContext(), "appwidget", "grantbind", "--package", getPackageName(), "--user", "0");
        Log.i("VeilWidget", "grantbind " + helper.code + " " + helper.out);
        this.handler.post(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda157
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m192lambda$givePermissions$104$comveilrearPanel();
            }
        });
        if (!this.backgroundAllowed && KeepAlive.enabled(this)) {
            KeepAlive.allow(getApplicationContext(), true);
            this.backgroundAllowed = true;
        }
    }

    /* renamed from: lambda$givePermissions$104$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m192lambda$givePermissions$104$comveilrearPanel() {
        if (this.closed) {
            return;
        }
        this.autoBound.clear();
        syncStaticWidget();
    }

    void autoProject() {
        if (this.autoProjected || this.running || !Shizuku.granted() || !this.prefs.getBoolean("setupDone", false)) {
            return;
        }
        if (this.castAsked || this.broughtBack || this.prefs.getBoolean(AUTO_CAST, true)) {
            this.autoProjected = true;
            this.handler.post(new Panel$$ExternalSyntheticLambda1(this));
        }
    }

    SeekBar slider(int i, final IntChange intChange) {
        SeekBar seekBar = new SeekBar(this);
        seekBar.setMax(i);
        seekBar.setProgressTintList(ColorStateList.valueOf(-1184279));
        seekBar.setThumbTintList(ColorStateList.valueOf(-1184279));
        this.body.addView(seekBar, new LinearLayout.LayoutParams(-1, dp(BIND_REAR_WIDGET)));
        seekBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener(this) { // from class: com.veil.rear.Panel.8
            final /* synthetic */ Panel this$0;

            {
                this.this$0 = this;
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar2, int i2, boolean z) {
                if (z) {
                    intChange.on(i2);
                }
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar2) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar2) {
            }
        });
        return seekBar;
    }

    int[] previewSize() {
        DisplayMetrics displayMetrics = getResources().getDisplayMetrics();
        Display display = ((DisplayManager) getSystemService(DisplayManager.class)).getDisplay(1);
        float f = 904.0f;
        float f2 = 572.0f;
        if (display != null) {
            DisplayMetrics displayMetrics2 = new DisplayMetrics();
            display.getRealMetrics(displayMetrics2);
            f = (displayMetrics.xdpi * 904.0f) / displayMetrics2.xdpi;
            f2 = (displayMetrics.ydpi * 572.0f) / displayMetrics2.ydpi;
        }
        float dp = displayMetrics.widthPixels - dp(40);
        if (f > dp) {
            f2 *= dp / f;
            f = dp;
        }
        return new int[]{Math.round(f), Math.round(f2)};
    }

    void applyCrop() {
        this.prefs.edit().putInt("cropW", this.width).putInt("cropH", this.height).apply();
        apply();
    }

    void renderPreview() {
        if (this.preview == null) {
            return;
        }
        if (this.picking) {
            renderPickPreview();
            return;
        }
        Bitmap createBitmap = Bitmap.createBitmap(REAR_W, REAR_H, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(createBitmap);
        if (this.widgetMode) {
            FrameLayout frameLayout = this.rearWidgetCanvas;
            if (frameLayout != null && frameLayout.getWidth() > 0 && frameLayout.getHeight() > 0) {
                canvas.scale(904.0f / frameLayout.getWidth(), 572.0f / frameLayout.getHeight());
                frameLayout.draw(canvas);
            }
            this.preview.setImageBitmap(createBitmap);
            return;
        }
        if (isStatic() && this.staticView != null && this.staticView.getWidth() > 0) {
            canvas.scale(904.0f / this.staticView.getWidth(), 572.0f / this.staticView.getHeight());
            this.staticView.draw(canvas);
            this.preview.setImageBitmap(createBitmap);
            return;
        }
        canvas.drawColor(-16777216);
        int i = 904 - this.width;
        int i2 = (572 - this.height) / 2;
        if (this.lastFrame != null) {
            canvas.drawBitmap(this.lastFrame, (Rect) null, new Rect(0, 0, REAR_W, REAR_H), new Paint(2));
        }
        Paint paint = new Paint();
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(3.0f);
        paint.setColor(-1073690464);
        canvas.drawRect(i + 1.5f, i2 + 1.5f, (i + this.width) - 1.5f, (i2 + this.height) - 1.5f, paint);
        this.preview.setImageBitmap(createBitmap);
    }

    private void renderPickPreview() {
        Bitmap createBitmap = Bitmap.createBitmap(REAR_W, REAR_H, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(createBitmap);
        canvas.drawColor(-16777216);
        if (this.lastFrame != null) {
            canvas.drawBitmap(this.lastFrame, (Rect) null, new Rect(0, 0, REAR_W, REAR_H), new Paint(2));
        }
        Paint paint = new Paint(1);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(2.0f);
        paint.setColor(1442840575);
        canvas.drawRect(this.pickAppX, this.pickAppY, this.pickAppX + this.pickAppW, this.pickAppY + this.pickAppH, paint);
        if (this.boxW > 0.0f && this.boxH > 0.0f) {
            Paint paint2 = new Paint();
            paint2.setColor(1711276032);
            canvas.drawRect(this.pickAppX, this.pickAppY, this.pickAppW + this.pickAppX, this.boxY, paint2);
            canvas.drawRect(this.pickAppX, this.boxH + this.boxY, this.pickAppW + this.pickAppX, this.pickAppH + this.pickAppY, paint2);
            canvas.drawRect(this.pickAppX, this.boxY, this.boxX, this.boxH + this.boxY, paint2);
            canvas.drawRect(this.boxW + this.boxX, this.boxY, this.pickAppW + this.pickAppX, this.boxH + this.boxY, paint2);
            Paint paint3 = new Paint(1);
            paint3.setStyle(Paint.Style.STROKE);
            paint3.setStrokeWidth(4.0f);
            paint3.setColor(-16725856);
            canvas.drawRect(this.boxX, this.boxY, this.boxX + this.boxW, this.boxY + this.boxH, paint3);
        }
        this.preview.setImageBitmap(createBitmap);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void pickTouch(View view, MotionEvent motionEvent) {
        float clampFloat = clampFloat((motionEvent.getX() * 904.0f) / view.getWidth(), this.pickAppX, this.pickAppX + this.pickAppW);
        float clampFloat2 = clampFloat((motionEvent.getY() * 572.0f) / view.getHeight(), this.pickAppY, this.pickAppY + this.pickAppH);
        if (motionEvent.getActionMasked() == 0) {
            this.pickDownX = clampFloat;
            this.pickDownY = clampFloat2;
            this.boxX = clampFloat;
            this.boxY = clampFloat2;
            this.boxW = 0.0f;
            this.boxH = 0.0f;
        } else {
            this.boxX = Math.min(this.pickDownX, clampFloat);
            this.boxY = Math.min(this.pickDownY, clampFloat2);
            this.boxW = Math.abs(clampFloat - this.pickDownX);
            this.boxH = Math.abs(clampFloat2 - this.pickDownY);
        }
        renderPreview();
    }

    private void enterPicking() {
        if (!this.running || this.video == null || this.virtual == null || isStatic() || this.widgetMode) {
            this.status.setText("请先用 3D 投屏，再框选取景");
            return;
        }
        this.saveScale = this.scale;
        this.saveLeft = this.left;
        this.saveTop = this.top;
        this.saveW = this.width;
        this.saveH = this.height;
        this.pickFit = Math.min(904.0f / fw(), 572.0f / fh());
        this.pickAppW = fw() * this.pickFit;
        this.pickAppH = fh() * this.pickFit;
        this.pickAppX = (904.0f - this.pickAppW) / 2.0f;
        this.pickAppY = (572.0f - this.pickAppH) / 2.0f;
        this.width = REAR_W;
        this.height = REAR_H;
        this.scale = this.pickFit;
        this.left = this.pickAppX;
        this.top = this.pickAppY;
        this.picking = true;
        this.boxW = 0.0f;
        this.boxH = 0.0f;
        updateGpuGeometry();
        renderPreview();
        this.pickStart.setVisibility(8);
        this.pickApply.setVisibility(0);
        this.pickCancel.setVisibility(0);
        this.status.setText("在预览里拖出要显示的区域，再点「应用框选」");
    }

    private void applyFrameSelect() {
        float fw;
        float fh;
        float f;
        float f2;
        if (this.picking) {
            if (this.boxW <= 4.0f || this.boxH <= 4.0f) {
                fw = fw();
                fh = fh();
                f = 0.0f;
                f2 = 0.0f;
            } else {
                f = (this.boxX - this.pickAppX) / this.pickFit;
                f2 = (this.boxY - this.pickAppY) / this.pickFit;
                fw = this.boxW / this.pickFit;
                fh = this.boxH / this.pickFit;
            }
            this.width = this.saveW;
            this.height = this.saveH;
            this.scale = Math.min(this.width / fw, this.height / fh);
            this.left = (this.width / 2.0f) - ((f + (fw / 2.0f)) * this.scale);
            this.top = (this.height / 2.0f) - ((f2 + (fh / 2.0f)) * this.scale);
            this.picking = false;
            if (this.cropW != null) {
                this.cropW.setProgress(this.width - 160);
            }
            if (this.cropH != null) {
                this.cropH.setProgress(this.height - 160);
            }
            applyCrop();
            endPicking();
            this.status.setText("已框选取景");
        }
    }

    private void cancelPicking() {
        if (!this.picking) {
            endPicking();
            return;
        }
        this.scale = this.saveScale;
        this.left = this.saveLeft;
        this.top = this.saveTop;
        this.width = this.saveW;
        this.height = this.saveH;
        this.picking = false;
        if (this.cropW != null) {
            this.cropW.setProgress(this.width - 160);
        }
        if (this.cropH != null) {
            this.cropH.setProgress(this.height - 160);
        }
        applyCrop();
        endPicking();
        this.status.setText("已取消框选");
    }

    private void endPicking() {
        this.picking = false;
        if (this.pickStart != null) {
            this.pickStart.setVisibility(0);
        }
        if (this.pickApply != null) {
            this.pickApply.setVisibility(8);
        }
        if (this.pickCancel != null) {
            this.pickCancel.setVisibility(8);
        }
    }

    void apply() {
        this.left = Math.max(30.0f - (fw() * this.scale), Math.min(this.width - 30, this.left));
        this.top = Math.max(30.0f - (fh() * this.scale), Math.min(this.height - 30, this.top));
        if (this.zoomValue != null) {
            this.zoomValue.setText(percent(this.scale));
        }
        if (this.values != null) {
            this.values.setText("X " + Math.round(this.left) + "      Y " + Math.round(this.top));
        }
        if (this.cropValues != null) {
            this.cropValues.setText("裁切 宽 " + this.width + " × 高 " + this.height + "（背屏 904 × 572）");
        }
        renderPreview();
        this.prefs.edit().putFloat("left", this.left).putFloat("top", this.top).putFloat("scale", this.scale).putInt("cutY", this.cutY).putInt("cutH", this.cutH).apply();
        updateGpuGeometry();
    }

    private float[] castBounds(int i, int i2) {
        float[] fArr = this.prompt;
        if (fArr != null) {
            float min = Math.min(1.0f, (this.height - 24) / Math.max(1.0f, ((fArr[1] - fArr[0]) * fh()) * this.scale));
            return new RearFit(i, i2, this.rearCamera).bounds(this.width, this.height, this.scale * min, this.left + (((fw() * this.scale) * (1.0f - min)) / 2.0f), RearFit.centred(fArr[0], fArr[1], this.height, fh() * this.scale * min), fw(), fh(), 0.0f, 0.0f);
        }
        return new RearFit(i, i2, this.rearCamera).bounds(this.width, this.height, this.scale, this.left, this.top, fw(), fh(), this.cutY / 1324.0f, (this.cutH * this.cutShown) / 1324.0f);
    }

    private void openCut(boolean z) {
        if (this.cutOpen == z) {
            return;
        }
        this.cutOpen = z;
        if (this.cutMove != null) {
            this.cutMove.cancel();
        }
        this.cutMove = ValueAnimator.ofFloat(this.cutShown, z ? 0.0f : 1.0f).setDuration(180L);
        this.cutMove.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda6
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                Panel.this.m217lambda$openCut$106$comveilrearPanel(valueAnimator);
            }
        });
        this.cutMove.start();
    }

    /* renamed from: lambda$openCut$106$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m217lambda$openCut$106$comveilrearPanel(ValueAnimator valueAnimator) {
        this.cutShown = ((Float) valueAnimator.getAnimatedValue()).floatValue();
        updateGpuGeometry();
    }

    private void resetCut() {
        if (this.cutMove != null) {
            this.cutMove.cancel();
        }
        this.cutOpen = false;
        this.cutShown = 1.0f;
        if (this.video != null) {
            this.video.watchScroll(null);
        }
        this.cutWatch = false;
    }

    private void watchCut() {
        this.cutWatch = true;
        this.video.watchScroll(new Consumer() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda22
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                Panel.this.m263lambda$watchCut$107$comveilrearPanel((Boolean) obj);
            }
        });
    }

    /* renamed from: lambda$watchCut$107$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m263lambda$watchCut$107$comveilrearPanel(Boolean bool) {
        if (this.cutWatch) {
            openCut(bool.booleanValue());
            if (!bool.booleanValue()) {
                this.cutWatch = false;
            }
        }
    }

    private void scrolled(MotionEvent motionEvent) {
        if (this.cutH <= 0 || this.video == null) {
            return;
        }
        switch (motionEvent.getActionMasked()) {
            case 0:
                this.video.held(true);
                if (!this.cutOpen && !this.cutWatch) {
                    this.video.rememberTop((this.cutY + this.cutH) / 1324.0f);
                    break;
                }
                break;
            case 1:
            case 3:
                this.video.held(false);
                break;
            case 2:
                float y = this.touchStartY - motionEvent.getY();
                if (!this.cutWatch && this.tracking && y > 24.0f && y > Math.abs(motionEvent.getX() - this.touchStartX)) {
                    watchCut();
                    break;
                }
                break;
        }
    }

    private void watchPrompts() {
        final ShellDisplay shellDisplay = this.virtual;
        if (shellDisplay == null || isStatic() || this.widgetMode || this.framer != null) {
            return;
        }
        if (this.promptWatch) {
            this.promptAgain = true;
            return;
        }
        this.promptWatch = true;
        this.promptAgain = false;
        final String castPackage = castPackage();
        Thread thread = new Thread(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda52
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m268lambda$watchPrompts$111$comveilrearPanel(shellDisplay, castPackage);
            }
        }, "prompts");
        thread.setDaemon(true);
        thread.start();
    }

    /* renamed from: lambda$watchPrompts$111$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m268lambda$watchPrompts$111$comveilrearPanel(final ShellDisplay shellDisplay, String str) {
        Shizuku.helperLines(getApplicationContext(), new Consumer() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda76
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                Panel.this.m266lambda$watchPrompts$109$comveilrearPanel(shellDisplay, (String) obj);
            }
        }, "prompt", String.valueOf(shellDisplay.id), str, "show", "10000");
        this.handler.post(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda77
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m267lambda$watchPrompts$110$comveilrearPanel(shellDisplay);
            }
        });
    }

    /* renamed from: lambda$watchPrompts$109$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m266lambda$watchPrompts$109$comveilrearPanel(final ShellDisplay shellDisplay, final String str) {
        Log.i("VeilPrompt", str.startsWith("PRESSED") ? "notice closed" : str);
        this.handler.post(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda21
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m265lambda$watchPrompts$108$comveilrearPanel(shellDisplay, str);
            }
        });
    }

    /* renamed from: lambda$watchPrompts$108$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m265lambda$watchPrompts$108$comveilrearPanel(ShellDisplay shellDisplay, String str) {
        if (this.virtual != shellDisplay) {
            return;
        }
        if (str.startsWith("SHOW:")) {
            try {
                String[] split = str.substring(5).split(",");
                reveal(Float.parseFloat(split[0]) / 1324.0f, Float.parseFloat(split[1]) / 1324.0f);
                return;
            } catch (RuntimeException e) {
                Log.w("VeilPrompt", str);
                return;
            }
        }
        if (str.equals("GONE")) {
            reveal(0.0f, 0.0f);
        }
    }

    /* renamed from: lambda$watchPrompts$110$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m267lambda$watchPrompts$110$comveilrearPanel(ShellDisplay shellDisplay) {
        this.promptWatch = false;
        reveal(0.0f, 0.0f);
        if (!this.promptAgain || this.virtual != shellDisplay) {
            return;
        }
        watchPrompts();
    }

    private void reveal(float f, float f2) {
        float[] fArr = this.prompt;
        this.prompt = null;
        if (f2 > f && this.video != null && this.video.getHeight() > 0) {
            float[] castBounds = castBounds(this.video.getWidth(), this.video.getHeight());
            float f3 = castBounds[9] * castBounds[3];
            float f4 = castBounds[1] + (castBounds[3] * f);
            float f5 = castBounds[1] + (castBounds[3] * f2);
            boolean z = castBounds[9] > 0.0f && f < castBounds[8] + castBounds[9] && f2 > castBounds[8];
            if (f >= castBounds[8] + castBounds[9]) {
                f4 -= f3;
                f5 -= f3;
            }
            if (z || f4 < castBounds[5] || f5 > castBounds[7]) {
                this.prompt = new float[]{f, f2};
            }
        }
        if (fArr != null || this.prompt != null) {
            updateGpuGeometry();
        }
    }

    void updateGpuGeometry() {
        if (this.video == null) {
            return;
        }
        int width = this.video.getWidth();
        int height = this.video.getHeight();
        if (width <= 0 || height <= 0) {
            return;
        }
        this.video.geometry(castBounds(width, height));
    }

    static boolean inputRefused(String str) {
        return str.contains(NO_INPUT) || str.contains("INJECT_EVENTS");
    }

    private static boolean inputOff() {
        try {
            return "0".equals(Shizuku.output("getprop", "persist.security.adbinput"));
        } catch (IOException e) {
            return false;
        }
    }

    private void castByUser(final Runnable runnable) {
        if (this.checkingInput) {
            return;
        }
        this.checkingInput = true;
        this.afterInput = null;
        this.worker.execute(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda13
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m177lambda$castByUser$113$comveilrearPanel(runnable);
            }
        });
    }

    /* renamed from: lambda$castByUser$113$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m177lambda$castByUser$113$comveilrearPanel(final Runnable runnable) {
        final boolean inputOff = inputOff();
        this.handler.post(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda78
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m176lambda$castByUser$112$comveilrearPanel(inputOff, runnable);
            }
        });
    }

    /* renamed from: lambda$castByUser$112$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m176lambda$castByUser$112$comveilrearPanel(boolean z, Runnable runnable) {
        this.checkingInput = false;
        if (isDestroyed()) {
            return;
        }
        Log.i("VeilPanel", "the user starts the cast, input switch " + (z ? "off" : "not off"));
        if (!z || !this.shown) {
            runnable.run();
        } else {
            showInputHelp(runnable);
        }
    }

    private void inputAgain() {
        if ((this.inputBlocked || this.afterInput != null) && Shizuku.granted()) {
            this.worker.execute(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda107
                @Override // java.lang.Runnable
                public final void run() {
                    Panel.this.m196lambda$inputAgain$115$comveilrearPanel();
                }
            });
        }
    }

    /* renamed from: lambda$inputAgain$115$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m196lambda$inputAgain$115$comveilrearPanel() {
        if (inputOff()) {
            return;
        }
        this.handler.post(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda75
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m195lambda$inputAgain$114$comveilrearPanel();
            }
        });
    }

    /* renamed from: lambda$inputAgain$114$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m195lambda$inputAgain$114$comveilrearPanel() {
        Runnable runnable = this.afterInput;
        this.afterInput = null;
        this.inputBlocked = false;
        updateHome();
        if (runnable == null || isDestroyed()) {
            return;
        }
        runnable.run();
    }

    void showInputHelp() {
        showInputHelp(null);
    }

    private void showInputHelp(final Runnable runnable) {
        this.inputAsked = true;
        new AlertDialog.Builder(this).setTitle("还差一个开关").setMessage("「USB 调试（安全设置）」没有打开，3D 投屏里的点按、背屏自动亮屏都用不了。\n\n到「设置 → 更多设置 → 开发者选项」，先打开「USB 调试」，再打开「USB 调试（安全设置）」。" + (runnable == null ? "打开后重新投屏。" : "打开后回到 Veil，会自动开始投屏。") + "\n\n系统可能会要求登录小米账号并插着 SIM 卡。").setPositiveButton("去打开", new DialogInterface.OnClickListener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda134
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                Panel.this.m235lambda$showInputHelp$116$comveilrearPanel(runnable, dialogInterface, i);
            }
        }).setNegativeButton(runnable == null ? "先这样用" : "仍然投屏", new DialogInterface.OnClickListener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda135
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                Panel.lambda$showInputHelp$117(runnable, dialogInterface, i);
            }
        }).show();
    }

    /* renamed from: lambda$showInputHelp$116$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m235lambda$showInputHelp$116$comveilrearPanel(Runnable runnable, DialogInterface dialogInterface, int i) {
        this.afterInput = runnable;
        try {
            startActivity(new Intent("android.settings.APPLICATION_DEVELOPMENT_SETTINGS"));
        } catch (Exception e) {
            Toast.makeText(this, "请到系统设置里打开开发者选项", 1).show();
        }
    }

    static /* synthetic */ void lambda$showInputHelp$117(Runnable runnable, DialogInterface dialogInterface, int i) {
        if (runnable != null) {
            runnable.run();
        }
    }

    private void askForInput() {
        if (!this.inputBlocked || this.inputAsked || !this.shown || isFinishing()) {
            return;
        }
        showInputHelp();
    }

    static String stageFailure(String str) {
        return inputRefused(str) ? "投屏失败：请先打开「USB 调试（安全设置）」" : str.contains("ERR:") ? "投屏失败：Shizuku 没有响应，请确认它在运行" : "投屏失败：背屏页面没有起来，请再试一次";
    }

    void start() {
        Log.i("VeilPanel", "start, " + stateLine() + (this.updateRequired ? ", update required" : ""));
        if (this.updateRequired) {
            return;
        }
        if (!Shizuku.connect(this) || !Shizuku.granted()) {
            this.status.setText("请先启动 Shizuku 并点授权");
            return;
        }
        final boolean z = false;
        if (this.running && this.rear != null && !this.rear.isDestroyed() && (this.widgetMode || isStatic() || this.pending != null)) {
            final boolean z2 = this.rearHomeRequested;
            this.rearHomeRequested = false;
            this.worker.execute(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda58
                @Override // java.lang.Runnable
                public final void run() {
                    Panel.this.m252lambda$start$118$comveilrearPanel(z2);
                }
            });
            return;
        }
        if (this.running && this.rear == null) {
            return;
        }
        Display display = ((DisplayManager) getSystemService(DisplayManager.class)).getDisplay(1);
        Point point = new Point();
        if (display != null && display.isValid()) {
            display.getRealSize(point);
        }
        if (point.y <= 0 || point.x <= point.y) {
            String str = point.y <= 0 ? "未检测到背屏" : "背屏未处于横屏状态";
            this.status.setText(str);
            if (!this.shown || this.quiet) {
                return;
            }
            Toast.makeText(this, str, 0).show();
            return;
        }
        try {
            this.rearHomeRequested = false;
            this.running = true;
            this.staging = true;
            this.status.setText("正在移动画面到背屏");
            updateHome();
            KeepAlive.start(this);
            if (this.shown && !this.quiet) {
                z = true;
            }
            this.worker.execute(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda59
                @Override // java.lang.Runnable
                public final void run() {
                    Panel.this.m254lambda$start$120$comveilrearPanel(z);
                }
            });
        } catch (Exception e) {
            stop();
            this.status.setText(e.toString());
        }
    }

    /* renamed from: lambda$start$118$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m252lambda$start$118$comveilrearPanel(boolean z) {
        Shizuku.helper(this, "input", "-d", "1", "keyevent", "KEYCODE_WAKEUP");
        if (z) {
            Shizuku.helper(this, "front", getPackageName());
            startRearGuard();
        }
    }

    /* renamed from: lambda$start$120$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m254lambda$start$120$comveilrearPanel(boolean z) {
        if (!this.backgroundAllowed && KeepAlive.enabled(this)) {
            KeepAlive.allow(getApplicationContext(), true);
            this.backgroundAllowed = true;
        }
        if (this.codes == null) {
            this.codes = loadCodes();
        }
        Shizuku.helper(this, "am", "force-stop", "--user", "0", "com.veil.app.dev");
        String str = "dumpsys activity activities | sed -n 's/.*Task{[^ ]* #\\([0-9]*\\).*A=[^ ]*:" + "com.veil.app".replace(".", "\\.") + "\\.screen .*/\\1/p' | head -1";
        String str2 = "old=$(" + str + "); if [ -n \"$old\" ]; then am stack remove \"$old\"; sleep 0.6; fi; ";
        final Shizuku.Result helper = Shizuku.helper(this, "sh", "-c", "pic(){ dumpsys SurfaceFlinger --list | awk -v t=\"$task\" '{s=$0;sub(/^RequestedLayerState[{]/,\"\",s);sub(/[}]$/,\"\",s);if(match(s,/#[0-9]+( [A-Za-z]+=[^ ]*)*$/)){n=substr(s,1,RSTART-1);r=substr(s,RSTART+1);i=r+0;name[i]=n;if(match(r,/parentId=[0-9]+/))up[i]=substr(r,RSTART+9,RLENGTH-9)+0;if(n==\"Task=\" t)me=i}}END{if(me==\"\"||up[me]==\"\"){print \"unknown\";exit}m=name[up[me]]~/^DefaultTaskDisplayArea/?\"still\":\"moving\";for(i=me;i!=\"\"&&k<40;k++){if(name[i]~/^Display [0-9]+ /){split(name[i],a,\" \");print a[2],m;exit}i=up[i]}print \"unknown\"}'; }; settled(){ k=0; ok=0; while [ $k -lt $3 ]; do p=$(pic); case \"$p\" in \"$1 still\") ok=$((ok+1));; unknown) ok=$((ok+1)); sleep 0.15;; *) ok=0;; esac; [ $ok -ge $2 ] && return 0; k=$((k+1)); sleep 0.08; done; return 1; }; for n in 1 2 3; do " + str2 + "input -d 1 keyevent KEYCODE_WAKEUP; " + ("am start -W --display 0 -f 0x10010000 -n com.veil.app/com.veil.rear.Screen") + "; " + (z ? "am start -W --display 0 -f 0x00010000 -n com.veil.app/com.veil.rear.Panel --activity-reorder-to-front; " : "") + "sleep 0.3; task=$(" + str + "); if [ -n \"$task\" ]; then settled 0 3 25; was=$p; cmd activity display move-stack \"$task\" 1; if settled 1 5 20; then echo \"PIC try $n: $was, then $p\"; if " + ("dumpsys activity activities | awk '/^Display #/{rear=($2==\"#1\")} rear && /" + "com.veil.app".replace(".", "[.]") + "\\/com[.]veil[.]rear[.]Screen/{found=1} END{exit !found}'") + "; then " + ("{ input -d 1 keyevent KEYCODE_WAKEUP || echo VEIL_NO_INPUT; }") + "; exit 0; fi; else echo \"PIC try $n: $was, then $p, again\"; fi; else echo \"PIC try $n: no page\"; fi; sleep 1; done; " + str2 + "echo 背屏页面没有起来; exit 1");
        for (String str3 : helper.out.split("\n")) {
            if (str3.startsWith("PIC ")) {
                Log.i("VeilPanel", str3);
            }
        }
        if (helper.code == 0 && !Shizuku.keepAliveRunning()) {
            startRearGuard();
        }
        this.handler.post(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda102
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m253lambda$start$119$comveilrearPanel(helper);
            }
        });
    }

    /* renamed from: lambda$start$119$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m253lambda$start$119$comveilrearPanel(Shizuku.Result result) {
        this.staging = false;
        this.inputBlocked = inputRefused(result.out);
        if (this.inputBlocked) {
            Log.w("VeilKeep", "shell input refused");
        }
        if (result.code == 0) {
            openSurface();
            KeepAlive.wanted(this, true);
        } else {
            Log.w("VeilKeep", "stage " + result.out);
            stop();
            String stageFailure = stageFailure(result.out);
            this.status.setText(stageFailure);
            if (this.shown && !this.inputBlocked) {
                Toast.makeText(this, stageFailure, 1).show();
            }
            retryLater();
        }
        askForInput();
        updateHome();
    }

    ShellDisplay.Codes loadCodes() {
        String str = "codes:" + Build.FINGERPRINT;
        String string = this.prefs.getString(str, null);
        if (string == null) {
            Shizuku.Result helper = Shizuku.helper(this, "codes");
            if (!helper.ok()) {
                return null;
            }
            string = helper.out.substring(helper.out.indexOf("OK:codes:") + 9).trim();
            this.prefs.edit().putString(str, string).apply();
        }
        String[] split = string.split(":");
        return new ShellDisplay.Codes(Integer.parseInt(split[0]), Integer.parseInt(split[1]), Integer.parseInt(split[2]));
    }

    private void previewOfficialCar(Bitmap bitmap) {
        if (this.widgetCarPhoto == null) {
            return;
        }
        if (bitmap == null && this.shownWidgetPhoto == null) {
            return;
        }
        if (bitmap == null || this.shownWidgetPhoto == null || !bitmap.sameAs(this.shownWidgetPhoto)) {
            this.shownWidgetPhoto = bitmap;
            this.widgetCarPhoto.setImageBitmap(bitmap);
            this.widgetCarPhoto.setVisibility(bitmap == null ? 8 : 0);
        }
    }

    private static String carWidgetKey(String str) {
        return "carWidget:" + str;
    }

    int boundCarWidgetId() {
        int i = this.prefs.getInt(carWidgetKey(castPackage()), 0);
        CarWidgetProfile forProvider = CarWidgetProfile.forProvider(AppWidgetManager.getInstance(this).getAppWidgetInfo(i));
        if (forProvider == null || !forProvider.pkg.equals(castPackage())) {
            return 0;
        }
        return i;
    }

    private void dropUnusedWidgets() {
        HashSet hashSet = new HashSet();
        for (Map.Entry<String, ?> entry : this.prefs.getAll().entrySet()) {
            if (entry.getKey().equals("rearWidgetId") || entry.getKey().startsWith("carWidget:")) {
                hashSet.add(entry.getValue());
            }
        }
        for (int i : rearWidgetHost().getAppWidgetIds()) {
            if (i != this.pendingWidgetId && !hashSet.contains(Integer.valueOf(i))) {
                rearWidgetHost().deleteAppWidgetId(i);
            }
        }
    }

    private void widgetNote(String str) {
        this.pinNote = str;
        showCar();
        if ("setup".equals(this.pageName)) {
            buildSetup();
        }
    }

    private void openCarWidgetControls() {
        KeyguardManager keyguardManager;
        if (this.staging || !this.shown || this.officialControlDialog != null || (keyguardManager = (KeyguardManager) getSystemService(KeyguardManager.class)) == null || keyguardManager.isKeyguardLocked() || keyguardManager.isDeviceLocked()) {
            return;
        }
        final AppWidgetManager appWidgetManager = AppWidgetManager.getInstance(this);
        final int i = this.prefs.getInt(carWidgetKey(castPackage()), 0);
        final AppWidgetProviderInfo appWidgetInfo = appWidgetManager.getAppWidgetInfo(i);
        CarWidgetProfile forProvider = CarWidgetProfile.forProvider(appWidgetInfo);
        if (forProvider == null) {
            pickCarWidget();
            return;
        }
        if (this.running) {
            new AlertDialog.Builder(this).setTitle("暂停背屏并打开车控卡片？").setMessage("手机和背屏共用这张官方卡片。停止背屏显示后，可在手机端手动操作。").setNegativeButton("取消", (DialogInterface.OnClickListener) null).setPositiveButton("暂停并打开", new DialogInterface.OnClickListener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda69
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i2) {
                    Panel.this.m213lambda$openCarWidgetControls$121$comveilrearPanel(dialogInterface, i2);
                }
            }).show();
            return;
        }
        AppWidgetHost rearWidgetHost = rearWidgetHost();
        try {
            final LinearLayout linearLayout = new LinearLayout(this);
            linearLayout.setOrientation(1);
            linearLayout.setPadding(dp(12), dp(8), dp(12), dp(8));
            final TextView textView = new TextView(this);
            textView.setText("默认只读。请核对车辆，点下方按钮后再手动操作官方卡片。");
            linearLayout.addView(textView);
            final CarWidgetControlView carWidgetControlView = new CarWidgetControlView(this, new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda70
                @Override // java.lang.Runnable
                public final void run() {
                    textView.setText("车控已锁定。要继续操作，请重新启用。");
                }
            });
            final AppWidgetHostView createView = rearWidgetHost.createView(this, i, appWidgetInfo);
            carWidgetControlView.addView(createView, new FrameLayout.LayoutParams(-1, -1));
            linearLayout.addView(carWidgetControlView, new LinearLayout.LayoutParams(-1, dp(forProvider.heightDp)));
            carWidgetControlView.addOnLayoutChangeListener(new View.OnLayoutChangeListener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda71
                @Override // android.view.View.OnLayoutChangeListener
                public final void onLayoutChange(View view, int i2, int i3, int i4, int i5, int i6, int i7, int i8, int i9) {
                    Panel.this.m214lambda$openCarWidgetControls$123$comveilrearPanel(createView, view, i2, i3, i4, i5, i6, i7, i8, i9);
                }
            });
            final AlertDialog create = new AlertDialog.Builder(this).setTitle(forProvider.label + " · 官方车控卡片").setView(linearLayout).setNegativeButton("关闭", (DialogInterface.OnClickListener) null).setPositiveButton("启用点按（30 秒）", (DialogInterface.OnClickListener) null).create();
            this.officialControlDialog = create;
            create.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda72
                @Override // android.content.DialogInterface.OnDismissListener
                public final void onDismiss(DialogInterface dialogInterface) {
                    Panel.this.m215lambda$openCarWidgetControls$124$comveilrearPanel(carWidgetControlView, linearLayout, create, dialogInterface);
                }
            });
            create.show();
            create.getWindow().addFlags(8192);
            Button button = create.getButton(-1);
            button.setFilterTouchesWhenObscured(true);
            button.setOnClickListener(new View.OnClickListener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda73
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    Panel.this.m216lambda$openCarWidgetControls$125$comveilrearPanel(appWidgetManager, i, appWidgetInfo, create, carWidgetControlView, textView, view);
                }
            });
            rearWidgetHost.startListening();
        } catch (RuntimeException e) {
            if (this.officialControlDialog != null) {
                this.officialControlDialog.dismiss();
            } else {
                restWidgetHost();
            }
            this.status.setText("无法显示官方车控卡片，请在车主 App 中确认已登录和绑定。");
        }
    }

    /* renamed from: lambda$openCarWidgetControls$121$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m213lambda$openCarWidgetControls$121$comveilrearPanel(DialogInterface dialogInterface, int i) {
        userStop();
        openCarWidgetControls();
    }

    /* renamed from: lambda$openCarWidgetControls$123$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m214lambda$openCarWidgetControls$123$comveilrearPanel(AppWidgetHostView appWidgetHostView, View view, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
        int i9 = i3 - i;
        if (i9 == i7 - i5 && i4 - i2 == i8 - i6) {
            return;
        }
        float f = getResources().getDisplayMetrics().density;
        int round = Math.round(i9 / f);
        int round2 = Math.round((i4 - i2) / f);
        if (round > 0 && round2 > 0) {
            Bundle bundle = new Bundle();
            bundle.putInt("appWidgetCategory", 1);
            appWidgetHostView.updateAppWidgetSize(bundle, round, round2, round, round2);
        }
    }

    /* renamed from: lambda$openCarWidgetControls$124$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m215lambda$openCarWidgetControls$124$comveilrearPanel(CarWidgetControlView carWidgetControlView, LinearLayout linearLayout, AlertDialog alertDialog, DialogInterface dialogInterface) {
        carWidgetControlView.disable();
        linearLayout.removeView(carWidgetControlView);
        if (this.officialControlDialog == alertDialog) {
            this.officialControlDialog = null;
        }
        restWidgetHost();
    }

    /* renamed from: lambda$openCarWidgetControls$125$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m216lambda$openCarWidgetControls$125$comveilrearPanel(AppWidgetManager appWidgetManager, int i, AppWidgetProviderInfo appWidgetProviderInfo, AlertDialog alertDialog, CarWidgetControlView carWidgetControlView, TextView textView, View view) {
        int i2 = this.prefs.getInt(carWidgetKey(castPackage()), 0);
        AppWidgetProviderInfo appWidgetInfo = appWidgetManager.getAppWidgetInfo(i2);
        if (i2 != i || appWidgetInfo == null || !appWidgetInfo.provider.equals(appWidgetProviderInfo.provider)) {
            alertDialog.dismiss();
        } else if (carWidgetControlView.enableTouch()) {
            textView.setText("点按已启用 30 秒。官方验证和实际车况仍以车主 App 为准。");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void pickCarWidget() {
        dropPendingBind();
        AppWidgetManager appWidgetManager = AppWidgetManager.getInstance(this);
        final ArrayList arrayList = new ArrayList();
        for (AppWidgetProviderInfo appWidgetProviderInfo : appWidgetManager.getInstalledProviders()) {
            if (appWidgetProviderInfo.provider.getPackageName().equals(castPackage()) && CarWidgetProfile.forProvider(appWidgetProviderInfo) != null) {
                arrayList.add(appWidgetProviderInfo);
            }
        }
        if (arrayList.isEmpty()) {
            widgetNote("没有找到" + castAppName() + "的小组件。请确认 App 已安装、登录并提供桌面小组件。");
            return;
        }
        if (arrayList.size() == 1) {
            this.bindingCarWidget = true;
            bindRearWidget((AppWidgetProviderInfo) arrayList.get(0));
            return;
        }
        String[] strArr = new String[arrayList.size()];
        for (int i = 0; i < arrayList.size(); i++) {
            AppWidgetProviderInfo appWidgetProviderInfo2 = (AppWidgetProviderInfo) arrayList.get(i);
            strArr[i] = CarWidgetProfile.forProvider(appWidgetProviderInfo2).label + " · " + appWidgetProviderInfo2.loadLabel(getPackageManager());
        }
        new AlertDialog.Builder(this).setTitle("选择官方车况小组件").setItems(strArr, new DialogInterface.OnClickListener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda142
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i2) {
                Panel.this.m222lambda$pickCarWidget$126$comveilrearPanel(arrayList, dialogInterface, i2);
            }
        }).setNegativeButton("取消", (DialogInterface.OnClickListener) null).show();
    }

    /* renamed from: lambda$pickCarWidget$126$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m222lambda$pickCarWidget$126$comveilrearPanel(ArrayList arrayList, DialogInterface dialogInterface, int i) {
        this.bindingCarWidget = true;
        bindRearWidget((AppWidgetProviderInfo) arrayList.get(i));
    }

    private void acceptWidgetBind(int i) {
        AppWidgetProviderInfo appWidgetInfo = AppWidgetManager.getInstance(this).getAppWidgetInfo(i);
        if (this.bindingCarWidget && CarWidgetProfile.forProvider(appWidgetInfo) == null) {
            rejectWidgetBind(i);
            widgetNote("小组件来源不匹配，未绑定");
        } else {
            if (this.bindingCarWidget && appWidgetInfo.configure != null && (appWidgetInfo.widgetFeatures & 4) == 0) {
                try {
                    rearWidgetHost().startAppWidgetConfigureActivityForResult(this, i, 0, 45, null);
                    return;
                } catch (RuntimeException e) {
                    rejectWidgetBind(i);
                    widgetNote("无法打开官方配置，原绑定未改变");
                    return;
                }
            }
            completeRearWidgetBind(i);
        }
    }

    private void dropPendingBind() {
        if (this.pendingWidgetId > 0) {
            rejectWidgetBind(this.pendingWidgetId);
        }
    }

    private void rejectWidgetBind(int i) {
        rearWidgetHost().deleteAppWidgetId(i);
        this.pendingWidgetId = 0;
        this.bindingCarWidget = false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void applyWidgetPlacement(boolean z) {
        AppWidgetHostView appWidgetHostView = this.rearWidgetView;
        if (appWidgetHostView == null) {
            return;
        }
        this.widgetX = Math.max(-452.0f, Math.min(452.0f, this.widgetX));
        this.widgetY = Math.max(-286.0f, Math.min(286.0f, this.widgetY));
        appWidgetHostView.setTranslationX(this.widgetX);
        appWidgetHostView.setTranslationY(this.widgetY);
        appWidgetHostView.setScaleX(this.widgetFit * this.widgetZoom);
        appWidgetHostView.setScaleY(this.widgetFit * this.widgetZoom);
        if (this.zoomValue != null) {
            this.zoomValue.setText(percent(this.widgetZoom));
        }
        if (this.values != null) {
            this.values.setText("小组件  X " + Math.round(this.widgetX) + "   Y " + Math.round(this.widgetY));
        }
        if (z) {
            this.prefs.edit().putFloat("widgetX", this.widgetX).putFloat("widgetY", this.widgetY).putFloat("widgetZoom", this.widgetZoom).apply();
        }
        renderPreview();
    }

    private AppWidgetHost rearWidgetHost() {
        if (this.rearWidgetHost == null) {
            this.rearWidgetHost = new AppWidgetHost(this, REAR_WIDGET_HOST_ID) { // from class: com.veil.rear.Panel.9
                @Override // android.appwidget.AppWidgetHost
                protected AppWidgetHostView onCreateView(Context context, int i, AppWidgetProviderInfo appWidgetProviderInfo) {
                    return new SharedCard(context);
                }
            };
        }
        return this.rearWidgetHost;
    }

    private void restWidgetHost() {
        if (this.rearWidgetHost == null || this.staticWidget != null || this.makerCard != null || this.widgetMode || this.officialControlDialog != null) {
            return;
        }
        this.rearWidgetHost.stopListening();
    }

    private void pickRearWidget() {
        dropPendingBind();
        this.bindingCarWidget = false;
        final ArrayList arrayList = new ArrayList(AppWidgetManager.getInstance(this).getInstalledProviders());
        arrayList.sort(Comparator.comparingInt(new ToIntFunction() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda154
            @Override // java.util.function.ToIntFunction
            public final int applyAsInt(Object obj) {
                return Panel.lambda$pickRearWidget$127((AppWidgetProviderInfo) obj);
            }
        }));
        String[] strArr = new String[arrayList.size()];
        for (int i = 0; i < arrayList.size(); i++) {
            AppWidgetProviderInfo appWidgetProviderInfo = (AppWidgetProviderInfo) arrayList.get(i);
            String className = appWidgetProviderInfo.provider.getClassName();
            if (className.equals("com.lynkco.vehicle.widget.ListWidgetProvider")) {
                strArr[i] = "领克 · 横条";
            } else if (className.equals("com.lynkco.vehicle.widget.SmallWidget")) {
                strArr[i] = "领克 · 方形";
            } else {
                strArr[i] = appWidgetProviderInfo.loadLabel(getPackageManager()) + " · " + appWidgetProviderInfo.provider.getPackageName();
            }
        }
        new AlertDialog.Builder(this).setTitle("选择背屏小组件").setItems(strArr, new DialogInterface.OnClickListener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda155
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i2) {
                Panel.this.m225lambda$pickRearWidget$128$comveilrearPanel(arrayList, dialogInterface, i2);
            }
        }).setNegativeButton("取消", (DialogInterface.OnClickListener) null).show();
    }

    static /* synthetic */ int lambda$pickRearWidget$127(AppWidgetProviderInfo appWidgetProviderInfo) {
        String className = appWidgetProviderInfo.provider.getClassName();
        if (className.equals("com.lynkco.vehicle.widget.ListWidgetProvider")) {
            return 0;
        }
        return className.equals("com.lynkco.vehicle.widget.SmallWidget") ? 1 : 2;
    }

    /* renamed from: lambda$pickRearWidget$128$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m225lambda$pickRearWidget$128$comveilrearPanel(ArrayList arrayList, DialogInterface dialogInterface, int i) {
        bindRearWidget((AppWidgetProviderInfo) arrayList.get(i));
    }

    private void bindRearWidget(AppWidgetProviderInfo appWidgetProviderInfo) {
        AppWidgetManager appWidgetManager = AppWidgetManager.getInstance(this);
        int i = this.prefs.getInt(this.bindingCarWidget ? carWidgetKey(appWidgetProviderInfo.provider.getPackageName()) : "rearWidgetId", 0);
        AppWidgetProviderInfo appWidgetInfo = appWidgetManager.getAppWidgetInfo(i);
        if (appWidgetInfo != null && appWidgetInfo.provider.equals(appWidgetProviderInfo.provider)) {
            if (!this.bindingCarWidget) {
                showRearWidget(i);
                return;
            } else {
                this.bindingCarWidget = false;
                widgetNote("已绑定，投屏后显示车况。");
                return;
            }
        }
        int allocateAppWidgetId = rearWidgetHost().allocateAppWidgetId();
        this.pendingWidgetId = allocateAppWidgetId;
        if (appWidgetManager.bindAppWidgetIdIfAllowed(allocateAppWidgetId, appWidgetProviderInfo.getProfile(), appWidgetProviderInfo.provider, null)) {
            acceptWidgetBind(allocateAppWidgetId);
            return;
        }
        try {
            startActivityForResult(new Intent("android.appwidget.action.APPWIDGET_BIND").putExtra("appWidgetId", allocateAppWidgetId).putExtra("appWidgetProvider", appWidgetProviderInfo.provider).putExtra("appWidgetProviderProfile", appWidgetProviderInfo.getProfile()), BIND_REAR_WIDGET);
        } catch (ActivityNotFoundException e) {
            rejectWidgetBind(allocateAppWidgetId);
            this.status.setText("系统未提供小组件绑定界面");
            widgetNote("系统未提供小组件绑定界面");
        }
    }

    static final class MonitorMarks extends View {
        final Paint paint;
        final List<float[]> rings;

        MonitorMarks(Context context) {
            super(context);
            this.rings = new ArrayList();
            this.paint = new Paint(1);
            this.paint.setStyle(Paint.Style.STROKE);
        }

        void mark(int i, int i2, boolean z) {
            this.rings.add(new float[]{i, i2, SystemClock.uptimeMillis(), z ? 1.0f : 0.0f});
            invalidate();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            final long uptimeMillis = SystemClock.uptimeMillis();
            this.rings.removeIf(new Predicate() { // from class: com.veil.rear.Panel$MonitorMarks$$ExternalSyntheticLambda0
                @Override // java.util.function.Predicate
                public final boolean test(Object obj) {
                    return Panel.MonitorMarks.lambda$onDraw$0(uptimeMillis, (float[]) obj);
                }
            });
            for (float[] fArr : this.rings) {
                float f = (uptimeMillis - fArr[2]) / 1500.0f;
                this.paint.setColor(fArr[3] > 0.0f ? -24006 : -14749242);
                this.paint.setAlpha(Math.round((1.0f - f) * 255.0f));
                this.paint.setStrokeWidth(getWidth() / 60.0f);
                Panel panel = Panel.active;
                if (panel != null) {
                    Objects.requireNonNull(panel);
                }
                if (panel != null) {
                    Objects.requireNonNull(panel);
                }
                canvas.drawCircle((fArr[0] * getWidth()) / Panel.HALF_W, (fArr[1] * getHeight()) / Panel.HALF_H, getWidth() * ((f * 0.05f) + 0.05f), this.paint);
            }
            if (!this.rings.isEmpty()) {
                postInvalidateOnAnimation();
            }
        }

        static /* synthetic */ boolean lambda$onDraw$0(long j, float[] fArr) {
            return ((float) j) - fArr[2] > 1500.0f;
        }
    }

    private void completeRearWidgetBind(int i) {
        this.pendingWidgetId = 0;
        AppWidgetProviderInfo appWidgetInfo = AppWidgetManager.getInstance(this).getAppWidgetInfo(i);
        if (appWidgetInfo == null) {
            rejectWidgetBind(i);
            this.status.setText("小组件没有绑定成功");
            return;
        }
        boolean z = this.bindingCarWidget;
        this.bindingCarWidget = false;
        String carWidgetKey = z ? carWidgetKey(appWidgetInfo.provider.getPackageName()) : "rearWidgetId";
        int i2 = this.prefs.getInt(carWidgetKey, 0);
        this.prefs.edit().putInt(carWidgetKey, i).apply();
        if (i2 > 0 && i2 != i) {
            rearWidgetHost().deleteAppWidgetId(i2);
        }
        if (z) {
            widgetNote("已绑定，投屏后显示车况。");
            if (!this.widgetMode) {
                syncStaticWidget();
                return;
            }
            return;
        }
        showRearWidget(i);
    }

    private void autoBindCarWidget() {
        String castPackage = castPackage();
        if (!this.shown || castPackage == null || this.pendingWidgetId > 0 || boundCarWidgetId() > 0 || !this.autoBound.add(castPackage)) {
            return;
        }
        AppWidgetManager appWidgetManager = AppWidgetManager.getInstance(this);
        for (AppWidgetProviderInfo appWidgetProviderInfo : appWidgetManager.getInstalledProviders()) {
            if (appWidgetProviderInfo.provider.getPackageName().equals(castPackage) && CarWidgetProfile.forProvider(appWidgetProviderInfo) != null) {
                if (appWidgetProviderInfo.configure == null || (appWidgetProviderInfo.widgetFeatures & 4) != 0) {
                    int allocateAppWidgetId = rearWidgetHost().allocateAppWidgetId();
                    boolean bindAppWidgetIdIfAllowed = appWidgetManager.bindAppWidgetIdIfAllowed(allocateAppWidgetId, appWidgetProviderInfo.getProfile(), appWidgetProviderInfo.provider, null);
                    Log.i("VeilWidget", "auto bind " + appWidgetProviderInfo.provider.flattenToShortString() + " id=" + allocateAppWidgetId + " " + bindAppWidgetIdIfAllowed);
                    if (bindAppWidgetIdIfAllowed) {
                        this.prefs.edit().putInt(carWidgetKey(castPackage), allocateAppWidgetId).apply();
                        widgetNote("已绑定，投屏后显示车况。");
                        return;
                    } else {
                        rearWidgetHost().deleteAppWidgetId(allocateAppWidgetId);
                        return;
                    }
                }
                return;
            }
        }
    }

    private JSONObject widgetData() throws JSONException {
        JSONObject jSONObject = null;
        CarWidgetProfile forProvider = this.staticWidget == null ? null : CarWidgetProfile.forProvider(this.staticWidget.getAppWidgetInfo());
        Resources resources = forProvider == null ? null : CarWidgetButtons.resources(this, forProvider.pkg);
        if (resources != null) {
            jSONObject = CarWidgetReadings.page(this.debugSummary != null ? this.debugSummary : forProvider.summary(this.staticWidget, resources));
        }
        if (jSONObject != null) {
            jSONObject.put("charge", this.debugCharge != null ? this.debugCharge : forProvider.charge(this.staticWidget, resources));
        }
        return jSONObject;
    }

    private void syncStaticWidget() {
        this.handler.removeCallbacks(this.widgetStatePoll);
        if (isStatic() && !this.widgetMode) {
            autoBindCarWidget();
        }
        int boundCarWidgetId = boundCarWidgetId();
        boolean z = !this.widgetMode && isStatic() && boundCarWidgetId > 0;
        if (z && !castPackage().equals(this.workAsked) && Shizuku.granted()) {
            final String castPackage = castPackage();
            this.workAsked = castPackage;
            this.worker.execute(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda97
                @Override // java.lang.Runnable
                public final void run() {
                    Panel.this.m257lambda$syncStaticWidget$129$comveilrearPanel(castPackage);
                }
            });
        } else if (!isStatic() && !CAST_3D.equals(this.workAsked) && Shizuku.granted()) {
            this.workAsked = CAST_3D;
            this.worker.execute(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda98
                @Override // java.lang.Runnable
                public final void run() {
                    Panel.this.m258lambda$syncStaticWidget$130$comveilrearPanel();
                }
            });
        }
        if (!z || this.staticWidgetParent == null) {
            if (this.staticWidget != null && (this.staticWidget.getParent() instanceof ViewGroup)) {
                ((ViewGroup) this.staticWidget.getParent()).removeView(this.staticWidget);
            }
            this.staticWidget = null;
            restWidgetHost();
            publishStaticState();
            return;
        }
        if (this.staticWidget == null || this.staticWidget.getAppWidgetId() != boundCarWidgetId || this.staticWidget.getParent() != this.staticWidgetParent) {
            if (this.staticWidget != null && (this.staticWidget.getParent() instanceof ViewGroup)) {
                ((ViewGroup) this.staticWidget.getParent()).removeView(this.staticWidget);
            }
            this.staticWidget = null;
            AppWidgetProviderInfo appWidgetInfo = AppWidgetManager.getInstance(this).getAppWidgetInfo(boundCarWidgetId);
            if (appWidgetInfo != null) {
                AppWidgetHost rearWidgetHost = rearWidgetHost();
                this.staticWidget = rearWidgetHost.createView(cardContext(this.staticWidgetParent.getContext()), boundCarWidgetId, appWidgetInfo);
                this.staticWidget.setAlpha(0.0f);
                this.staticWidget.setImportantForAccessibility(4);
                this.staticWidgetParent.addView(this.staticWidget, 0, new FrameLayout.LayoutParams(870, 300));
                CarWidgetProfile forProvider = CarWidgetProfile.forProvider(appWidgetInfo);
                if (forProvider != null) {
                    float f = this.staticWidgetParent.getResources().getDisplayMetrics().density;
                    this.staticWidget.setLayoutParams(new FrameLayout.LayoutParams(Math.round(forProvider.widthDp * f), Math.round(forProvider.heightDp * f)));
                    this.staticWidget.updateAppWidgetSize(new Bundle(), forProvider.widthDp, forProvider.heightDp, forProvider.widthDp, forProvider.heightDp);
                }
                rearWidgetHost.startListening();
                this.widgetSince = SystemClock.elapsedRealtime();
                this.widgetGapSince = 0L;
                this.widgetLast = null;
                readWidgetSoon();
            }
        }
        publishStaticState();
        if (this.staticWidget != null) {
            this.handler.postDelayed(this.widgetStatePoll, 1800L);
        }
    }

    /* renamed from: lambda$syncStaticWidget$129$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m257lambda$syncStaticWidget$129$comveilrearPanel(String str) {
        KeepAlive.letWork(getApplicationContext(), str);
    }

    /* renamed from: lambda$syncStaticWidget$130$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m258lambda$syncStaticWidget$130$comveilrearPanel() {
        KeepAlive.shutPopup(getApplicationContext());
    }

    /* renamed from: com.veil.rear.Panel$15, reason: invalid class name */
    class AnonymousClass15 implements AdapterView.OnItemSelectedListener {
        final /* synthetic */ Panel this$0;
        final /* synthetic */ List val$catalog;

        AnonymousClass15(Panel panel, List list) {
            this.val$catalog = list;
            this.this$0 = panel;
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onItemSelected(AdapterView<?> adapterView, View view, int i, long j) {
            if (adapterView != this.this$0.carPicker) {
                return;
            }
            String string = this.this$0.prefs.getString(this.this$0.carKey(), this.this$0.defaultCar());
            if (i == this.val$catalog.size()) {
                this.this$0.showPaints(null, string);
                if ("custom".equals(string)) {
                    return;
                }
                if (this.this$0.carFile().isFile()) {
                    this.this$0.pickCar("custom");
                    return;
                } else {
                    this.this$0.pick(Panel.PICK_CAR);
                    return;
                }
            }
            CarCatalog.Model model = (CarCatalog.Model) this.val$catalog.get(i);
            if (string.startsWith(model.code + "/")) {
                return;
            }
            String str = model.paints.get(0).code;
            int indexOf = string.indexOf(47);
            if (indexOf > 0) {
                for (CarCatalog.Paint paint : model.paints) {
                    if (paint.code.equals(string.substring(indexOf + 1))) {
                        str = paint.code;
                    }
                }
            }
            this.this$0.showPaints(model, model.code + "/" + str);
            this.this$0.pickCar(model.code + "/" + str);
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onNothingSelected(AdapterView<?> adapterView) {
        }
    }

    /* renamed from: com.veil.rear.Panel$16, reason: invalid class name */
    class AnonymousClass16 implements AdapterView.OnItemSelectedListener {
        AnonymousClass16() {
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onItemSelected(AdapterView<?> adapterView, View view, int i, long j) {
            if (adapterView != Panel.this.paintPicker || Panel.this.shownModel == null || i >= Panel.this.shownModel.paints.size()) {
                return;
            }
            String str = Panel.this.shownModel.code + "/" + Panel.this.shownModel.paints.get(i).code;
            if (!str.equals(Panel.this.prefs.getString(Panel.this.carKey(), Panel.this.defaultCar()))) {
                Panel.this.pickCar(str);
            }
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onNothingSelected(AdapterView<?> adapterView) {
        }
    }

    private void logWidget(JSONObject jSONObject, List<CarWidgetButtons.Button> list, CarWidgetButtons.Prompt prompt) {
        StringBuilder append = new StringBuilder(this.staticWidget == null ? "no card" : "card").append(" data ").append(jSONObject).append(" buttons");
        for (CarWidgetButtons.Button button : list) {
            append.append(' ').append(button.key).append(':').append(button.label).append(button.waiting ? "(old)" : button.busy ? "(busy)" : button.enabled ? "" : "(off)");
        }
        if (prompt != null) {
            append.append(" asks: ").append(prompt.title);
        }
        String sb = append.toString();
        if (sb.equals(this.widgetLogged)) {
            return;
        }
        this.widgetLogged = sb;
        Log.i("VeilWidget", sb);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:61:0x00d2 A[Catch: JSONException -> 0x0175, TryCatch #0 {JSONException -> 0x0175, blocks: (B:48:0x00ae, B:50:0x00b4, B:53:0x00c2, B:55:0x00c6, B:61:0x00d2, B:64:0x00eb, B:68:0x00f7, B:69:0x00f9, B:72:0x00ff, B:73:0x0105, B:77:0x010d, B:79:0x0111, B:81:0x0114, B:84:0x00d6, B:86:0x00dd, B:88:0x00e5, B:90:0x0118, B:93:0x012d, B:95:0x0131, B:96:0x016e, B:100:0x014d, B:102:0x0153, B:104:0x012b), top: B:47:0x00ae }] */
    /* JADX WARN: Removed duplicated region for block: B:68:0x00f7 A[Catch: JSONException -> 0x0175, TryCatch #0 {JSONException -> 0x0175, blocks: (B:48:0x00ae, B:50:0x00b4, B:53:0x00c2, B:55:0x00c6, B:61:0x00d2, B:64:0x00eb, B:68:0x00f7, B:69:0x00f9, B:72:0x00ff, B:73:0x0105, B:77:0x010d, B:79:0x0111, B:81:0x0114, B:84:0x00d6, B:86:0x00dd, B:88:0x00e5, B:90:0x0118, B:93:0x012d, B:95:0x0131, B:96:0x016e, B:100:0x014d, B:102:0x0153, B:104:0x012b), top: B:47:0x00ae }] */
    /* JADX WARN: Removed duplicated region for block: B:71:0x00fd  */
    /* JADX WARN: Removed duplicated region for block: B:76:0x010b  */
    /* JADX WARN: Removed duplicated region for block: B:84:0x00d6 A[Catch: JSONException -> 0x0175, TryCatch #0 {JSONException -> 0x0175, blocks: (B:48:0x00ae, B:50:0x00b4, B:53:0x00c2, B:55:0x00c6, B:61:0x00d2, B:64:0x00eb, B:68:0x00f7, B:69:0x00f9, B:72:0x00ff, B:73:0x0105, B:77:0x010d, B:79:0x0111, B:81:0x0114, B:84:0x00d6, B:86:0x00dd, B:88:0x00e5, B:90:0x0118, B:93:0x012d, B:95:0x0131, B:96:0x016e, B:100:0x014d, B:102:0x0153, B:104:0x012b), top: B:47:0x00ae }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void publishStaticState() {
        /*
            Method dump skipped, instructions count: 376
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.veil.rear.Panel.publishStaticState():void");
    }

    private void readWidgetSoon() {
        long[] jArr = {300, 1000, 3000};
        for (int i = 0; i < 3; i++) {
            this.handler.postDelayed(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda5
                @Override // java.lang.Runnable
                public final void run() {
                    Panel.this.publishStaticState();
                }
            }, jArr[i]);
        }
    }

    ShellDisplay.Codes displayCodes() {
        return this.codes != null ? this.codes : loadCodes();
    }

    static /* synthetic */ void lambda$wakeForWidget$131(Boolean bool) {
    }

    void wakeForWidget() {
        if (widgetNeedsApp()) {
            this.waker.wake(castPackage(), new Consumer() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda74
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    Panel.lambda$wakeForWidget$131((Boolean) obj);
                }
            });
        }
    }

    int widgetWaitMs() {
        return WidgetWaker.byLink(castPackage()) ? 30000 : 8000;
    }

    void widgetAnswered() {
        this.waker.answered();
    }

    boolean widgetNeedsApp() {
        return WidgetWaker.needs(castPackage());
    }

    void pressWidget(final String str, final Bitmap bitmap, final BiConsumer<String, Boolean> biConsumer) {
        final String castPackage = castPackage();
        final StaticView staticView = this.staticView;
        this.waker.wake(castPackage, new Consumer() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda8
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                Panel.this.m228lambda$pressWidget$132$comveilrearPanel(staticView, castPackage, biConsumer, str, bitmap, (Boolean) obj);
            }
        });
    }

    /* renamed from: lambda$pressWidget$132$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m228lambda$pressWidget$132$comveilrearPanel(StaticView staticView, String str, BiConsumer biConsumer, String str2, Bitmap bitmap, Boolean bool) {
        if (staticView != this.staticView || !str.equals(castPackage()) || !isStatic()) {
            return;
        }
        biConsumer.accept(!bool.booleanValue() ? castAppName() + "没有响应，本次没有执行" : clickWidget(str2, bitmap) ? null : "小组件按钮有变化，请重试", Boolean.valueOf(CarWidgetButtons.prompt(this.staticWidget) == null));
    }

    private Context cardContext(Context context) {
        final String castPackage = castPackage();
        return !WidgetWaker.byLink(castPackage) ? context : new ContextThemeWrapper(this, context.createConfigurationContext(context.getResources().getConfiguration()), getApplicationInfo().theme) { // from class: com.veil.rear.Panel.11
            final /* synthetic */ Panel this$0;

            {
                this.this$0 = this;
            }

            @Override // android.content.ContextWrapper, android.content.Context
            public void startIntentSender(IntentSender intentSender, Intent intent, int i, int i2, int i3, Bundle bundle) throws IntentSender.SendIntentException {
                if (!this.this$0.pressingLink) {
                    if (!this.this$0.refreshingLink) {
                        super.startIntentSender(intentSender, intent, i, i2, i3, bundle);
                        return;
                    } else {
                        this.this$0.waker.look(castPackage, intentSender, intent);
                        return;
                    }
                }
                this.this$0.waker.open(castPackage, intentSender, intent);
            }
        };
    }

    void promptOpen(String str) {
        if (!isStatic() || this.staticView == null) {
            return;
        }
        this.staticView.toast(castAppName() + "需要确认：" + str);
    }

    boolean clickWidget(String str, Bitmap bitmap) {
        boolean z;
        this.pressingLink = WidgetWaker.byLink(castPackage());
        try {
            if (isStatic() && !this.widgetMode) {
                if (this.widgetButtons.click(this.staticWidget, str, bitmap)) {
                    z = true;
                    if (z && widgetNeedsApp() && !WidgetWaker.byLink(castPackage())) {
                        this.waker.answerPrompts();
                    }
                    readWidgetSoon();
                    return z;
                }
            }
            z = false;
            if (z) {
                this.waker.answerPrompts();
            }
            readWidgetSoon();
            return z;
        } finally {
            this.pressingLink = false;
        }
    }

    boolean answerWidget(String str, boolean z) {
        boolean z2 = isStatic() && CarWidgetButtons.answer(this.staticWidget, str, z);
        readWidgetSoon();
        return z2;
    }

    boolean refreshWidget() {
        boolean z;
        this.refreshingLink = WidgetWaker.byLink(castPackage());
        try {
            if (isStatic()) {
                if (CarWidgetButtons.refresh(this.staticWidget)) {
                    z = true;
                    this.refreshingLink = false;
                    readWidgetSoon();
                    return z;
                }
            }
            z = false;
            this.refreshingLink = false;
            readWidgetSoon();
            return z;
        } catch (Throwable th) {
            this.refreshingLink = false;
            throw th;
        }
    }

    private void showRearWidget(int i) {
        if (this.staging) {
            return;
        }
        if (this.running) {
            stop();
        }
        this.widgetMode = true;
        start();
    }

    private void attachRearWidget(final Screen screen, final FrameLayout frameLayout) {
        this.rearWidgetCanvas = frameLayout;
        this.handler.removeCallbacks(this.refreshPreview);
        this.handler.post(this.refreshPreview);
        int i = this.prefs.getInt("rearWidgetId", 0);
        final AppWidgetProviderInfo appWidgetInfo = AppWidgetManager.getInstance(this).getAppWidgetInfo(i);
        if (appWidgetInfo == null) {
            this.status.setText("请重新选择小组件");
            return;
        }
        AppWidgetHost rearWidgetHost = rearWidgetHost();
        rearWidgetHost.startListening();
        final AppWidgetHostView createView = rearWidgetHost.createView(screen, i, appWidgetInfo);
        this.rearWidgetView = createView;
        this.widgetX = this.prefs.getFloat("widgetX", 0.0f);
        this.widgetY = this.prefs.getFloat("widgetY", 0.0f);
        this.widgetZoom = this.prefs.getFloat("widgetZoom", 1.0f);
        frameLayout.addView(createView, new FrameLayout.LayoutParams(-1, -2, 17));
        frameLayout.post(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda34
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m142lambda$attachRearWidget$133$comveilrearPanel(screen, appWidgetInfo, frameLayout, createView);
            }
        });
        this.status.setText("背屏小组件 · " + appWidgetInfo.loadLabel(getPackageManager()));
    }

    /* renamed from: lambda$attachRearWidget$133$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m142lambda$attachRearWidget$133$comveilrearPanel(Screen screen, AppWidgetProviderInfo appWidgetProviderInfo, FrameLayout frameLayout, AppWidgetHostView appWidgetHostView) {
        if (this.rear != screen || !this.widgetMode) {
            return;
        }
        float f = screen.getResources().getDisplayMetrics().density;
        int round = Math.round(16.0f * f);
        boolean equals = appWidgetProviderInfo.provider.getClassName().equals("com.lynkco.vehicle.widget.SmallWidget");
        int width = frameLayout.getWidth() - (round * 2);
        if (equals) {
            width = Math.min(width, Math.round(140.0f * f));
        }
        int i = round * 2;
        int min = Math.min(frameLayout.getHeight() - i, Math.round((equals ? 140 : 94) * f));
        if (appWidgetProviderInfo.provider.getClassName().equals("com.lynkco.vehicle.widget.ListWidgetProvider")) {
            width = Math.round(490.0f * f);
            min = Math.round(184.0f * f);
        }
        if (width <= 0 || min <= 0 || frameLayout.getWidth() <= i || frameLayout.getHeight() <= i) {
            return;
        }
        float f2 = round * 2.0f;
        float f3 = width;
        float width2 = (frameLayout.getWidth() - f2) / f3;
        float height = frameLayout.getHeight() - f2;
        float f4 = min;
        this.widgetFit = Math.min(1.0f, Math.min(width2, height / f4));
        appWidgetHostView.setLayoutParams(new FrameLayout.LayoutParams(width, min, 17));
        Bundle bundle = new Bundle();
        bundle.putInt("appWidgetCategory", 1);
        float f5 = f3 / f;
        float f6 = f4 / f;
        appWidgetHostView.updateAppWidgetSize(bundle, Math.round(f5), Math.round(f6), Math.round(f5), Math.round(f6));
        applyWidgetPlacement(false);
    }

    void attach(final Screen screen) {
        this.rear = screen;
        this.rearCamera = cameraWidth();
        Window window = screen.getWindow();
        window.addFlags(128);
        window.setDecorFitsSystemWindows(false);
        WindowManager.LayoutParams attributes = window.getAttributes();
        attributes.layoutInDisplayCutoutMode = 3;
        window.setAttributes(attributes);
        FrameLayout frameLayout = new FrameLayout(screen);
        frameLayout.setBackgroundColor(-16777216);
        if (this.widgetMode) {
            screen.setContentView(frameLayout);
            attachRearWidget(screen, frameLayout);
            return;
        }
        this.video = new CastGpuView(screen, HALF_W, HALF_H, new CastGpuView.Listener(this) { // from class: com.veil.rear.Panel.12
            final /* synthetic */ Panel this$0;

            {
                this.this$0 = this;
            }

            @Override // com.veil.rear.CastGpuView.Listener
            public void ready(Surface surface) {
                if (!this.this$0.running || this.this$0.rear != screen || !surface.isValid()) {
                    return;
                }
                this.this$0.pending = surface;
                this.this$0.openSurface();
            }

            @Override // com.veil.rear.CastGpuView.Listener
            public void gone(Surface surface) {
                if (surface != this.this$0.pending) {
                    return;
                }
                this.this$0.handler.removeCallbacks(this.this$0.refreshPreview);
                this.this$0.pending = null;
                this.this$0.surface = null;
                this.this$0.tracking = false;
                if (this.this$0.virtual != null && this.this$0.framer == null) {
                    this.this$0.virtual.setSurface(null);
                }
                if (this.this$0.saver != null) {
                    this.this$0.saver.ended();
                }
            }
        });
        this.video.addOnLayoutChangeListener(new View.OnLayoutChangeListener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda166
            @Override // android.view.View.OnLayoutChangeListener
            public final void onLayoutChange(View view, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
                Panel.this.m141lambda$attach$134$comveilrearPanel(view, i, i2, i3, i4, i5, i6, i7, i8);
            }
        });
        this.video.setOnTouchListener(new View.OnTouchListener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda167
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                return Panel.this.touch(view, motionEvent);
            }
        });
        frameLayout.addView(this.video, new FrameLayout.LayoutParams(-1, -1));
        this.staticWidgetParent = frameLayout;
        this.staticView = new StaticView(screen, this);
        this.staticView.setClickable(true);
        frameLayout.addView(this.staticView, new FrameLayout.LayoutParams(-1, -1));
        this.castClock = new RearClock(screen, this);
        frameLayout.addView(this.castClock, new FrameLayout.LayoutParams(-2, -2, 8388661));
        this.castHint = new TextView(screen);
        this.castHint.setTextColor(-1);
        this.castHint.setTextSize(0, 34.0f);
        this.castHint.setPadding(34, 22, 34, 22);
        this.castHint.setGravity(17);
        this.castHint.setIncludeFontPadding(false);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(-654311424);
        gradientDrawable.setCornerRadius(44.0f);
        this.castHint.setBackground(gradientDrawable);
        this.castHint.setVisibility(8);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, -2, 17);
        layoutParams.leftMargin = cameraWidth() / 2;
        frameLayout.addView(this.castHint, layoutParams);
        this.touchLock.reset();
        final StaticView staticView = this.staticView;
        Objects.requireNonNull(staticView);
        this.pinPad = new PinPad(screen, this.prefs, cameraWidth() / rearFit(this).width, new Consumer() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda168
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                StaticView.this.coverPage(((Boolean) obj).booleanValue());
            }
        });
        frameLayout.addView(this.pinPad, new FrameLayout.LayoutParams(-1, -1));
        screen.setContentView(frameLayout);
        if (this.topKnown != null) {
            this.video.topFrom(this.topKnown);
            this.topKnown = null;
            watchCut();
        }
        apply();
        applyMode();
    }

    /* renamed from: com.veil.rear.Panel$17, reason: invalid class name */
    class AnonymousClass17 implements Runnable {
        AnonymousClass17() {
        }

        @Override // java.lang.Runnable
        public void run() {
            if (Panel.this.isStatic()) {
                Panel.this.uiCommand("state");
                Panel.this.handler.postDelayed(this, Panel.this.popupCast ? 2000L : (Panel.this.staticView == null || !Panel.this.staticView.offline()) ? Panel.WIDGET_LOADING_MS : 1500L);
            }
        }
    }

    /* renamed from: lambda$attach$134$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m141lambda$attach$134$comveilrearPanel(View view, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
        updateGpuGeometry();
    }

    boolean validSession() {
        Display display;
        if (this.virtual == null || (display = ((DisplayManager) getSystemService(DisplayManager.class)).getDisplay(this.virtual.id)) == null || !display.isValid() || display.getDisplayId() != this.prefs.getInt("activeDisplay", -1) || !"LynkPortrait".equals(display.getName())) {
            return false;
        }
        Point point = new Point();
        display.getRealSize(point);
        DisplayMetrics displayMetrics = new DisplayMetrics();
        display.getRealMetrics(displayMetrics);
        return point.x == HALF_W && point.y == HALF_H && displayMetrics.densityDpi == HALF_DPI;
    }

    void rememberDisplay(int i) {
        HashSet hashSet = new HashSet(this.prefs.getStringSet("createdDisplays", Collections.emptySet()));
        hashSet.add(String.valueOf(i));
        this.prefs.edit().putStringSet("createdDisplays", hashSet).putInt("lastDisplay", i).putInt("activeDisplay", i).apply();
        Log.i("LynkSurface", "created " + i + " history=" + String.valueOf(hashSet));
    }

    /* renamed from: com.veil.rear.Panel$13, reason: invalid class name */
    class AnonymousClass13 implements Runnable {
        AnonymousClass13() {
        }

        @Override // java.lang.Runnable
        public void run() {
            if (Panel.this.running && Panel.this.widgetMode && Panel.this.rearWidgetCanvas != null) {
                if (Panel.this.shown) {
                    Panel.this.renderPreview();
                }
                Panel.this.handler.postDelayed(this, 500L);
                return;
            }
            final CastGpuView castGpuView = Panel.this.video;
            if (!Panel.this.running || castGpuView == null || Panel.this.surface == null) {
                return;
            }
            if (!Panel.this.shown) {
                Panel.this.handler.postDelayed(this, 350L);
            } else if (!castGpuView.getHolder().getSurface().isValid()) {
                Panel.this.handler.postDelayed(this, 350L);
            } else {
                final Bitmap createBitmap = Bitmap.createBitmap(Panel.REAR_W, Panel.REAR_H, Bitmap.Config.ARGB_8888);
                PixelCopy.request(castGpuView, createBitmap, new PixelCopy.OnPixelCopyFinishedListener() { // from class: com.veil.rear.Panel$13$$ExternalSyntheticLambda0
                    @Override // android.view.PixelCopy.OnPixelCopyFinishedListener
                    public final void onPixelCopyFinished(int i) {
                        Panel.AnonymousClass13.this.m269lambda$run$0$comveilrearPanel$13(castGpuView, createBitmap, i);
                    }
                }, Panel.this.handler);
            }
        }

        /* renamed from: lambda$run$0$com-veil-rear-Panel$13, reason: not valid java name */
        /* synthetic */ void m269lambda$run$0$comveilrearPanel$13(CastGpuView castGpuView, Bitmap bitmap, int i) {
            if (castGpuView != Panel.this.video || !Panel.this.running || Panel.this.surface == null) {
                return;
            }
            if (i == 0) {
                Panel.this.lastFrame = bitmap;
                Panel.this.renderPreview();
            }
            Panel.this.handler.postDelayed(this, 350L);
        }
    }

    void openSurface() {
        if (!this.running || this.staging || isStatic() || this.pending == null || this.rear == null || this.rear.getDisplay().getDisplayId() != 1) {
            return;
        }
        try {
            if (this.virtual != null && !validSession()) {
                release();
            }
            if (this.pending.isValid() && this.surface != this.pending) {
                this.surface = this.pending;
                boolean z = this.adopted && this.virtual != null;
                this.adopted = false;
                this.handler.removeCallbacks(this.refreshPreview);
                this.handler.postDelayed(this.refreshPreview, 350L);
                if (this.virtual == null || this.framer == null) {
                    if (this.saver != null) {
                        this.saver.started();
                    }
                    if (z) {
                        this.virtual.setSurface(this.surface);
                        Log.i("LynkSurface", "taken over " + this.virtual.id);
                        keepInCast(this.virtual, castPackage());
                        apply();
                        applyMode();
                        return;
                    }
                    if (this.virtual != null) {
                        this.virtual.setSurface(this.surface);
                        final ShellDisplay shellDisplay = this.virtual;
                        final int i = shellDisplay.id;
                        if (lynkDefault()) {
                            this.worker.execute(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda50
                                @Override // java.lang.Runnable
                                public final void run() {
                                    Panel.this.m219lambda$openSurface$136$comveilrearPanel(i, shellDisplay);
                                }
                            });
                        } else {
                            launch();
                        }
                        apply();
                        Log.i("LynkSurface", "attached " + this.virtual.id);
                        applyMode();
                        return;
                    }
                    if (this.codes == null) {
                        throw new IllegalStateException("读取系统接口失败");
                    }
                    this.virtual = ShellDisplay.create(Shizuku.shellBinder(), this.codes, "LynkPortrait", HALF_W, HALF_H, HALF_DPI, this.surface, this.prefs.getBoolean("saver30", true) ? 30 : 0);
                    if (this.virtual == null) {
                        throw new IllegalStateException("虚拟屏创建失败");
                    }
                    final int i2 = this.virtual.id;
                    rememberDisplay(i2);
                    this.worker.execute(new Panel$$ExternalSyntheticLambda27(this));
                    this.inputs.execute(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda51
                        @Override // java.lang.Runnable
                        public final void run() {
                            Panel.this.m221lambda$openSurface$138$comveilrearPanel(i2);
                        }
                    });
                    apply();
                    launch();
                    applyMode();
                }
            }
        } catch (Exception e) {
            stop();
            this.status.setText(e.toString());
        }
    }

    /* renamed from: lambda$openSurface$136$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m219lambda$openSurface$136$comveilrearPanel(int i, final ShellDisplay shellDisplay) {
        final Shizuku.Result helper = Shizuku.helper(this, "restore", String.valueOf(i));
        this.handler.post(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda140
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m218lambda$openSurface$135$comveilrearPanel(shellDisplay, helper);
            }
        });
    }

    /* renamed from: lambda$openSurface$135$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m218lambda$openSurface$135$comveilrearPanel(ShellDisplay shellDisplay, Shizuku.Result result) {
        if (this.virtual != shellDisplay || result.code == 0) {
            return;
        }
        launch();
    }

    /* renamed from: lambda$openSurface$138$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m221lambda$openSurface$138$comveilrearPanel(int i) {
        try {
            this.pipe = new DataOutputStream(new BufferedOutputStream(Shizuku.touchPipe(this, i)));
        } catch (Exception e) {
            this.handler.post(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda123
                @Override // java.lang.Runnable
                public final void run() {
                    Panel.this.m220lambda$openSurface$137$comveilrearPanel(e);
                }
            });
        }
    }

    /* renamed from: lambda$openSurface$137$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m220lambda$openSurface$137$comveilrearPanel(Exception exc) {
        this.status.setText(exc.toString());
    }

    PresetStore.Preset activePreset() {
        return PresetStore.active(this, this.prefs);
    }

    String castPackage() {
        PresetStore.Preset activePreset = activePreset();
        return activePreset == null ? "com.lynkco.customer" : activePreset.pkg;
    }

    String castAppName() {
        PresetStore.Preset activePreset = activePreset();
        return activePreset == null ? "领克" : appName(activePreset);
    }

    private static String appName(PresetStore.Preset preset) {
        String nameOf = CarWidgetProfile.nameOf(preset.pkg);
        return nameOf == null ? preset.name : nameOf;
    }

    boolean lynkDefault() {
        PresetStore.Preset activePreset = activePreset();
        return activePreset != null && "com.lynkco.customer".equals(activePreset.pkg) && activePreset.activity.isEmpty();
    }

    private ComponentName castComponent() {
        PresetStore.Preset activePreset = activePreset();
        if (activePreset == null) {
            return null;
        }
        if (!activePreset.activity.isEmpty()) {
            int indexOf = activePreset.activity.indexOf(47);
            if (indexOf <= 0) {
                return null;
            }
            return new ComponentName(activePreset.activity.substring(0, indexOf), activePreset.activity.substring(indexOf + 1));
        }
        if ("com.lynkco.customer".equals(activePreset.pkg)) {
            return null;
        }
        return resolveLauncher(activePreset.pkg);
    }

    ComponentName resolveLauncher(String str) {
        try {
            Iterator<ResolveInfo> it = getPackageManager().queryIntentActivities(new Intent("android.intent.action.MAIN").addCategory("android.intent.category.LAUNCHER"), 0).iterator();
            while (it.hasNext()) {
                ActivityInfo activityInfo = it.next().activityInfo;
                if (activityInfo != null && activityInfo.exported && str.equals(activityInfo.packageName)) {
                    return new ComponentName(activityInfo.packageName, activityInfo.name);
                }
            }
            return null;
        } catch (Throwable th) {
            return null;
        }
    }

    void launch() {
        if (this.virtual == null) {
            this.status.setText("请先投屏");
            return;
        }
        if (this.saver != null && castDraws()) {
            this.saver.active();
        }
        final ShellDisplay shellDisplay = this.virtual;
        final String num = Integer.toString(shellDisplay.id);
        PresetStore.Preset activePreset = activePreset();
        final String str = activePreset.id;
        final String str2 = activePreset.pkg;
        final String appName = appName(activePreset);
        final boolean lynkDefault = lynkDefault();
        final ComponentName castComponent = castComponent();
        this.launching = shellDisplay;
        this.worker.execute(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda48
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m200lambda$launch$140$comveilrearPanel(shellDisplay, str, lynkDefault, num, castComponent, str2, appName);
            }
        });
    }

    /* renamed from: lambda$launch$140$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m200lambda$launch$140$comveilrearPanel(final ShellDisplay shellDisplay, final String str, boolean z, final String str2, ComponentName componentName, final String str3, final String str4) {
        final Shizuku.Result helper;
        if (shellDisplay != this.virtual || !str.equals(activePreset().id)) {
            return;
        }
        String str5 = KeepAlive.hidden(this) ? "0x18800000" : "0x18000000";
        if (z) {
            Shizuku.Result helper2 = Shizuku.helper(this, "restore", str2);
            if (helper2.code != 0 && shellDisplay == this.virtual) {
                helper = Shizuku.helper(this, "vehicle", str2, KeepAlive.hidden(this) ? "hide" : "show");
            } else {
                helper = helper2;
            }
        } else if (componentName != null) {
            Shizuku.helper(this, "am", "force-stop", "--user", "0", str3);
            helper = Shizuku.helper(this, "am", "start", "-W", "--display", str2, "-f", str5, "-n", componentName.flattenToString());
        } else {
            Shizuku.helper(this, "am", "force-stop", "--user", "0", str3);
            helper = Shizuku.helper(this, "am", "start", "-W", "--display", str2, "-f", str5, "-a", "android.intent.action.MAIN", "-c", "android.intent.category.LAUNCHER", "-p", str3);
        }
        this.handler.post(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda132
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m199lambda$launch$139$comveilrearPanel(shellDisplay, str, helper, str4, str2, str3);
            }
        });
    }

    /* renamed from: lambda$launch$139$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m199lambda$launch$139$comveilrearPanel(ShellDisplay shellDisplay, String str, Shizuku.Result result, String str2, String str3, String str4) {
        if (this.launching == shellDisplay) {
            this.launching = null;
        }
        if (shellDisplay != this.virtual || !str.equals(activePreset().id)) {
            return;
        }
        boolean z = result.code == 0 && !result.out.contains("Error:");
        this.status.setText(z ? str2 + " · 虚拟屏 " + str3 : result.out);
        if (z) {
            keepInCast(shellDisplay, str4);
        }
        if (z) {
            showCarPage(shellDisplay, str4);
        }
        updateHome();
    }

    private void showCarPage(final ShellDisplay shellDisplay, final String str) {
        new Thread(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda108
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m234lambda$showCarPage$141$comveilrearPanel(shellDisplay, str);
            }
        }, "car-page").start();
    }

    /* renamed from: lambda$showCarPage$141$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m234lambda$showCarPage$141$comveilrearPanel(ShellDisplay shellDisplay, String str) {
        if (shellDisplay == this.virtual) {
            WidgetWaker.carPage(getApplicationContext(), str, shellDisplay.id);
        }
    }

    private void keepInCast(final ShellDisplay shellDisplay, final String str) {
        final String str2 = shellDisplay.id + ":" + str;
        if (str2.equals(this.keeping)) {
            return;
        }
        this.keeping = str2;
        Thread thread = new Thread(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda62
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m198lambda$keepInCast$143$comveilrearPanel(shellDisplay, str, str2);
            }
        }, "keep-cast");
        thread.setDaemon(true);
        thread.start();
    }

    /* renamed from: lambda$keepInCast$143$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m198lambda$keepInCast$143$comveilrearPanel(final ShellDisplay shellDisplay, final String str, final String str2) {
        final String helperLine = Shizuku.helperLine(getApplicationContext(), "OK:", Long.MAX_VALUE, "keep", Integer.toString(shellDisplay.id), str);
        this.handler.post(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda147
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m197lambda$keepInCast$142$comveilrearPanel(str2, helperLine, shellDisplay, str);
            }
        });
    }

    /* renamed from: lambda$keepInCast$142$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m197lambda$keepInCast$142$comveilrearPanel(String str, String str2, ShellDisplay shellDisplay, String str3) {
        Panel panel = this.closed ? active : this;
        if (panel != null) {
            panel.leftCast(str, str2, shellDisplay, str3);
        }
    }

    private void leftCast(String str, String str2, ShellDisplay shellDisplay, String str3) {
        if (str.equals(this.keeping)) {
            this.keeping = "";
            if (str2 == null || shellDisplay != this.virtual || !str3.equals(castPackage())) {
                return;
            }
            if (str2.contains("OK:closed")) {
                long elapsedRealtime = SystemClock.elapsedRealtime();
                if (elapsedRealtime - this.restartsSince > 120000) {
                    this.restartsSince = elapsedRealtime;
                    this.restarts = 0;
                }
                int i = this.restarts + 1;
                this.restarts = i;
                if (i > 4) {
                    this.status.setText(castAppName() + "反复退出，请点「重新投屏」再试");
                    return;
                }
                launch();
                return;
            }
            if (!lynkDefault()) {
                launch();
            } else {
                keepInCast(shellDisplay, str3);
                showCarPage(shellDisplay, str3);
            }
        }
    }

    boolean touch(View view, MotionEvent motionEvent) {
        if (this.virtual == null || (this.framer != null && view == this.video)) {
            return true;
        }
        int actionMasked = motionEvent.getActionMasked();
        float x = motionEvent.getX();
        float y = motionEvent.getY();
        float width = view.getWidth();
        float height = view.getHeight();
        if (view == this.video) {
            float[] castBounds = castBounds(view.getWidth(), view.getHeight());
            float f = castBounds[2];
            float f2 = castBounds[3];
            if (actionMasked == 0 && (x < Math.max(castBounds[4], castBounds[0]) || x >= Math.min(castBounds[6], castBounds[0] + f) || y < Math.max(castBounds[5], castBounds[1]) || y >= Math.min(castBounds[7], castBounds[1] + ((1.0f - castBounds[9]) * f2)))) {
                return true;
            }
            x -= castBounds[0];
            y -= castBounds[1];
            if (y >= castBounds[8] * f2) {
                y += castBounds[9] * f2;
            }
            width = f;
            height = f2;
        }
        if (view == this.video && castLocks()) {
            if (actionMasked == 0 && this.saver != null) {
                this.saver.touched();
            }
            if (!this.touchLock.allows(view, motionEvent)) {
                this.tracking = false;
                return true;
            }
        }
        if (view == this.video && this.saver != null) {
            if (actionMasked == 0 && !this.saver.touched()) {
                this.tracking = false;
                return true;
            }
            if (actionMasked == 1) {
                this.saver.active();
            }
        }
        if (actionMasked == 0) {
            this.tracking = true;
            this.touchStartX = motionEvent.getX();
            this.touchStartY = motionEvent.getY();
        }
        if (view == this.video) {
            scrolled(motionEvent);
        }
        if (view == this.video && this.tracking && actionMasked == 1 && Math.hypot(motionEvent.getX() - this.touchStartX, motionEvent.getY() - this.touchStartY) < 24.0d && motionEvent.getEventTime() - motionEvent.getDownTime() < 400) {
            this.video.holdForPageChange();
            watchPrompts();
        }
        if (!this.tracking) {
            return true;
        }
        if (motionEvent.getPointerCount() > 1) {
            actionMasked = 3;
        }
        if (actionMasked != 0 && actionMasked != 2) {
            this.tracking = false;
        }
        final long eventTime = motionEvent.getEventTime();
        final float max = Math.max(0.0f, Math.min(607.0f, (x * 608.0f) / width));
        final float max2 = Math.max(0.0f, Math.min(1323.0f, (y * 1324.0f) / height));
        final int i = actionMasked;
        this.inputs.execute(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m262lambda$touch$145$comveilrearPanel(i, eventTime, max, max2);
            }
        });
        return true;
    }

    /* renamed from: lambda$touch$145$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m262lambda$touch$145$comveilrearPanel(int i, long j, float f, float f2) {
        if (this.pipe == null) {
            return;
        }
        try {
            this.pipe.writeByte(i);
            this.pipe.writeLong(j);
            this.pipe.writeFloat(f);
            this.pipe.writeFloat(f2);
            this.pipe.flush();
        } catch (IOException e) {
            closePipe();
            this.handler.post(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda149
                @Override // java.lang.Runnable
                public final void run() {
                    Panel.this.m261lambda$touch$144$comveilrearPanel();
                }
            });
        }
    }

    /* renamed from: lambda$touch$144$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m261lambda$touch$144$comveilrearPanel() {
        this.status.setText("触摸连接中断，请停止后重新投屏");
    }

    void closePipe() {
        if (this.pipe != null) {
            try {
                this.pipe.close();
            } catch (IOException e) {
            }
        }
        this.pipe = null;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void clockHome() {
        this.rearHomeRequested = true;
        Shizuku.stopKeepAlive();
        if (this.rear != null) {
            this.rear.moveTaskToBack(true);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startRearGuard() {
        synchronized (Shizuku.class) {
            if (!this.rearHomeRequested) {
                Shizuku.startKeepAlive(this, 1, false);
            }
        }
    }

    void castBack() {
        if (isStatic() || this.framer != null || !castDraws()) {
            return;
        }
        Log.i("VeilPanel", "side swipe: back");
        gestureBack();
    }

    void gestureBack() {
        if (this.pinPad != null && this.pinPad.asking()) {
            this.pinPad.dismiss();
            return;
        }
        final ShellDisplay shellDisplay = this.virtual;
        if (castDraws() && castLocks() && !this.touchLock.open()) {
            castHint("长按解锁后再操作");
            return;
        }
        if ((this.saver == null || !castDraws() || this.saver.touched()) && shellDisplay != null && shellDisplay.id > 1) {
            this.worker.execute(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda124
                @Override // java.lang.Runnable
                public final void run() {
                    Shizuku.guardCommand("back " + ShellDisplay.this.id);
                }
            });
        }
    }

    void release() {
        Shizuku.stopKeepAlive();
        closeCast();
    }

    private void closeCast() {
        resetCut();
        lockRear();
        if (this.saver != null) {
            this.saver.ended();
        }
        this.handler.removeCallbacks(this.refreshPreview);
        this.tracking = false;
        if (!this.inputs.isShutdown()) {
            this.inputs.execute(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda93
                @Override // java.lang.Runnable
                public final void run() {
                    Panel.this.closePipe();
                }
            });
        }
        if (this.virtual != null) {
            int i = this.virtual.id;
            this.virtual.release();
            if (this.prefs.getInt("activeDisplay", -1) == i) {
                this.prefs.edit().remove("activeDisplay").apply();
            }
        }
        this.virtual = null;
        this.surface = null;
    }

    String stateLine() {
        return castPackage() + " " + (this.widgetMode ? "widget" : isStatic() ? "static" : CAST_3D) + (this.running ? " running" : " off") + (this.staging ? " staging" : "") + (this.rear == null ? "" : " rear page") + (this.rearHomeRequested ? " system rear" : "") + (this.virtual != null ? " display " + this.virtual.id : "");
    }

    void stop() {
        Log.i("VeilPanel", "stop, " + stateLine());
        this.rearHomeRequested = false;
        if (this.picking) {
            this.picking = false;
        }
        if (this.framer != null) {
            endFraming();
        }
        this.waker.close();
        this.handler.removeCallbacks(this.widgetStatePoll);
        this.staticWidget = null;
        if (this.rearWidgetHost != null && this.makerCard == null && this.officialControlDialog == null) {
            this.rearWidgetHost.stopListening();
        }
        this.staticWidgetParent = null;
        this.rearWidgetCanvas = null;
        this.rearWidgetView = null;
        this.staticView = null;
        this.castClock = null;
        this.running = false;
        this.pending = null;
        release();
        this.video = null;
        Screen screen = this.rear;
        this.rear = null;
        if (screen != null) {
            screen.finishAndRemoveTask();
        }
        this.lastFrame = null;
        renderPreview();
        this.status.setText("已停止");
        updateHome();
        this.handler.postDelayed(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda148
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m255lambda$stop$147$comveilrearPanel();
            }
        }, 3000L);
    }

    /* renamed from: lambda$stop$147$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m255lambda$stop$147$comveilrearPanel() {
        if (this.running || this.retrying) {
            return;
        }
        if (active == this || active == null) {
            KeepAlive.stop(getApplicationContext());
        }
    }

    @Override // android.app.Activity
    protected void onStart() {
        super.onStart();
        Log.i("VeilPanel", "shown, " + stateLine());
        this.shown = true;
        askForInput();
        inputAgain();
        keepCatalog();
        updateHome();
        syncStaticWidget();
        if (this.running && !this.staging && this.rear != null && !this.rearHomeRequested && Shizuku.granted() && !Shizuku.keepAliveRunning()) {
            this.worker.execute(new Panel$$ExternalSyntheticLambda27(this));
        }
    }

    @Override // android.app.Activity
    protected void onStop() {
        Log.i("VeilPanel", "hidden, " + stateLine());
        if (this.officialControlDialog != null) {
            this.officialControlDialog.dismiss();
        }
        this.quiet = false;
        this.shown = false;
        syncMakerCard();
        super.onStop();
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        this.shown = false;
        if (this.running && !isChangingConfigurations() && (KeepAlive.enabled(this) || KeepAlive.hidden(this))) {
            Log.i("VeilKeep", "panel closed, cast goes on");
        } else {
            shutdown(false);
        }
        super.onDestroy();
    }

    private boolean canHandOver() {
        return this.running && !this.staging && !this.widgetMode && this.framer == null && (this.launching == null || this.launching != this.virtual) && Shizuku.granted() && this.rear != null && !this.rear.isFinishing() && !this.rear.isDestroyed() && this.rear.getDisplay() != null && this.rear.getDisplay().getDisplayId() == 1 && (this.virtual == null || validSession());
    }

    private void takeOver(final Panel panel) {
        Log.i("VeilPanel", "takes over: " + panel.stateLine());
        this.rear = panel.rear;
        this.virtual = panel.virtual;
        this.codes = panel.codes;
        this.rearHomeRequested = panel.rearHomeRequested;
        this.backgroundAllowed = panel.backgroundAllowed;
        this.inputBlocked = panel.inputBlocked;
        this.inputAsked = panel.inputAsked;
        this.keeping = panel.keeping;
        this.restarts = panel.restarts;
        this.restartsSince = panel.restartsSince;
        this.cutOpen = panel.cutOpen;
        this.cutShown = this.cutOpen ? 0.0f : 1.0f;
        this.topKnown = this.cutOpen ? panel.video : null;
        if (this.virtual != null) {
            this.virtual.setSurface(null);
            panel.inputs.execute(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda24
                @Override // java.lang.Runnable
                public final void run() {
                    Panel.this.m260lambda$takeOver$149$comveilrearPanel(panel);
                }
            });
        }
        this.autoProjected = true;
        this.adopted = true;
        this.running = true;
        panel.shutdown(true);
    }

    /* renamed from: lambda$takeOver$149$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m260lambda$takeOver$149$comveilrearPanel(Panel panel) {
        final DataOutputStream dataOutputStream = panel.pipe;
        panel.pipe = null;
        this.inputs.execute(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m259lambda$takeOver$148$comveilrearPanel(dataOutputStream);
            }
        });
    }

    /* renamed from: lambda$takeOver$148$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m259lambda$takeOver$148$comveilrearPanel(DataOutputStream dataOutputStream) {
        this.pipe = dataOutputStream;
    }

    private void letGo() {
        this.waker.close();
        this.handler.removeCallbacksAndMessages(null);
        if (this.cutMove != null) {
            this.cutMove.cancel();
        }
        if (this.rearWidgetHost != null) {
            this.rearWidgetHost.stopListening();
        }
        this.staticWidget = null;
        this.staticWidgetParent = null;
        this.rearWidgetCanvas = null;
        this.rearWidgetView = null;
        this.staticView = null;
        this.castClock = null;
        this.running = false;
        this.pending = null;
        this.surface = null;
        this.virtual = null;
        this.video = null;
        this.rear = null;
        this.lastFrame = null;
    }

    private void shutdown(boolean z) {
        if (this.closed) {
            return;
        }
        this.closed = true;
        getApplicationContext().unregisterReceiver(this.unlockReceiver);
        if (this.saver != null) {
            this.saver.close();
        }
        ((DisplayManager) getSystemService(DisplayManager.class)).unregisterDisplayListener(this.castDisplayListener);
        if (this.debug != null) {
            this.debug.close();
        }
        Shizuku.setListener(null);
        if (active == this) {
            active = null;
        }
        this.handler.removeCallbacks(this.homePoll);
        if (z) {
            letGo();
        } else {
            stop();
        }
        if (z) {
            this.worker.shutdown();
        } else {
            this.worker.shutdownNow();
        }
        this.inputs.shutdown();
    }

    boolean isStatic() {
        return !License.unlocked || "static".equals(this.mode);
    }

    void setMode(String str) {
        if (CAST_3D.equals(str) && !License.unlocked) {
            showUnlock();
            return;
        }
        if ("static".equals(str) && !CarWidgetProfile.supports(castPackage())) {
            this.status.setText("还不支持" + castAppName() + "的小组件，只能用 3D 投屏");
            return;
        }
        Log.i("VeilPanel", "mode " + str);
        this.mode = str;
        this.prefs.edit().putString("mode", str).remove("saverStatic").apply();
        boolean z = !isStatic() && this.widgetMode && this.running;
        if (z) {
            stop();
            this.widgetMode = false;
        }
        applyMode();
        if (z) {
            start();
        }
        this.status.setText(isStatic() ? "静态：车况和按钮来自" + castAppName() + "的小组件" : "3D：投屏 " + castAppName());
        updateHome();
    }

    void applyMode() {
        boolean isStatic = isStatic();
        if (this.backgroundCard != null) {
            this.backgroundCard.setVisibility(isStatic() ? 0 : 8);
            if (isStatic() && this.backgroundRow.getChildCount() == 0) {
                fillBackgrounds();
            }
        }
        if (this.mode3d != null) {
            TextView[] textViewArr = {this.mode3d, this.modeStatic};
            for (int i = 0; i < 2; i++) {
                TextView textView = textViewArr[i];
                boolean z = (textView == this.modeStatic) == isStatic();
                Ui ui = this.ui;
                int i2 = -1184279;
                Ui ui2 = this.ui;
                textView.setBackground(ui.press(z ? ui2.round(-1184279, 0, 4.0f) : ui2.round(0, -14277079, 4.0f)));
                if (z) {
                    i2 = -16053492;
                }
                textView.setTextColor(i2);
            }
        }
        if (this.modeStatic != null) {
            boolean supports = CarWidgetProfile.supports(castPackage());
            this.ui.enable(this.modeStatic, supports);
            this.modeNote.setText(supports ? "" : License.unlocked ? "还不支持这个应用的小组件，只能用 3D 投屏。" : "这个应用只支持 3D 投屏，需要激活完整版。");
            this.modeNote.setVisibility(this.modeNote.length() > 0 ? 0 : 8);
        }
        if (this.staticBox != null) {
            this.staticBox.setVisibility(isStatic() ? 0 : 8);
        }
        if (this.castBox != null) {
            this.castBox.setVisibility(isStatic() ? 8 : 0);
        }
        if (this.staticView != null) {
            this.staticView.setVisibility(isStatic ? 0 : 8);
        }
        if (this.castClock != null) {
            this.castClock.setVisibility(isStatic ? 8 : 0);
        }
        if (isStatic && this.virtual != null) {
            closeCast();
        }
        if (!isStatic || !widgetNeedsApp()) {
            this.waker.close();
        }
        if (this.video != null) {
            this.video.setVisibility(isStatic ? 8 : 0);
        }
        syncStaticWidget();
        syncMakerCard();
        renderPreview();
        if (isStatic || !this.running || this.widgetMode || this.virtual != null || this.pending == null) {
            return;
        }
        openSurface();
    }

    private void buildCastBox() {
        LinearLayout linearLayout = this.body;
        this.castBox = card(this.lookBox);
        this.body = this.castBox;
        this.shortcutButton = rowButton(row(), "添加到桌面", new Panel$$ExternalSyntheticLambda80(this));
        this.ui.add(this.castBox, this.ui.text("在主屏请用这个快捷方式打开应用，避免和背屏抢画面。", 13.0f, -7500398), 6);
        backgroundToggle(this.castBox, "防误触", "长按背屏解锁后才能操作", this.prefs.getBoolean("touchLock", true), new Consumer() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda81
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                Panel.this.m151lambda$buildCastBox$150$comveilrearPanel((Boolean) obj);
            }
        });
        backgroundToggle(this.castBox, "闲置时定格画面", "30 秒不碰就停止渲染，碰一下恢复", this.prefs.getBoolean("saverRest", true), new Consumer() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda82
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                Panel.this.m152lambda$buildCastBox$151$comveilrearPanel((Boolean) obj);
            }
        });
        backgroundToggle(this.castBox, "限制为 30 帧", "更省电；切换时会重新投屏", this.prefs.getBoolean("saver30", true), new Consumer() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda83
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                Panel.this.m153lambda$buildCastBox$152$comveilrearPanel((Boolean) obj);
            }
        });
        backgroundToggle(this.castBox, "低电量转静态", "低于 20% 时改用静态，充电后恢复", this.prefs.getBoolean("saverLow", true), new Consumer() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda84
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                Panel.this.m154lambda$buildCastBox$153$comveilrearPanel((Boolean) obj);
            }
        });
        flush(this.castBox);
        this.body = linearLayout;
        this.castBox.setVisibility(isStatic() ? 8 : 0);
    }

    /* renamed from: lambda$buildCastBox$150$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m151lambda$buildCastBox$150$comveilrearPanel(Boolean bool) {
        this.prefs.edit().putBoolean("touchLock", bool.booleanValue()).apply();
        this.touchLock.reset();
    }

    /* renamed from: lambda$buildCastBox$151$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m152lambda$buildCastBox$151$comveilrearPanel(Boolean bool) {
        this.prefs.edit().putBoolean("saverRest", bool.booleanValue()).apply();
        if (castDraws()) {
            this.saver.active();
        }
    }

    /* renamed from: lambda$buildCastBox$152$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m153lambda$buildCastBox$152$comveilrearPanel(Boolean bool) {
        this.prefs.edit().putBoolean("saver30", bool.booleanValue()).apply();
        if (castDraws()) {
            recast();
        }
    }

    /* renamed from: lambda$buildCastBox$153$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m154lambda$buildCastBox$153$comveilrearPanel(Boolean bool) {
        this.prefs.edit().putBoolean("saverLow", bool.booleanValue()).apply();
    }

    private void defaultFraming() {
        loadView(defaultView(activePreset()));
        actionFeedback("已恢复默认取景");
    }

    private PresetStore.View viewOf(PresetStore.Preset preset) {
        return preset.view != null ? preset.view : defaultView(preset);
    }

    void buildStaticBox() {
        LinearLayout linearLayout = this.body;
        this.staticBox = card(this.lookBox);
        this.body = this.staticBox;
        buildBackgrounds();
        flush(this.staticBox);
        buildCars();
        backgroundToggle(this.staticBox, "车头翻转", "", this.prefs.getBoolean("sideMirror", false), new Consumer() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda16
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                Panel.this.m171lambda$buildStaticBox$154$comveilrearPanel((Boolean) obj);
            }
        });
        this.sideScaleLabel = label("", 16);
        ((LinearLayout.LayoutParams) this.sideScaleLabel.getLayoutParams()).topMargin = dp(6);
        final SeekBar slider = slider(45, new IntChange() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda17
            @Override // com.veil.rear.Panel.IntChange
            public final void on(int i) {
                Panel.this.m172lambda$buildStaticBox$155$comveilrearPanel(i);
            }
        });
        this.sideScaleLabel.setOnClickListener(new View.OnClickListener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda18
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                Panel.this.m173lambda$buildStaticBox$156$comveilrearPanel(slider, view);
            }
        });
        int i = this.prefs.getInt("sideScale", 100);
        slider.setProgress(i - 80);
        this.sideScaleLabel.setText("车图大小 " + i + "%");
        this.iconScaleLabel = label("", 16);
        ((LinearLayout.LayoutParams) this.iconScaleLabel.getLayoutParams()).topMargin = dp(6);
        final SeekBar slider2 = slider(60, new IntChange() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda19
            @Override // com.veil.rear.Panel.IntChange
            public final void on(int i2) {
                Panel.this.m174lambda$buildStaticBox$157$comveilrearPanel(i2);
            }
        });
        this.iconScaleLabel.setOnClickListener(new View.OnClickListener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda20
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                Panel.this.m175lambda$buildStaticBox$158$comveilrearPanel(slider2, view);
            }
        });
        int i2 = this.prefs.getInt(ICON_SCALE, 100);
        slider2.setProgress(i2 - 70);
        this.iconScaleLabel.setText("图标大小 " + i2 + "%");
        this.body = linearLayout;
        this.staticBox.setVisibility(isStatic() ? 0 : 8);
    }

    /* renamed from: lambda$buildStaticBox$154$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m171lambda$buildStaticBox$154$comveilrearPanel(Boolean bool) {
        this.prefs.edit().putBoolean("sideMirror", bool.booleanValue()).apply();
        reloadStatic();
    }

    /* renamed from: lambda$buildStaticBox$155$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m172lambda$buildStaticBox$155$comveilrearPanel(int i) {
        setSideScale(i + 80);
    }

    /* renamed from: lambda$buildStaticBox$156$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m173lambda$buildStaticBox$156$comveilrearPanel(SeekBar seekBar, View view) {
        setSideScale(100);
        seekBar.setProgress(20);
    }

    /* renamed from: lambda$buildStaticBox$157$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m174lambda$buildStaticBox$157$comveilrearPanel(int i) {
        setIconScale(i + 70);
    }

    /* renamed from: lambda$buildStaticBox$158$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m175lambda$buildStaticBox$158$comveilrearPanel(SeekBar seekBar, View view) {
        setIconScale(100);
        seekBar.setProgress(30);
    }

    private void buildCars() {
        this.ui.add(this.staticBox, this.ui.medium("车图", 16.0f, -1184279), 16);
        HorizontalScrollView horizontalScrollView = new HorizontalScrollView(this);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        this.carRow = this.ui.row();
        horizontalScrollView.addView(this.carRow);
        this.ui.add(this.staticBox, horizontalScrollView, 10);
        fillCars();
    }

    private void fillCars() {
        if (this.carRow == null) {
            return;
        }
        this.carRow.removeAllViews();
        this.makerTile = null;
        this.makerShown = null;
        boolean ownCar = ownCar();
        if (widgetHasPicture()) {
            this.makerTile = carTile(ownCar ? "原厂" : "原厂 · 点击导出", !ownCar, new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda41
                @Override // java.lang.Runnable
                public final void run() {
                    Panel.this.m185lambda$fillCars$159$comveilrearPanel();
                }
            });
            showMakerTile((this.widgetCache == null || !this.widgetCache.pkg.equals(castPackage())) ? new CarWidgetCache(this, castPackage()).photo : this.widgetCache.photo);
        }
        if (carFile().isFile()) {
            carTile("自定义", ownCar, new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda42
                @Override // java.lang.Runnable
                public final void run() {
                    Panel.this.m186lambda$fillCars$160$comveilrearPanel();
                }
            }).setImageBitmap(ownCarSmall());
        }
        ImageView carTile = carTile("导入图片", false, new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda43
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m187lambda$fillCars$161$comveilrearPanel();
            }
        });
        carTile.setScaleType(ImageView.ScaleType.CENTER);
        carTile.setImageResource(R.drawable.ic_input_add);
        carTile.setImageTintList(ColorStateList.valueOf(-7500398));
    }

    /* renamed from: lambda$fillCars$159$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m185lambda$fillCars$159$comveilrearPanel() {
        if (!ownCar()) {
            showMakerCar();
        } else {
            chooseCar(false);
        }
    }

    /* renamed from: lambda$fillCars$160$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m186lambda$fillCars$160$comveilrearPanel() {
        chooseCar(true);
    }

    /* renamed from: lambda$fillCars$161$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m187lambda$fillCars$161$comveilrearPanel() {
        pick(PICK_CAR);
    }

    private ImageView carTile(String str, boolean z, Runnable runnable) {
        ImageView tile = tile(this.carRow, "车图：", str, 104, 66, runnable);
        tile.setScaleType(ImageView.ScaleType.FIT_CENTER);
        tile.setPadding(dp(8), dp(8), dp(8), dp(8));
        markTile((LinearLayout) tile.getParent(), z);
        return tile;
    }

    private void showMakerTile(Bitmap bitmap) {
        if (this.makerTile == null || bitmap == null || bitmap == this.makerShown) {
            return;
        }
        this.makerShown = bitmap;
        this.makerTile.setImageBitmap(StaticView.trim(bitmap));
    }

    private void chooseCar(boolean z) {
        this.prefs.edit().putBoolean(ownCarKey(castPackage()), z).apply();
        fillCars();
        reloadStatic();
        updateHome();
    }

    private Bitmap ownCarSmall() {
        File carFile = carFile();
        String str = carFile.getPath() + " " + carFile.lastModified();
        if (str.equals(this.ownSmallOf)) {
            return this.ownSmall;
        }
        this.ownSmallOf = str;
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inJustDecodeBounds = true;
        BitmapFactory.decodeFile(carFile.getPath(), options);
        BitmapFactory.Options options2 = new BitmapFactory.Options();
        options2.inSampleSize = Math.max(1, Integer.highestOneBit(Math.max(1, Math.max(options.outWidth, options.outHeight) / 400)));
        Bitmap decodeFile = BitmapFactory.decodeFile(carFile.getPath(), options2);
        Bitmap trim = decodeFile == null ? null : StaticView.trim(decodeFile);
        this.ownSmall = trim;
        return trim;
    }

    private void showMakerCar() {
        Bitmap read = this.staticWidget == null ? null : CarWidgetPhoto.read(this.staticWidget, true);
        if (read == null) {
            read = this.makerShown;
        }
        final Bitmap bitmap = read;
        if (bitmap == null) {
            actionFeedback("还没有读到原厂车图，请先用静态模式投屏");
            return;
        }
        LinearLayout col = this.ui.col();
        final Dialog sheet = sheet(col, "原厂车图");
        ImageView imageView = new ImageView(this);
        imageView.setBackground(this.ui.round(-14277079, 0, 6.0f));
        imageView.setPadding(dp(14), dp(14), dp(14), dp(14));
        imageView.setImageBitmap(bitmap);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, dp(180));
        layoutParams.topMargin = dp(14);
        col.addView(imageView, layoutParams);
        this.ui.add(col, this.ui.text(bitmap.getWidth() + " × " + bitmap.getHeight() + "，透明背景 PNG", 13.0f, -7500398), 10);
        final TextView button = this.ui.button("导出到相册", 1, null, null);
        final String castAppName = castAppName();
        button.setOnClickListener(new View.OnClickListener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda63
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                Panel.this.m238lambda$showMakerCar$164$comveilrearPanel(button, bitmap, castAppName, sheet, view);
            }
        });
        Ui ui = this.ui;
        Objects.requireNonNull(sheet);
        sheetRow(col, ui.button("取消", 0, null, new LogReport$$ExternalSyntheticLambda1(sheet)), button);
        sheet.show();
    }

    /* renamed from: lambda$showMakerCar$164$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m238lambda$showMakerCar$164$comveilrearPanel(final TextView textView, final Bitmap bitmap, final String str, final Dialog dialog, View view) {
        this.ui.enable(textView, false);
        this.worker.execute(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda156
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m237lambda$showMakerCar$163$comveilrearPanel(bitmap, str, dialog, textView);
            }
        });
    }

    /* renamed from: lambda$showMakerCar$163$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m237lambda$showMakerCar$163$comveilrearPanel(Bitmap bitmap, String str, final Dialog dialog, final TextView textView) {
        final String exc;
        try {
            savePicture(bitmap, str + "-原厂车图");
            exc = null;
        } catch (Exception e) {
            Log.w("VeilPanel", "export", e);
            exc = e.getMessage() == null ? e.toString() : e.getMessage();
        }
        this.handler.post(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda35
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m236lambda$showMakerCar$162$comveilrearPanel(exc, dialog, textView);
            }
        });
    }

    /* renamed from: lambda$showMakerCar$162$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m236lambda$showMakerCar$162$comveilrearPanel(String str, Dialog dialog, TextView textView) {
        if (isDestroyed()) {
            return;
        }
        if (str == null) {
            dialog.dismiss();
        } else {
            this.ui.enable(textView, true);
        }
        Toast.makeText(this, str == null ? "已保存到相册的 Veil 文件夹" : "导出失败：" + str, 1).show();
    }

    private void savePicture(Bitmap bitmap, String str) throws IOException {
        Uri contentUri = MediaStore.Images.Media.getContentUri("external_primary");
        ContentValues contentValues = new ContentValues();
        contentValues.put("_display_name", str + ".png");
        contentValues.put("mime_type", "image/png");
        contentValues.put("relative_path", "Pictures/Veil");
        contentValues.put("is_pending", (Integer) 1);
        Uri insert = getContentResolver().insert(contentUri, contentValues);
        if (insert == null) {
            throw new IOException("相册没有响应");
        }
        try {
            OutputStream openOutputStream = getContentResolver().openOutputStream(insert);
            if (openOutputStream != null) {
                try {
                    if (bitmap.compress(Bitmap.CompressFormat.PNG, 100, openOutputStream)) {
                        if (openOutputStream != null) {
                            openOutputStream.close();
                        }
                        contentValues.clear();
                        contentValues.put("is_pending", (Integer) 0);
                        getContentResolver().update(insert, contentValues, null, null);
                        return;
                    }
                } catch (Throwable th) {
                    if (openOutputStream != null) {
                        try {
                            openOutputStream.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                    }
                    throw th;
                }
            }
            throw new IOException("图片保存失败");
        } catch (IOException | RuntimeException e) {
            getContentResolver().delete(insert, null, null);
            throw e;
        }
    }

    private void setIconScale(int i) {
        this.prefs.edit().putInt(ICON_SCALE, i).apply();
        this.iconScaleLabel.setText("图标大小 " + i + "%");
        if (this.staticView != null) {
            this.staticView.iconsSized();
        }
        renderPreview();
    }

    private void setSideScale(int i) {
        this.prefs.edit().putInt("sideScale", i).apply();
        this.sideScaleLabel.setText("车图大小 " + i + "%");
        if (this.staticView != null) {
            this.staticView.placePicture();
        }
        renderPreview();
    }

    void reloadStatic() {
        if (this.staticView != null) {
            this.staticView.reload();
        }
        renderPreview();
    }

    void pick(int i) {
        startActivityForResult(Intent.createChooser(new Intent("android.intent.action.GET_CONTENT").setType("image/*").addCategory("android.intent.category.OPENABLE"), i == PICK_CAR ? "选择车辆侧面图" : "选择背景图"), i);
    }

    @Override // android.app.Activity
    protected void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        bundle.putInt("pendingWidgetId", this.pendingWidgetId);
        bundle.putBoolean("bindingCarWidget", this.bindingCarWidget);
    }

    @Override // android.app.Activity
    protected void onActivityResult(final int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        if (i == BIND_REAR_WIDGET || i == 45) {
            int i3 = this.pendingWidgetId;
            if (i3 > 0) {
                if (i2 == -1) {
                    if (i != BIND_REAR_WIDGET) {
                        completeRearWidgetBind(i3);
                        return;
                    } else {
                        acceptWidgetBind(i3);
                        return;
                    }
                }
                rejectWidgetBind(i3);
                return;
            }
            return;
        }
        if ((i != PICK_CAR && i != PICK_BACKGROUND && i != 45) || i2 != -1 || intent == null || intent.getData() == null) {
            return;
        }
        final Uri data = intent.getData();
        final File carFile = carFile();
        final String castPackage = castPackage();
        this.worker.execute(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m207lambda$onActivityResult$168$comveilrearPanel(i, data, carFile, castPackage);
            }
        });
    }

    /* renamed from: lambda$onActivityResult$168$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m207lambda$onActivityResult$168$comveilrearPanel(final int i, Uri uri, File file, String str) {
        final String str2;
        try {
        } catch (Exception e) {
            str2 = "导入失败：" + e.getMessage();
        }
        if (i == 45) {
            final PresetStore.Preset importJson = PresetStore.importJson(this, this.prefs, readImport(uri));
            this.handler.post(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda94
                @Override // java.lang.Runnable
                public final void run() {
                    Panel.this.m205lambda$onActivityResult$165$comveilrearPanel(importJson);
                }
            });
            return;
        }
        if (i == PICK_BACKGROUND) {
            SideBackground.importImage(this, uri);
            SideBackground.select(this, SideBackground.CUSTOM);
            str2 = "已换成自定义背景";
        } else {
            Bitmap decodeBitmap = ImageDecoder.decodeBitmap(ImageDecoder.createSource(getContentResolver(), uri), new ImageDecoder.OnHeaderDecodedListener() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda95
                @Override // android.graphics.ImageDecoder.OnHeaderDecodedListener
                public final void onHeaderDecoded(ImageDecoder imageDecoder, ImageDecoder.ImageInfo imageInfo, ImageDecoder.Source source) {
                    Panel.lambda$onActivityResult$166(imageDecoder, imageInfo, source);
                }
            });
            FileOutputStream fileOutputStream = new FileOutputStream(file);
            try {
                decodeBitmap.compress(Bitmap.CompressFormat.PNG, 100, fileOutputStream);
                fileOutputStream.close();
                str2 = decodeBitmap.hasAlpha() ? "已导入车图" : "已导入车图，但这张图没有透明背景，会显示成方块";
                this.prefs.edit().putBoolean("sideMirror", false).putBoolean(ownCarKey(str), true).apply();
            } finally {
            }
        }
        this.handler.post(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda96
            @Override // java.lang.Runnable
            public final void run() {
                Panel.this.m206lambda$onActivityResult$167$comveilrearPanel(str2, i);
            }
        });
    }

    /* renamed from: lambda$onActivityResult$165$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m205lambda$onActivityResult$165$comveilrearPanel(PresetStore.Preset preset) {
        m194lambda$handleDebugCommand$171$comveilrearPanel(preset.id);
        this.status.setText("已导入预设：" + preset.name);
    }

    static /* synthetic */ void lambda$onActivityResult$166(ImageDecoder imageDecoder, ImageDecoder.ImageInfo imageInfo, ImageDecoder.Source source) {
        int width = imageInfo.getSize().getWidth();
        int height = imageInfo.getSize().getHeight();
        double min = Math.min(1.0d, 2400.0d / Math.max(width, height));
        imageDecoder.setTargetSize(Math.max(1, (int) (width * min)), Math.max(1, (int) (height * min)));
        imageDecoder.setAllocator(1);
    }

    /* renamed from: lambda$onActivityResult$167$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m206lambda$onActivityResult$167$comveilrearPanel(String str, int i) {
        this.status.setText(str);
        if (i == PICK_BACKGROUND) {
            fillBackgrounds();
        } else {
            fillCars();
        }
        reloadStatic();
        updateHome();
    }

    String readImport(Uri uri) throws Exception {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        InputStream openInputStream = getContentResolver().openInputStream(uri);
        try {
            if (openInputStream == null) {
                throw new IOException("无法读取文件");
            }
            byte[] bArr = new byte[4096];
            while (true) {
                int read = openInputStream.read(bArr);
                if (read != -1) {
                    if (byteArrayOutputStream.size() + read > 65536) {
                        throw new IOException("配置超过 64 KB");
                    }
                    byteArrayOutputStream.write(bArr, 0, read);
                } else {
                    if (openInputStream != null) {
                        openInputStream.close();
                    }
                    String byteArrayOutputStream2 = byteArrayOutputStream.toString("UTF-8");
                    return byteArrayOutputStream2.startsWith("\ufeff") ? byteArrayOutputStream2.substring(1) : byteArrayOutputStream2;
                }
            }
        } catch (Throwable th) {
            if (openInputStream != null) {
                try {
                    openInputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
            }
            throw th;
        }
    }

    private void onLogoTap() {
        long uptimeMillis = SystemClock.uptimeMillis();
        if (uptimeMillis - this.logoFirstTap > 2500) {
            this.logoTaps = 0;
            this.logoFirstTap = uptimeMillis;
        }
        int i = this.logoTaps + 1;
        this.logoTaps = i;
        if (i < 5) {
            return;
        }
        this.logoTaps = 0;
        if (this.debug != null) {
            this.debug.show();
        } else if (!Shizuku.granted()) {
            actionFeedback("请先授权 Shizuku 再开启远程协助");
        } else {
            actionFeedback("正在开启远程协助…");
            beginAssistance(true);
        }
    }

    void debugButtonText(String str) {
        if (this.debugButton != null) {
            this.debugButton.setText(str);
        }
    }

    void beginAssistance(boolean z) {
        debugButtonText("正在连接…");
        this.debug = new DebugLink(this);
        this.debug.start(z);
    }

    private static String debugStr(Bundle bundle, String... strArr) {
        Object obj;
        if (bundle == null) {
            return "";
        }
        for (String str : strArr) {
            if (bundle.containsKey(str) && (obj = bundle.get(str)) != null) {
                String trim = String.valueOf(obj).trim();
                if (!trim.isEmpty() && !"null".equals(trim)) {
                    return trim;
                }
            }
        }
        return "";
    }

    private static boolean debugHas(Bundle bundle, String... strArr) {
        if (bundle == null) {
            return false;
        }
        for (String str : strArr) {
            if (bundle.containsKey(str)) {
                return true;
            }
        }
        return false;
    }

    private static float debugFloat(Bundle bundle, String str, float f) {
        if (bundle == null || !bundle.containsKey(str)) {
            return f;
        }
        Object obj = bundle.get(str);
        if (obj instanceof Number) {
            return ((Number) obj).floatValue();
        }
        try {
            return Float.parseFloat(String.valueOf(obj).trim());
        } catch (Exception e) {
            throw new IllegalArgumentException(str + " 不是数字");
        }
    }

    private static float debugFloatAny(Bundle bundle, float f, String... strArr) {
        for (String str : strArr) {
            if (debugHas(bundle, str)) {
                return debugFloat(bundle, str, f);
            }
        }
        return f;
    }

    private static int debugIntAny(Bundle bundle, int i, String... strArr) {
        float debugFloatAny = debugFloatAny(bundle, i, strArr);
        if (Float.isNaN(debugFloatAny) || Float.isInfinite(debugFloatAny)) {
            throw new IllegalArgumentException("数值无效");
        }
        return Math.round(debugFloatAny);
    }

    private static int clampInt(int i, int i2, int i3) {
        return Math.max(i2, Math.min(i3, i));
    }

    private static float clampFloat(float f, float f2, float f3) {
        return Math.max(f2, Math.min(f3, f));
    }

    static RearFit rearFit(Context context) {
        Display display = ((DisplayManager) context.getSystemService(DisplayManager.class)).getDisplay(1);
        Point point = new Point();
        if (display != null) {
            display.getRealSize(point);
        }
        if (point.x <= 0 || point.y <= 0) {
            return new RearFit(REAR_W, REAR_H, 296);
        }
        DisplayCutout cutout = display.getCutout();
        return new RearFit(point.x, point.y, cutout != null ? cutout.getSafeInsetLeft() : 296);
    }

    private int cameraWidth() {
        return rearFit(this).camera;
    }

    private int rearCorner() {
        Display display = ((DisplayManager) getSystemService(DisplayManager.class)).getDisplay(1);
        RoundedCorner roundedCorner = display == null ? null : display.getRoundedCorner(1);
        if (roundedCorner == null) {
            return 0;
        }
        return roundedCorner.getRadius();
    }

    void startFraming() {
    }

    private void awaitFraming(final int i) {
        if (this.framer != null || !this.shown) {
            return;
        }
        if (this.running && !this.staging && this.virtual != null && this.surface != null && this.staticWidgetParent != null) {
            frame();
        } else if (i <= 0) {
            this.status.setText("请先用 3D 投屏，再悬浮取景");
        } else {
            this.handler.postDelayed(new Runnable() { // from class: com.veil.rear.Panel$$ExternalSyntheticLambda23
                @Override // java.lang.Runnable
                public final void run() {
                    Panel.this.m143lambda$awaitFraming$169$comveilrearPanel(i);
                }
            }, 300L);
        }
    }

    /* renamed from: lambda$awaitFraming$169$com-veil-rear-Panel, reason: not valid java name */
    /* synthetic */ void m143lambda$awaitFraming$169$comveilrearPanel(int i) {
        awaitFraming(i - 1);
    }

    private void frame() {
        resetCut();
        if (this.saver != null) {
            this.saver.ended();
        }
        RearFit rearFit = rearFit(this);
        final int i = HALF_W;
        float f = HALF_W;
        this.framer = new FramePicker(this, HALF_W, HALF_H, 572.0f / f, 296.0f / f, (rearCorner() / rearFit.factor) / f, new FramePicker.Callback(this) { // from class: com.veil.rear.Panel.14
            final /* synthetic */ Panel this$0;

            {
                this.this$0 = this;
            }

            @Override // com.veil.rear.FramePicker.Callback
            public void surface(Surface surface) {
                if (this.this$0.virtual != null) {
                    this.this$0.virtual.setSurface(surface);
                }
            }

            @Override // com.veil.rear.FramePicker.Callback
            public void touch(View view, MotionEvent motionEvent) {
                this.this$0.touch(view, motionEvent);
            }

            @Override // com.veil.rear.FramePicker.Callback
            public void done(float f2, float f3, float f4, float f5, float f6) {
                float fw = this.this$0.fw() / this.this$0.framer.screenW;
                float f7 = i / (f4 * fw);
                float f8 = 608.0f / this.this$0.framer.screenW;
                this.this$0.cutH = Math.round(f6 * f8);
                this.this$0.cutY = this.this$0.cutH > 0 ? Math.round(f5 * f8) : 0;
                this.this$0.width = i;
                this.this$0.height = Panel.REAR_H;
                if (this.this$0.cropW != null) {
                    this.this$0.cropW.setProgress(this.this$0.width - 160);
                }
                if (this.this$0.cropH != null) {
                    this.this$0.cropH.setProgress(this.this$0.height - 160);
                }
                this.this$0.scale = f7;
                this.this$0.left = (-f2) * fw * f7;
                this.this$0.top = (-f3) * fw * f7;
                this.this$0.applyCrop();
                this.this$0.endFraming();
                this.this$0.status.setText("取景已更新，满意的话记得保存预设");
            }

            @Override // com.veil.rear.FramePicker.Callback
            public void cancelled() {
                this.this$0.endFraming();
                this.this$0.status.setText("已取消悬浮取景");
            }
        });
        this.framingCover = this.ui.bold("正在手机上取景", 12.0f, -1);
        this.framingCover.setBackgroundColor(-16777216);
        this.framingCover.setGravity(17);
        this.framingCover.setPadding(cameraWidth(), 0, 0, 0);
        this.staticWidgetParent.addView(this.framingCover, new FrameLayout.LayoutParams(-1, -1));
        View view = this.castClock == null ? null : (View) this.castClock.getParent();
        if (view != null && view.getWidth() > 0 && this.castClock.getWidth() > 0) {
            this.framer.clock(new RectF(rearFit.baseX(this.castClock.getLeft()) / 904.0f, rearFit.baseY(this.castClock.getTop()) / 904.0f, rearFit.baseX(this.castClock.getRight()) / 904.0f, rearFit.baseY(this.castClock.getBottom()) / 904.0f), (this.castClock.getTextSize() / rearFit.factor) / 904.0f);
        }
        float fw = fw() / this.framer.screenW;
        this.framer.show((((this.width - HALF_W) - this.left) / this.scale) / fw, ((((this.height - 572) / 2.0f) - this.top) / this.scale) / fw, (f / this.scale) / fw, (this.cutY * this.framer.screenW) / 608.0f, (this.cutH * this.framer.screenW) / 608.0f);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void endFraming() {
        FramePicker framePicker = this.framer;
        this.framer = null;
        this.tracking = false;
        if (framePicker != null) {
            framePicker.hide();
        }
        if (this.framingCover != null && (this.framingCover.getParent() instanceof ViewGroup)) {
            ((ViewGroup) this.framingCover.getParent()).removeView(this.framingCover);
        }
        this.framingCover = null;
        drawCast(true);
        if (this.saver == null || !castDraws()) {
            return;
        }
        this.saver.started();
    }

    private boolean applyDebugGeometry(Bundle bundle) {
        boolean z;
        if (bundle == null) {
            return false;
        }
        boolean z2 = true;
        if (debugHas(bundle, "cropW", "cropWidth", "width")) {
            this.width = clampInt(debugIntAny(bundle, this.width, "cropW", "cropWidth", "width"), 160, REAR_W);
            if (this.cropW != null) {
                this.cropW.setProgress(this.width - 160);
            }
            this.prefs.edit().putInt("cropW", this.width).apply();
            z = true;
        } else {
            z = false;
        }
        if (debugHas(bundle, "cropH", "cropHeight", "height")) {
            this.height = clampInt(debugIntAny(bundle, this.height, "cropH", "cropHeight", "height"), 160, REAR_H);
            if (this.cropH != null) {
                this.cropH.setProgress(this.height - 160);
            }
            this.prefs.edit().putInt("cropH", this.height).apply();
            z = true;
        }
        if (debugHas(bundle, "scale")) {
            float debugFloat = debugFloat(bundle, "scale", this.scale);
            if (debugFloat > 4.0f) {
                debugFloat /= 100.0f;
            }
            this.scale = clampFloat(debugFloat, 0.15f, 2.0f);
            z = true;
        } else if (debugHas(bundle, "zoom", "scalePct")) {
            this.scale = clampFloat(debugFloatAny(bundle, this.scale * 100.0f, "zoom", "scalePct") / 100.0f, 0.15f, 2.0f);
            z = true;
        }
        if (debugHas(bundle, "left", "x")) {
            this.left = debugFloatAny(bundle, this.left, "left", "x");
            z = true;
        }
        if (debugHas(bundle, "top", "y")) {
            this.top = debugFloatAny(bundle, this.top, "top", "y");
            z = true;
        }
        if (debugHas(bundle, "cutY", "cutH")) {
            this.cutH = clampInt(debugIntAny(bundle, this.cutH, "cutH"), 0, 662);
            this.cutY = clampInt(debugIntAny(bundle, this.cutY, "cutY"), 0, 1324 - this.cutH);
        } else {
            z2 = z;
        }
        if (z2) {
            apply();
        }
        return z2;
    }

    private String debugAppLabel(String str) {
        try {
            return getPackageManager().getApplicationLabel(getPackageManager().getApplicationInfo(str, 0)).toString();
        } catch (Exception e) {
            return str;
        }
    }

    private JSONObject debugState() {
        try {
            JSONObject jSONObject = new JSONObject();
            PresetStore.Preset activePreset = activePreset();
            if (activePreset != null) {
                jSONObject.put("preset", new JSONObject().put("id", activePreset.id).put("name", activePreset.name).put("package", activePreset.pkg).put("activity", activePreset.activity).put("widget", boundCarWidgetId()));
            }
            JSONObject put = jSONObject.put("mode", this.mode).put("running", this.running).put("staging", this.staging).put("shizuku", Shizuku.granted());
            boolean z = true;
            if (((DisplayManager) getSystemService(DisplayManager.class)).getDisplay(1) == null) {
                z = false;
            }
            put.put("rearDisplay", z).put("virtual", this.virtual == null ? JSONObject.NULL : new JSONObject().put("id", this.virtual.id)).put("virtualSize", new JSONObject().put("vw", HALF_W).put("vh", HALF_H).put("vdpi", HALF_DPI)).put("geometry", new JSONObject().put("left", this.left).put("top", this.top).put("scale", this.scale).put("zoomPct", Math.round(this.scale * 100.0f)).put("cropW", this.width).put("cropH", this.height).put("cutY", this.cutY).put("cutH", this.cutH)).put("screen", new JSONObject().put("w", REAR_W).put("h", REAR_H));
            return jSONObject;
        } catch (Exception e) {
            return new JSONObject();
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:32:0x06ac A[Catch: Exception -> 0x0760, TryCatch #0 {Exception -> 0x0760, blocks: (B:15:0x0712, B:17:0x0718, B:19:0x071e, B:20:0x0731, B:30:0x069a, B:32:0x06ac, B:34:0x06b4, B:36:0x06ce, B:37:0x06d2, B:39:0x06e1, B:41:0x06e5, B:42:0x06e8, B:60:0x0680, B:174:0x03d8, B:179:0x041a, B:181:0x0424, B:182:0x044e, B:186:0x045a, B:188:0x0460, B:189:0x0466, B:191:0x0483, B:196:0x0495, B:198:0x04a7, B:200:0x04ae, B:201:0x0499, B:204:0x04a3, B:206:0x048f, B:207:0x04c4, B:210:0x04ce, B:212:0x04d4, B:213:0x04e2, B:215:0x04ff, B:217:0x0505, B:219:0x0516, B:220:0x0520, B:222:0x0526, B:224:0x0534, B:226:0x053c, B:233:0x054b, B:235:0x0569, B:237:0x0571, B:239:0x0584, B:240:0x0579, B:242:0x057d, B:244:0x0581, B:245:0x059c, B:246:0x05b4, B:251:0x05b5, B:252:0x05bc, B:253:0x05bd, B:255:0x05c5, B:258:0x05cf, B:260:0x05d7, B:261:0x05df, B:263:0x05e7, B:265:0x0603, B:266:0x0606, B:267:0x061c, B:269:0x0624, B:270:0x062c, B:273:0x0636, B:274:0x064e, B:275:0x064f, B:277:0x0653, B:280:0x0658, B:281:0x0660, B:282:0x0674, B:283:0x067d), top: B:10:0x0040 }] */
    /* JADX WARN: Removed duplicated region for block: B:45:0x0754 A[Catch: Exception -> 0x075e, TryCatch #1 {Exception -> 0x075e, blocks: (B:22:0x0738, B:43:0x074a, B:44:0x0753, B:45:0x0754, B:46:0x075d), top: B:10:0x0040 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    java.lang.String handleDebugCommand(android.content.Intent r18) {
        /*
            Method dump skipped, instructions count: 1931
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.veil.rear.Panel.handleDebugCommand(android.content.Intent):java.lang.String");
    }
}
