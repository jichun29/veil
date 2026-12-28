.class final Lcom/veil/rear/RearPicture;
.super Ljava/lang/Object;
.source "RearPicture.java"


# static fields
.field static final PIC:Ljava/lang/String; = "pic(){ dumpsys SurfaceFlinger --list | awk -v t=\"$task\" \'{s=$0;sub(/^RequestedLayerState[{]/,\"\",s);sub(/[}]$/,\"\",s);if(match(s,/#[0-9]+( [A-Za-z]+=[^ ]*)*$/)){n=substr(s,1,RSTART-1);r=substr(s,RSTART+1);i=r+0;name[i]=n;if(match(r,/parentId=[0-9]+/))up[i]=substr(r,RSTART+9,RLENGTH-9)+0;if(n==\"Task=\" t)me=i}}END{if(me==\"\"||up[me]==\"\"){print \"unknown\";exit}m=name[up[me]]~/^DefaultTaskDisplayArea/?\"still\":\"moving\";for(i=me;i!=\"\"&&k<40;k++){if(name[i]~/^Display [0-9]+ /){split(name[i],a,\" \");print a[2],m;exit}i=up[i]}print \"unknown\"}\'; }; "

.field static final SETTLED:Ljava/lang/String; = "pic(){ dumpsys SurfaceFlinger --list | awk -v t=\"$task\" \'{s=$0;sub(/^RequestedLayerState[{]/,\"\",s);sub(/[}]$/,\"\",s);if(match(s,/#[0-9]+( [A-Za-z]+=[^ ]*)*$/)){n=substr(s,1,RSTART-1);r=substr(s,RSTART+1);i=r+0;name[i]=n;if(match(r,/parentId=[0-9]+/))up[i]=substr(r,RSTART+9,RLENGTH-9)+0;if(n==\"Task=\" t)me=i}}END{if(me==\"\"||up[me]==\"\"){print \"unknown\";exit}m=name[up[me]]~/^DefaultTaskDisplayArea/?\"still\":\"moving\";for(i=me;i!=\"\"&&k<40;k++){if(name[i]~/^Display [0-9]+ /){split(name[i],a,\" \");print a[2],m;exit}i=up[i]}print \"unknown\"}\'; }; settled(){ k=0; ok=0; while [ $k -lt $3 ]; do p=$(pic); case \"$p\" in \"$1 still\") ok=$((ok+1));; unknown) ok=$((ok+1)); sleep 0.15;; *) ok=0;; esac; [ $ok -ge $2 ] && return 0; k=$((k+1)); sleep 0.08; done; return 1; }; "


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static of(I)Ljava/lang/String;
    .locals 6

    .line 23
    const-string v0, "unknown"

    :try_start_0
    new-instance v1, Ljava/lang/ProcessBuilder;

    const-string v2, "sh"

    const-string v3, "-c"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "task="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, "; pic(){ dumpsys SurfaceFlinger --list | awk -v t=\"$task\" \'{s=$0;sub(/^RequestedLayerState[{]/,\"\",s);sub(/[}]$/,\"\",s);if(match(s,/#[0-9]+( [A-Za-z]+=[^ ]*)*$/)){n=substr(s,1,RSTART-1);r=substr(s,RSTART+1);i=r+0;name[i]=n;if(match(r,/parentId=[0-9]+/))up[i]=substr(r,RSTART+9,RLENGTH-9)+0;if(n==\"Task=\" t)me=i}}END{if(me==\"\"||up[me]==\"\"){print \"unknown\";exit}m=name[up[me]]~/^DefaultTaskDisplayArea/?\"still\":\"moving\";for(i=me;i!=\"\"&&k<40;k++){if(name[i]~/^Display [0-9]+ /){split(name[i],a,\" \");print a[2],m;exit}i=up[i]}print \"unknown\"}\'; }; pic"

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {v2, v3, p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-virtual {v1, p0}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p0

    .line 24
    invoke-virtual {p0}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 26
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {p0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 27
    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 28
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 29
    invoke-virtual {p0}, Ljava/lang/Process;->waitFor()I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 30
    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    return-object v0

    .line 26
    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 31
    :catch_0
    move-exception p0

    return-object v0
.end method
