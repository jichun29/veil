package com.veil.rear;

import java.io.BufferedReader;
import java.io.InputStreamReader;

/* loaded from: classes.dex */
final class RearPicture {
    static final String PIC = "pic(){ dumpsys SurfaceFlinger --list | awk -v t=\"$task\" '{s=$0;sub(/^RequestedLayerState[{]/,\"\",s);sub(/[}]$/,\"\",s);if(match(s,/#[0-9]+( [A-Za-z]+=[^ ]*)*$/)){n=substr(s,1,RSTART-1);r=substr(s,RSTART+1);i=r+0;name[i]=n;if(match(r,/parentId=[0-9]+/))up[i]=substr(r,RSTART+9,RLENGTH-9)+0;if(n==\"Task=\" t)me=i}}END{if(me==\"\"||up[me]==\"\"){print \"unknown\";exit}m=name[up[me]]~/^DefaultTaskDisplayArea/?\"still\":\"moving\";for(i=me;i!=\"\"&&k<40;k++){if(name[i]~/^Display [0-9]+ /){split(name[i],a,\" \");print a[2],m;exit}i=up[i]}print \"unknown\"}'; }; ";
    static final String SETTLED = "pic(){ dumpsys SurfaceFlinger --list | awk -v t=\"$task\" '{s=$0;sub(/^RequestedLayerState[{]/,\"\",s);sub(/[}]$/,\"\",s);if(match(s,/#[0-9]+( [A-Za-z]+=[^ ]*)*$/)){n=substr(s,1,RSTART-1);r=substr(s,RSTART+1);i=r+0;name[i]=n;if(match(r,/parentId=[0-9]+/))up[i]=substr(r,RSTART+9,RLENGTH-9)+0;if(n==\"Task=\" t)me=i}}END{if(me==\"\"||up[me]==\"\"){print \"unknown\";exit}m=name[up[me]]~/^DefaultTaskDisplayArea/?\"still\":\"moving\";for(i=me;i!=\"\"&&k<40;k++){if(name[i]~/^Display [0-9]+ /){split(name[i],a,\" \");print a[2],m;exit}i=up[i]}print \"unknown\"}'; }; settled(){ k=0; ok=0; while [ $k -lt $3 ]; do p=$(pic); case \"$p\" in \"$1 still\") ok=$((ok+1));; unknown) ok=$((ok+1)); sleep 0.15;; *) ok=0;; esac; [ $ok -ge $2 ] && return 0; k=$((k+1)); sleep 0.08; done; return 1; }; ";

    private RearPicture() {
    }

    static String of(int i) {
        try {
            Process start = new ProcessBuilder("sh", "-c", "task=" + i + "; pic(){ dumpsys SurfaceFlinger --list | awk -v t=\"$task\" '{s=$0;sub(/^RequestedLayerState[{]/,\"\",s);sub(/[}]$/,\"\",s);if(match(s,/#[0-9]+( [A-Za-z]+=[^ ]*)*$/)){n=substr(s,1,RSTART-1);r=substr(s,RSTART+1);i=r+0;name[i]=n;if(match(r,/parentId=[0-9]+/))up[i]=substr(r,RSTART+9,RLENGTH-9)+0;if(n==\"Task=\" t)me=i}}END{if(me==\"\"||up[me]==\"\"){print \"unknown\";exit}m=name[up[me]]~/^DefaultTaskDisplayArea/?\"still\":\"moving\";for(i=me;i!=\"\"&&k<40;k++){if(name[i]~/^Display [0-9]+ /){split(name[i],a,\" \");print a[2],m;exit}i=up[i]}print \"unknown\"}'; }; pic").redirectErrorStream(true).start();
            start.getOutputStream().close();
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(start.getInputStream()));
            try {
                String readLine = bufferedReader.readLine();
                bufferedReader.close();
                start.waitFor();
                return readLine == null ? "unknown" : readLine;
            } finally {
            }
        } catch (Exception e) {
            return "unknown";
        }
    }
}
