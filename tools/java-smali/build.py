#!/usr/bin/env python3
"""Compile Java UI/support components into smali for the apktool project.

Usage:
  ANDROID_HOME=/path/to/Android \
  APKTOOL_JAR=/path/to/apktool.jar \
  python3 tools/java-smali/build.py

Only the sources under src/com/veil/rear are compiled into dex.
stub/ classes are compile-time API declarations ONLY and must never be
shipped into the APK (d8 --classpath points at stubclasses, never inputs).
"""
import glob
import os
import shlex
import shutil
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(os.path.dirname(HERE))
ANDROID_HOME = os.environ.get('ANDROID_HOME', '')
AJ = os.path.join(ANDROID_HOME, 'platforms', 'android-36', 'android.jar')
D8 = os.path.join(ANDROID_HOME, 'build-tools', '36.0.0', 'd8')
APKTOOL_JAR = os.environ.get('APKTOOL_JAR', '')
WORK = os.environ.get('JAVA_SMALI_WORK', '/tmp/veil-java-smali-build')
PREFIXES = ('HomeTabs', 'VeilConfig', 'VeilUI', 'VeilUpdate',
            'BrandInstall', 'VeilSupport', 'VeilLogProvider', 'LogExport')


def run(cmd):
    r = subprocess.run(cmd, shell=True, capture_output=True, text=True)
    if r.returncode != 0:
        print('FAILED:', cmd, file=sys.stderr)
        print(r.stdout[-3000:], r.stderr[-3000:], file=sys.stderr)
        sys.exit(1)
    return r.stdout


for p in (AJ, D8, APKTOOL_JAR):
    if not os.path.exists(p):
        sys.exit('missing build dependency: ' + p)

shutil.rmtree(WORK, ignore_errors=True)
for sub in ('stubclasses', 'bclasses', 'bdex', 'bsmali'):
    os.makedirs(os.path.join(WORK, sub), exist_ok=True)

stubs = sorted(glob.glob(os.path.join(HERE, 'stub', 'com', 'veil', 'rear', '*.java')))
srcs = sorted(glob.glob(os.path.join(HERE, 'src', 'com', 'veil', 'rear', '*.java')))
run(f'javac -source 11 -target 11 -encoding UTF-8 -sourcepath /nonexistent -cp "{AJ}" -d {WORK}/stubclasses '
    + ' '.join(shlex.quote(x) for x in stubs))
run(f'javac -source 11 -target 11 -encoding UTF-8 -sourcepath /nonexistent -cp "{AJ}:{WORK}/stubclasses" -d {WORK}/bclasses '
    + ' '.join(shlex.quote(x) for x in srcs))

classes = [f for f in sorted(glob.glob(os.path.join(WORK, 'bclasses', 'com', 'veil', 'rear', '*.class')))
           if os.path.basename(f)[:-6].startswith(PREFIXES)]
assert classes, 'no classes to compile'
# IMPORTANT: quote with shlex, else "$Inner" is expanded by the shell.
run(f'"{D8}" --lib "{AJ}" --min-api 31 --classpath {WORK}/stubclasses --output {WORK}/bdex '
    + ' '.join(shlex.quote(x) for x in classes))

# Disasm.java is compiled on demand from apktool.jar's dexlib2/baksmali.
run(f'javac -cp "{APKTOOL_JAR}" -d {WORK} "{HERE}/Disasm.java"')
run(f'java -cp "{APKTOOL_JAR}:{WORK}" Disasm {WORK}/bdex/classes.dex {WORK}/bsmali')

out_dir = os.path.join(WORK, 'bsmali', 'com', 'veil', 'rear')
dest_dir = os.path.join(REPO, 'apktool', 'smali', 'com', 'veil', 'rear')
new_smali = [f for f in os.listdir(out_dir)
             if f.endswith('.smali') and f[:-6].startswith(PREFIXES)]
for f in os.listdir(dest_dir):
    if f.endswith('.smali') and f[:-6].startswith(PREFIXES):
        os.remove(os.path.join(dest_dir, f))
for f in new_smali:
    shutil.copy2(os.path.join(out_dir, f), os.path.join(dest_dir, f))
print('installed', len(new_smali), 'smali files')
