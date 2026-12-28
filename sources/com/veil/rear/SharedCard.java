package com.veil.rear;

import android.appwidget.AppWidgetHostView;
import android.content.Context;
import android.widget.RemoteViews;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes.dex */
final class SharedCard extends AppWidgetHostView {
    private static final List<SharedCard> SHOWN = new ArrayList();
    private static boolean passing;
    boolean filled;
    Runnable onContent;

    SharedCard(Context context) {
        super(context);
    }

    @Override // android.appwidget.AppWidgetHostView
    public void updateAppWidget(RemoteViews remoteViews) {
        super.updateAppWidget(remoteViews);
        if (remoteViews == null) {
            return;
        }
        this.filled = true;
        if (this.onContent != null) {
            this.onContent.run();
        }
        if (passing) {
            return;
        }
        passing = true;
        try {
            Iterator it = new ArrayList(SHOWN).iterator();
            while (it.hasNext()) {
                SharedCard sharedCard = (SharedCard) it.next();
                if (sharedCard != this && sharedCard.getAppWidgetId() == getAppWidgetId()) {
                    sharedCard.updateAppWidget(remoteViews);
                }
            }
        } finally {
            passing = false;
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (!SHOWN.contains(this)) {
            SHOWN.add(this);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        SHOWN.remove(this);
        super.onDetachedFromWindow();
    }
}
