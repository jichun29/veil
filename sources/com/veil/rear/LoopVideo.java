package com.veil.rear;

import android.content.Context;
import android.content.res.AssetFileDescriptor;
import android.graphics.SurfaceTexture;
import android.media.MediaPlayer;
import android.view.Surface;
import android.view.TextureView;
import java.io.IOException;

/* loaded from: classes.dex */
final class LoopVideo extends TextureView implements TextureView.SurfaceTextureListener {
    private final String asset;
    private MediaPlayer player;
    private boolean ready;
    private Surface surface;

    LoopVideo(Context context, String str) {
        super(context);
        this.asset = str;
        setOpaque(false);
        setSurfaceTextureListener(this);
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureAvailable(SurfaceTexture surfaceTexture, int i, int i2) {
        close();
        this.surface = new Surface(surfaceTexture);
        MediaPlayer mediaPlayer = new MediaPlayer();
        this.player = mediaPlayer;
        try {
            AssetFileDescriptor openFd = getContext().getAssets().openFd(this.asset);
            try {
                mediaPlayer.setDataSource(openFd);
                mediaPlayer.setSurface(this.surface);
                mediaPlayer.setLooping(true);
                mediaPlayer.setOnPreparedListener(new MediaPlayer.OnPreparedListener() { // from class: com.veil.rear.LoopVideo$$ExternalSyntheticLambda0
                    @Override // android.media.MediaPlayer.OnPreparedListener
                    public final void onPrepared(MediaPlayer mediaPlayer2) {
                        LoopVideo.this.m91lambda$onSurfaceTextureAvailable$0$comveilrearLoopVideo(mediaPlayer2);
                    }
                });
                mediaPlayer.setOnErrorListener(new MediaPlayer.OnErrorListener() { // from class: com.veil.rear.LoopVideo$$ExternalSyntheticLambda1
                    @Override // android.media.MediaPlayer.OnErrorListener
                    public final boolean onError(MediaPlayer mediaPlayer2, int i3, int i4) {
                        return LoopVideo.this.m92lambda$onSurfaceTextureAvailable$1$comveilrearLoopVideo(mediaPlayer2, i3, i4);
                    }
                });
                mediaPlayer.prepareAsync();
                if (openFd != null) {
                    openFd.close();
                }
            } catch (Throwable th) {
                if (openFd != null) {
                    try {
                        openFd.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (IOException | RuntimeException e) {
            Log.w("LoopVideo", this.asset, e);
            close();
        }
    }

    /* renamed from: lambda$onSurfaceTextureAvailable$0$com-veil-rear-LoopVideo, reason: not valid java name */
    /* synthetic */ void m91lambda$onSurfaceTextureAvailable$0$comveilrearLoopVideo(MediaPlayer mediaPlayer) {
        if (mediaPlayer == this.player) {
            this.ready = true;
            play();
        }
    }

    /* renamed from: lambda$onSurfaceTextureAvailable$1$com-veil-rear-LoopVideo, reason: not valid java name */
    /* synthetic */ boolean m92lambda$onSurfaceTextureAvailable$1$comveilrearLoopVideo(MediaPlayer mediaPlayer, int i, int i2) {
        if (mediaPlayer != this.player) {
            return true;
        }
        close();
        return true;
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureSizeChanged(SurfaceTexture surfaceTexture, int i, int i2) {
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureUpdated(SurfaceTexture surfaceTexture) {
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public boolean onSurfaceTextureDestroyed(SurfaceTexture surfaceTexture) {
        close();
        return true;
    }

    @Override // android.view.View
    public void onVisibilityAggregated(boolean z) {
        super.onVisibilityAggregated(z);
        play();
    }

    private void play() {
        if (this.ready) {
            try {
                if (isShown() && getWindowVisibility() == 0) {
                    this.player.start();
                } else {
                    this.player.pause();
                }
            } catch (IllegalStateException e) {
                close();
            }
        }
    }

    private void close() {
        this.ready = false;
        if (this.player != null) {
            this.player.release();
        }
        if (this.surface != null) {
            this.surface.release();
        }
        this.player = null;
        this.surface = null;
    }
}
