package com.veil.rear;

import android.content.Context;
import android.graphics.SurfaceTexture;
import android.opengl.GLES20;
import android.opengl.GLSurfaceView;
import android.os.SystemClock;
import android.view.Surface;
import java.nio.Buffer;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.FloatBuffer;
import java.util.function.Consumer;
import javax.microedition.khronos.egl.EGLConfig;
import javax.microedition.khronos.opengles.GL10;

/* loaded from: classes.dex */
final class CastGpuView extends GLSurfaceView implements GLSurfaceView.Renderer {
    private static final int MARK_H = 160;
    private static final int MARK_W = 48;
    private boolean away;
    volatile long frames;
    private volatile float[] geometry;
    private boolean hasFrame;
    private boolean haveProbe;
    private volatile boolean held;
    private long lastLook;
    private long lastProbe;
    private long lastStamp;
    private final Listener listener;
    private int looksSame;
    private int markFramebuffer;
    private float markFrom;
    private final ByteBuffer markPixels;
    private int markProgram;
    private long observedTap;
    private Consumer<Boolean> onScroll;
    private int outputHeight;
    private int outputWidth;
    private volatile long pageTapAt;
    private int paletteFramebuffer;
    private int paletteIndex;
    private int paletteProgram;
    private boolean paletteReady;
    private final int[] paletteTextures;
    private final byte[] previousProbe;
    private final ByteBuffer probe;
    private Surface producer;
    private int program;
    private final FloatBuffer quad;
    private final Runnable redraw;
    private long settleUntil;
    private final int sourceHeight;
    private final int sourceWidth;
    private int stableProbes;
    private volatile boolean surfaceActive;
    private volatile SurfaceTexture texture;
    private int textureId;
    private byte[] top;
    private final float[] transform;
    private boolean waitingForPage;

    interface Listener {
        void gone(Surface surface);

        void ready(Surface surface);
    }

    void holdForPageChange() {
        this.pageTapAt = SystemClock.uptimeMillis();
        requestRender();
    }

    void held(boolean z) {
        this.held = z;
        if (!z) {
            keepLooking();
        }
    }

    /* renamed from: lambda$rememberTop$0$com-veil-rear-CastGpuView, reason: not valid java name */
    /* synthetic */ void m20lambda$rememberTop$0$comveilrearCastGpuView(float f) {
        if (this.hasFrame) {
            this.markFrom = f;
            this.top = mark();
        }
    }

