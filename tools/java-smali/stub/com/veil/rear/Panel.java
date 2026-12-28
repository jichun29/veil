package com.veil.rear;
import android.widget.LinearLayout;
import android.widget.ScrollView;
public class Panel extends android.app.Activity {
    public LinearLayout homeBody;
    public ScrollView homeScroll;
    public String pageName;
    public android.content.SharedPreferences prefs;
    public int dp(int v) { return v; }
    public void showPage(String s) {}
    public void updateHome() {}
    public LinearLayout card(LinearLayout parent) { return null; }
    public PresetStore.Preset activePreset() { return null; }
}
