package com.veil.rear;

import java.util.LinkedHashMap;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* loaded from: classes.dex */
final class CarWidgetReadings {
    private static final Pattern PERCENT = Pattern.compile("([0-9]{1,3}(?:[.,][0-9]+)?)\\s*[%％]");
    private static final Pattern RANGE = Pattern.compile("[0-9]+(?:[.,][0-9]+)?\\s*(?:km|公里|千米|mi|英里)", 2);
    private static final Pattern NUMBER = Pattern.compile("[0-9]+(?:[.,][0-9]+)?");
    private static final String[] RANGES = {"总续航", "纯电续航", "纯电", "燃油续航", "燃油", "副油箱续航"};
    private static final String[][] FACTS = {new String[]{"纯电续航", "battery"}, new String[]{"纯电", "battery"}, new String[]{"电量", "battery"}, new String[]{"燃油续航", "fuel"}, new String[]{"燃油", "fuel"}, new String[]{"油量", "fuel"}, new String[]{"副油箱续航", "fuel"}};
    private static final Pattern TOTAL = Pattern.compile("([0-9]+(?:[.,][0-9]+)?)\\s*(\\S+)");

    interface Fields {
        String text(String str);
    }

    CarWidgetReadings() {
    }

    static String distance(String str, String str2) {
        return RANGE.matcher(str).matches() ? str : (NUMBER.matcher(str).matches() && str2.matches("(?i)km|公里|千米|mi|英里")) ? str + " " + str2 : "";
    }

    static String percent(String str, String str2) {
        if (NUMBER.matcher(str).matches() && (str2.equals("%") || str2.equals("％"))) {
            str = str + str2;
        }
        Matcher matcher = PERCENT.matcher(str);
        return (matcher.matches() && Double.parseDouble(matcher.group(1).replace(',', '.')) <= 100.0d) ? str : "";
    }

    static String[] geely(String str, String str2, String str3) {
        return (str.isEmpty() || ("37%".equals(str2) && "36%".equals(str3))) ? new String[]{"", ""} : new String[]{str2, str3};
    }

    static String format(String[] strArr, Fields fields) {
        String text = fields.text(strArr[5]);
        String text2 = fields.text(strArr[6]);
        String text3 = fields.text(strArr[7]);
        String text4 = fields.text(strArr[9]);
        String text5 = fields.text(strArr[15]);
        String text6 = fields.text(strArr[16]);
        String text7 = fields.text(strArr[17]);
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        add(linkedHashMap, "总续航", distance(text, text2));
        add(linkedHashMap, "纯电续航", distance(text3, text5));
        add(linkedHashMap, "燃油续航", distance(text4, text7));
        add(linkedHashMap, "副油箱续航", distance(fields.text(strArr[11]), ""));
        String percent = percent(fields.text(strArr[8]), text6);
        if (percent.isEmpty()) {
            percent = percent(text3, text5);
        }
        if (percent.isEmpty()) {
            percent = percent(text, text2);
        }
        add(linkedHashMap, "电量", percent);
        String percent2 = percent(fields.text(strArr[10]), text7);
        if (percent2.isEmpty()) {
            percent2 = percent(text4, text7);
        }
        add(linkedHashMap, "油量", percent2);
        add(linkedHashMap, "充电", fields.text(strArr[12]));
        add(linkedHashMap, "状态", fields.text(strArr[13]));
        add(linkedHashMap, "卡片时间", fields.text(strArr[14]));
        return String.join("\n", linkedHashMap.values());
    }

    static String[] gauge(Map<String, String> map) {
        for (String str : RANGES) {
            if (!map.getOrDefault(str, "").isEmpty()) {
                return null;
            }
        }
        String[] strArr = {"电量", "油量"};
        for (int i = 0; i < 2; i++) {
            String str2 = strArr[i];
            String percent = percent(map.getOrDefault(str2, ""), "");
            if (!percent.isEmpty()) {
                return new String[]{percent.replaceAll("[^0-9.,]", "").replace(',', '.'), str2};
            }
        }
        return null;
    }

    static Map<String, String> values(String str) {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (String str2 : str.split("\n")) {
            int indexOf = str2.indexOf(65306);
            if (indexOf > 0) {
                linkedHashMap.put(str2.substring(0, indexOf), str2.substring(indexOf + 1).trim());
            }
        }
        return linkedHashMap;
    }

    static JSONObject page(String str) throws JSONException {
        Map<String, String> values = values(str);
        String[] gauge = gauge(values);
        JSONArray jSONArray = new JSONArray();
        for (String[] strArr : FACTS) {
            if (values.containsKey(strArr[0]) && (gauge == null || !gauge[1].equals(strArr[0]))) {
                jSONArray.put(new JSONObject().put("name", strArr[0]).put("text", values.get(strArr[0])).put("icon", strArr[1]));
            }
        }
        Matcher matcher = TOTAL.matcher(values.getOrDefault("总续航", ""));
        boolean matches = matcher.matches();
        if (!matches && gauge == null && jSONArray.length() == 0) {
            return null;
        }
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("range", matches ? matcher.group(1) : gauge != null ? gauge[0] : "");
        jSONObject.put("unit", matches ? matcher.group(2).replaceFirst("(?i)^km$", "km") : gauge != null ? "% " + gauge[1] : "");
        if (gauge != null) {
            jSONObject.put("gauge", Double.parseDouble(gauge[0]));
        }
        String orDefault = values.getOrDefault("卡片时间", "");
        jSONObject.put("readings", jSONArray);
        if (!orDefault.isEmpty() && !orDefault.contains("更新")) {
            orDefault = "更新于 " + orDefault;
        }
        jSONObject.put("updated", orDefault);
        return jSONObject;
    }

    private static void add(Map<String, String> map, String str, String str2) {
        if (!str2.isEmpty() && !str2.matches("[-—–]+") && str2.length() <= 48) {
            map.put(str, str + "：" + str2);
        }
    }
}