    void rememberTop(final float f) {
        queueEvent(new Runnable() { // from class: com.veil.rear.CastGpuView$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                CastGpuView.this.m20lambda$rememberTop$0$comveilrearCastGpuView(f);
            }
        });
    }

    void topFrom(CastGpuView castGpuView) {
        final byte[] bArr = castGpuView.top;
        final float f = castGpuView.markFrom;
        queueEvent(new Runnable() { // from class: com.veil.rear.CastGpuView$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                CastGpuView.this.m21lambda$topFrom$1$comveilrearCastGpuView(bArr, f);
            }
        });
    }

    /* renamed from: lambda$topFrom$1$com-veil-rear-CastGpuView, reason: not valid java name */
    /* synthetic */ void m21lambda$topFrom$1$comveilrearCastGpuView(byte[] bArr, float f) {
        if (bArr != null) {
            this.markFrom = f;
            this.top = bArr;
        }
    }

    /* renamed from: lambda$watchScroll$2$com-veil-rear-CastGpuView, reason: not valid java name */
    /* synthetic */ void m22lambda$watchScroll$2$comveilrearCastGpuView(Consumer consumer) {
        this.onScroll = consumer;
        this.away = false;
        this.looksSame = 0;
    }

    void watchScroll(final Consumer<Boolean> consumer) {
        queueEvent(new Runnable() { // from class: com.veil.rear.CastGpuView$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                CastGpuView.this.m22lambda$watchScroll$2$comveilrearCastGpuView(consumer);
            }
        });
        keepLooking();
    }

    private void keepLooking() {
        queueEvent(new Runnable() { // from class: com.veil.rear.CastGpuView$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                CastGpuView.this.m14lambda$keepLooking$3$comveilrearCastGpuView();
            }
        });
        requestRender();
    }

    /* renamed from: lambda$keepLooking$3$com-veil-rear-CastGpuView, reason: not valid java name */
    /* synthetic */ void m14lambda$keepLooking$3$comveilrearCastGpuView() {
        this.settleUntil = Math.max(this.settleUntil, SystemClock.uptimeMillis() + 700);
    }

    private void lookAtScroll() {
        long uptimeMillis = SystemClock.uptimeMillis();
        final Consumer<Boolean> consumer = this.onScroll;
        if (consumer == null || this.top == null) {
            return;
        }
        if (uptimeMillis - this.lastLook < (this.away ? 120 : 40)) {
            return;
        }
        this.lastLook = uptimeMillis;
        byte[] mark = mark();
        int i = 0;
        for (int i2 = 0; i2 < mark.length; i2 += 4) {
            int i3 = 0;
            for (int i4 = 0; i4 < 3; i4++) {
                int i5 = i2 + i4;
                i3 = Math.max(i3, Math.abs((mark[i5] & 255) - (this.top[i5] & 255)));
            }
            if (i3 > 28) {
                i++;
            }
        }
        float f = i / 7680.0f;
        this.looksSame = f < 0.015f ? this.looksSame + 1 : 0;
        if (this.away || f <= 0.03f) {
            if (!this.held && this.looksSame >= 3) {
                this.away = false;
                this.onScroll = null;
                post(new Runnable() { // from class: com.veil.rear.CastGpuView$$ExternalSyntheticLambda2
                    @Override // java.lang.Runnable
                    public final void run() {
                        consumer.accept(false);
                    }
                });
                return;
            }
            return;
        }
        this.away = true;
        post(new Runnable() { // from class: com.veil.rear.CastGpuView$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                consumer.accept(true);
            }
        });
    }

    private byte[] mark() {
        GLES20.glBindFramebuffer(36160, this.markFramebuffer);
        GLES20.glViewport(0, 0, MARK_W, MARK_H);
        GLES20.glUseProgram(this.markProgram);
        GLES20.glActiveTexture(33984);
        GLES20.glBindTexture(36197, this.textureId);
        GLES20.glUniformMatrix4fv(GLES20.glGetUniformLocation(this.markProgram, "transform"), 1, false, this.transform, 0);
        GLES20.glUniform1f(GLES20.glGetUniformLocation(this.markProgram, "part"), 1.0f - this.markFrom);
        drawQuad(this.markProgram);
        this.markPixels.position(0);
        GLES20.glReadPixels(0, 0, MARK_W, MARK_H, 6408, 5121, this.markPixels);
        GLES20.glBindFramebuffer(36160, 0);
        GLES20.glViewport(0, 0, this.outputWidth, this.outputHeight);
        byte[] bArr = new byte[30720];
        this.markPixels.position(0);
        this.markPixels.get(bArr);
        return bArr;
    }

    private void initMark() {
        this.top = null;
        this.markProgram = GLES20.glCreateProgram();
        GLES20.glAttachShader(this.markProgram, shader(35633, "attribute vec2 pos; varying vec2 point; void main(){gl_Position=vec4(pos,0.,1.);point=(pos+1.)*.5;}"));
        GLES20.glAttachShader(this.markProgram, shader(35632, "#extension GL_OES_EGL_image_external : require\nprecision highp float;\nuniform samplerExternalOES image; uniform mat4 transform; uniform float part; varying vec2 point;void main(){gl_FragColor=vec4(texture2D(image,(transform*vec4(point.x,point.y*part,0.,1.)).xy).rgb,1.);}"));
        GLES20.glLinkProgram(this.markProgram);
        int[] iArr = new int[1];
        GLES20.glGetProgramiv(this.markProgram, 35714, iArr, 0);
        if (iArr[0] == 0) {
            throw new IllegalStateException(GLES20.glGetProgramInfoLog(this.markProgram));
        }
        GLES20.glGenTextures(1, iArr, 0);
        GLES20.glActiveTexture(33985);
        GLES20.glBindTexture(3553, iArr[0]);
        GLES20.glTexImage2D(3553, 0, 6408, MARK_W, MARK_H, 0, 6408, 5121, null);
        GLES20.glTexParameteri(3553, 10241, 9728);
        int i = iArr[0];
        GLES20.glGenFramebuffers(1, iArr, 0);
        this.markFramebuffer = iArr[0];
        GLES20.glBindFramebuffer(36160, this.markFramebuffer);
        GLES20.glFramebufferTexture2D(36160, 36064, 3553, i, 0);
        GLES20.glBindFramebuffer(36160, 0);
        GLES20.glActiveTexture(33984);
    }

    CastGpuView(Context context, int i, int i2, Listener listener) {
        super(context);
        this.quad = ByteBuffer.allocateDirect(32).order(ByteOrder.nativeOrder()).asFloatBuffer().put(new float[]{-1.0f, -1.0f, 1.0f, -1.0f, -1.0f, 1.0f, 1.0f, 1.0f});
        this.geometry = new float[]{0.0f, 0.0f, 1.0f, 1.0f, 0.0f, 0.0f, 1.0f, 1.0f, 0.0f, 0.0f};
        this.paletteTextures = new int[3];
        this.probe = ByteBuffer.allocateDirect(256);
        this.previousProbe = new byte[256];
        this.markPixels = ByteBuffer.allocateDirect(30720);
        this.transform = new float[16];
        this.redraw = new Runnable() { // from class: com.veil.rear.CastGpuView$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                CastGpuView.this.requestRender();
            }
        };
        this.sourceWidth = i;
        this.sourceHeight = i2;
        this.listener = listener;
        setEGLContextClientVersion(2);
        setRenderer(this);
        setRenderMode(0);
    }

    void geometry(float[] fArr) {
        this.geometry = fArr;
        requestRender();
    }

    private static int shader(int i, String str) {
        int glCreateShader = GLES20.glCreateShader(i);
        GLES20.glShaderSource(glCreateShader, str);
        GLES20.glCompileShader(glCreateShader);
        int[] iArr = new int[1];
        GLES20.glGetShaderiv(glCreateShader, 35713, iArr, 0);
        if (iArr[0] == 0) {
            throw new IllegalStateException(GLES20.glGetShaderInfoLog(glCreateShader));
        }
        return glCreateShader;
    }

    @Override // android.opengl.GLSurfaceView.Renderer
    public void onSurfaceCreated(GL10 gl10, EGLConfig eGLConfig) {
        this.surfaceActive = true;
        int[] iArr = new int[1];
        GLES20.glGenTextures(1, iArr, 0);
        this.textureId = iArr[0];
        GLES20.glBindTexture(36197, this.textureId);
        GLES20.glTexParameteri(36197, 10241, 9729);
        GLES20.glTexParameteri(36197, 10240, 9729);
        GLES20.glTexParameteri(36197, 10242, 33071);
        GLES20.glTexParameteri(36197, 10243, 33071);
        this.program = GLES20.glCreateProgram();
        GLES20.glAttachShader(this.program, shader(35633, "attribute vec2 pos; varying vec2 point; void main(){gl_Position=vec4(pos,0.,1.);point=vec2((pos.x+1.)*.5,(1.-pos.y)*.5);}"));
        GLES20.glAttachShader(this.program, shader(35632, "#extension GL_OES_EGL_image_external : require\nprecision highp float;\nuniform samplerExternalOES image; uniform sampler2D palette; uniform mat4 transform; uniform vec2 size;uniform vec4 frame,clip; varying vec2 point;uniform vec2 cut;vec3 raw(vec2 uv){return texture2D(image,(transform*vec4(uv.x,1.-uv.y,0.,1.)).xy).rgb;}vec3 readAt(vec2 uv){if(cut.y<=0.)return raw(uv);return mix(raw(uv),raw(vec2(uv.x,uv.y+cut.y)),smoothstep(cut.x-.004,cut.x+.004,uv.y));}void main(){vec2 p=point*size; vec2 uv=(p-frame.xy)/frame.zw;float edge=max(frame.x,clip.x);if(p.y<max(frame.y,clip.y)||p.y>=min(frame.y+frame.w*(1.-cut.y),clip.w)||p.x>=min(frame.x+frame.z,clip.z)){gl_FragColor=vec4(vec3(0.),1.);return;}if(p.x>=edge){gl_FragColor=vec4(readAt(uv),1.);return;}float u=(edge-frame.x+.5)/frame.z;float distance=edge-p.x;float blend=smoothstep(0.,min(85.,max(edge,1.)),distance);vec3 edgeColor=readAt(vec2(u,uv.y));vec3 ambient=texture2D(palette,vec2(.5,1.-point.y)).rgb;gl_FragColor=vec4(mix(edgeColor,ambient,blend),1.);}"));
        GLES20.glLinkProgram(this.program);
        int[] iArr2 = new int[1];
        GLES20.glGetProgramiv(this.program, 35714, iArr2, 0);
        if (iArr2[0] == 0) {
            throw new IllegalStateException(GLES20.glGetProgramInfoLog(this.program));
        }
        initPalette();
        initMark();
        releaseInput();
        this.texture = new SurfaceTexture(this.textureId);
        this.texture.setDefaultBufferSize(this.sourceWidth, this.sourceHeight);
        this.texture.setOnFrameAvailableListener(new SurfaceTexture.OnFrameAvailableListener() { // from class: com.veil.rear.CastGpuView$$ExternalSyntheticLambda8
            @Override // android.graphics.SurfaceTexture.OnFrameAvailableListener
            public final void onFrameAvailable(SurfaceTexture surfaceTexture) {
                CastGpuView.this.m17lambda$onSurfaceCreated$7$comveilrearCastGpuView(surfaceTexture);
            }
        });
        this.producer = new Surface(this.texture);
        final Surface surface = this.producer;
        post(new Runnable() { // from class: com.veil.rear.CastGpuView$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                CastGpuView.this.m18lambda$onSurfaceCreated$8$comveilrearCastGpuView(surface);
            }
        });
    }

    /* renamed from: lambda$onSurfaceCreated$7$com-veil-rear-CastGpuView, reason: not valid java name */
    /* synthetic */ void m17lambda$onSurfaceCreated$7$comveilrearCastGpuView(final SurfaceTexture surfaceTexture) {
        if (this.surfaceActive) {
            queueEvent(new Runnable() { // from class: com.veil.rear.CastGpuView$$ExternalSyntheticLambda10
                @Override // java.lang.Runnable
                public final void run() {
                    CastGpuView.this.m16lambda$onSurfaceCreated$6$comveilrearCastGpuView(surfaceTexture);
                }
            });
            if (this.surfaceActive) {
                requestRender();
            }
        }
    }

    /* renamed from: lambda$onSurfaceCreated$6$com-veil-rear-CastGpuView, reason: not valid java name */
    /* synthetic */ void m16lambda$onSurfaceCreated$6$comveilrearCastGpuView(SurfaceTexture surfaceTexture) {
        take(surfaceTexture, false);
    }

    /* renamed from: lambda$onSurfaceCreated$8$com-veil-rear-CastGpuView, reason: not valid java name */
    /* synthetic */ void m18lambda$onSurfaceCreated$8$comveilrearCastGpuView(Surface surface) {
        this.listener.ready(surface);
    }

    private void initPalette() {
        this.paletteReady = false;
        this.paletteIndex = 0;
        this.paletteProgram = GLES20.glCreateProgram();
        GLES20.glAttachShader(this.paletteProgram, shader(35633, "attribute vec2 pos; varying float row; void main(){gl_Position=vec4(pos,0.,1.);row=(1.-pos.y)*.5;}"));
        GLES20.glAttachShader(this.paletteProgram, shader(35632, "#extension GL_OES_EGL_image_external : require\nprecision highp float;\nvarying float row; uniform samplerExternalOES image; uniform sampler2D previous;uniform mat4 transform; uniform vec4 source; uniform float blend; uniform vec2 cut;vec3 at(float y){y=clamp(y,0.,1.-cut.y);y+=step(cut.x,y)*cut.y;return texture2D(image,(transform*vec4(source.x,1.-clamp(y,0.,1.),0.,1.)).xy).rgb;}void main(){vec3 base=vec3(0.),ambient=vec3(0.);for(int i=0;i<12;i++)base+=at((float(i)+.5)/12.);float y=(row*source.y-source.z)/source.w;for(int j=-4;j<=4;j++)ambient+=at(y+float(j)*.033);vec3 next=mix(base/12.,ambient/9.,.28);vec3 old=texture2D(previous,vec2(.5,1.-row)).rgb;gl_FragColor=vec4(mix(old,next,blend),1.);}"));
        GLES20.glLinkProgram(this.paletteProgram);
        int[] iArr = new int[1];
        GLES20.glGetProgramiv(this.paletteProgram, 35714, iArr, 0);
        if (iArr[0] != 0) {
            GLES20.glGenTextures(this.paletteTextures.length, this.paletteTextures, 0);
            for (int i : this.paletteTextures) {
                GLES20.glBindTexture(3553, i);
                GLES20.glTexImage2D(3553, 0, 6408, 1, 64, 0, 6408, 5121, null);
                GLES20.glTexParameteri(3553, 10241, 9729);
                GLES20.glTexParameteri(3553, 10240, 9729);
                GLES20.glTexParameteri(3553, 10242, 33071);
                GLES20.glTexParameteri(3553, 10243, 33071);
            }
            GLES20.glGenFramebuffers(1, iArr, 0);
            this.paletteFramebuffer = iArr[0];
            return;
        }
        throw new IllegalStateException(GLES20.glGetProgramInfoLog(this.paletteProgram));
    }

    private void renderPalette(float[] fArr, int i, float f) {
        GLES20.glBindFramebuffer(36160, this.paletteFramebuffer);
        GLES20.glFramebufferTexture2D(36160, 36064, 3553, this.paletteTextures[i], 0);
        GLES20.glViewport(0, 0, 1, 64);
        GLES20.glUseProgram(this.paletteProgram);
        GLES20.glActiveTexture(33984);
        GLES20.glBindTexture(36197, this.textureId);
        GLES20.glActiveTexture(33985);
        GLES20.glBindTexture(3553, this.paletteTextures[this.paletteIndex]);
        GLES20.glUniform1i(GLES20.glGetUniformLocation(this.paletteProgram, "previous"), 1);
        GLES20.glUniform4f(GLES20.glGetUniformLocation(this.paletteProgram, "source"), ((Math.max(fArr[0], fArr[4]) - fArr[0]) + 0.5f) / Math.max(1.0f, fArr[2]), this.outputHeight, fArr[1], Math.max(1.0f, fArr[3]));
        GLES20.glUniform1f(GLES20.glGetUniformLocation(this.paletteProgram, "blend"), f);
        GLES20.glUniform2f(GLES20.glGetUniformLocation(this.paletteProgram, "cut"), fArr[8], fArr[9]);
        GLES20.glUniformMatrix4fv(GLES20.glGetUniformLocation(this.paletteProgram, "transform"), 1, false, this.transform, 0);
        drawQuad(this.paletteProgram);
        GLES20.glBindFramebuffer(36160, 0);
        GLES20.glViewport(0, 0, this.outputWidth, this.outputHeight);
    }

    private void updatePalette(float[] fArr) {
        long uptimeMillis = SystemClock.uptimeMillis();
        long j = this.pageTapAt;
        if (j != this.observedTap) {
            this.observedTap = j;
            this.waitingForPage = this.paletteReady;
            this.stableProbes = 0;
            this.haveProbe = false;
            this.lastProbe = 0L;
        }
        if (this.waitingForPage) {
            if (uptimeMillis - this.lastProbe >= 85) {
                this.lastProbe = uptimeMillis;
                renderPalette(fArr, 2, 1.0f);
                GLES20.glBindFramebuffer(36160, this.paletteFramebuffer);
                this.probe.position(0);
                GLES20.glReadPixels(0, 0, 1, 64, 6408, 5121, this.probe);
                GLES20.glBindFramebuffer(36160, 0);
                int i = 0;
                for (int i2 = 0; i2 < this.previousProbe.length; i2++) {
                    byte b = this.probe.get(i2);
                    if (i2 % 4 != 3) {
                        i += Math.abs((b & 255) - (this.previousProbe[i2] & 255));
                    }
                    this.previousProbe[i2] = b;
                }
                this.stableProbes = (!this.haveProbe || i >= 384) ? 0 : this.stableProbes + 1;
                this.haveProbe = true;
            }
            long j2 = uptimeMillis - j;
            if ((j2 >= 450 && this.stableProbes >= 3) || j2 >= 1600) {
                this.waitingForPage = false;
                this.settleUntil = uptimeMillis + 650;
            } else {
                return;
            }
        }
        int i3 = 1 - this.paletteIndex;
        renderPalette(fArr, i3, this.paletteReady ? 0.11f : 1.0f);
        this.paletteIndex = i3;
        this.paletteReady = true;
    }

    @Override // android.opengl.GLSurfaceView.Renderer
    public void onSurfaceChanged(GL10 gl10, int i, int i2) {
        this.outputWidth = i;
        this.outputHeight = i2;
        GLES20.glViewport(0, 0, i, i2);
    }

    @Override // android.opengl.GLSurfaceView.Renderer
    public void onDrawFrame(GL10 gl10) {
        GLES20.glClear(16384);
        if (this.hasFrame) {
            float[] fArr = this.geometry;
            lookAtScroll();
            updatePalette(fArr);
            GLES20.glUseProgram(this.program);
            GLES20.glActiveTexture(33985);
            GLES20.glBindTexture(3553, this.paletteTextures[this.paletteIndex]);
            GLES20.glUniform1i(GLES20.glGetUniformLocation(this.program, "palette"), 1);
            GLES20.glActiveTexture(33984);
            GLES20.glBindTexture(36197, this.textureId);
            GLES20.glUniform2f(GLES20.glGetUniformLocation(this.program, "size"), this.outputWidth, this.outputHeight);
            GLES20.glUniform4fv(GLES20.glGetUniformLocation(this.program, "frame"), 1, fArr, 0);
            GLES20.glUniform4fv(GLES20.glGetUniformLocation(this.program, "clip"), 1, fArr, 4);
            GLES20.glUniform2f(GLES20.glGetUniformLocation(this.program, "cut"), fArr[8], fArr[9]);
            GLES20.glUniformMatrix4fv(GLES20.glGetUniformLocation(this.program, "transform"), 1, false, this.transform, 0);
            drawQuad(this.program);
            if (this.waitingForPage || SystemClock.uptimeMillis() < this.settleUntil) {
                removeCallbacks(this.redraw);
                postDelayed(this.redraw, this.waitingForPage ? 32L : 16L);
            }
        }
    }

    private void drawQuad(int i) {
        int glGetAttribLocation = GLES20.glGetAttribLocation(i, "pos");
        this.quad.position(0);
        GLES20.glEnableVertexAttribArray(glGetAttribLocation);
        GLES20.glVertexAttribPointer(glGetAttribLocation, 2, 5126, false, 0, (Buffer) this.quad);
        GLES20.glDrawArrays(5, 0, 4);
    }

    private void take(SurfaceTexture surfaceTexture, boolean z) {
        if (!this.surfaceActive || surfaceTexture == null || this.texture != surfaceTexture) {
            return;
        }
        try {
            surfaceTexture.updateTexImage();
            long timestamp = surfaceTexture.getTimestamp();
            if (z && timestamp == this.lastStamp) {
                return;
            }
            if (z) {
                Log.i("LynkCast", "took a picture nobody announced");
            }
            this.lastStamp = timestamp;
            surfaceTexture.getTransformMatrix(this.transform);
            this.hasFrame = true;
            this.frames++;
            this.settleUntil = SystemClock.uptimeMillis() + 450;
        } catch (RuntimeException e) {
            Log.w("LynkCast", "frame update skipped", e);
        }
    }

    void lookForFrame() {
        if (this.surfaceActive) {
            queueEvent(new Runnable() { // from class: com.veil.rear.CastGpuView$$ExternalSyntheticLambda6
                @Override // java.lang.Runnable
                public final void run() {
                    CastGpuView.this.m15lambda$lookForFrame$9$comveilrearCastGpuView();
                }
            });
            requestRender();
        }
    }

    /* renamed from: lambda$lookForFrame$9$com-veil-rear-CastGpuView, reason: not valid java name */
    /* synthetic */ void m15lambda$lookForFrame$9$comveilrearCastGpuView() {
        take(this.texture, true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void releaseInput() {
        this.hasFrame = false;
        if (this.producer != null) {
            final Surface surface = this.producer;
            this.producer = null;
            post(new Runnable() { // from class: com.veil.rear.CastGpuView$$ExternalSyntheticLambda7
                @Override // java.lang.Runnable
                public final void run() {
                    CastGpuView.this.m19lambda$releaseInput$10$comveilrearCastGpuView(surface);
                }
            });
        }
        SurfaceTexture surfaceTexture = this.texture;
        if (surfaceTexture != null) {
            try {
                surfaceTexture.setOnFrameAvailableListener(null);
            } catch (Throwable th) {
            }
            try {
                surfaceTexture.release();
            } catch (Throwable th2) {
            }
            this.texture = null;
        }
    }

    /* renamed from: lambda$releaseInput$10$com-veil-rear-CastGpuView, reason: not valid java name */
    /* synthetic */ void m19lambda$releaseInput$10$comveilrearCastGpuView(Surface surface) {
        this.listener.gone(surface);
        surface.release();
    }

    @Override // android.opengl.GLSurfaceView, android.view.SurfaceView, android.view.View
    protected void onDetachedFromWindow() {
        this.surfaceActive = false;
        queueEvent(new Runnable() { // from class: com.veil.rear.CastGpuView$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                CastGpuView.this.releaseInput();
            }
        });
        super.onDetachedFromWindow();
    }
}
