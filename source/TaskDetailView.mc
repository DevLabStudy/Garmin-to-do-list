import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Toybox.WatchUi;

// Ekran szczegółów: pełna nazwa zadania, notatka, status
class TaskDetailView extends WatchUi.View {

    private var _task as Dictionary;

    function initialize(task as Dictionary) {
        View.initialize();
        _task = task;
    }

    function onUpdate(dc as Dc) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var settings = System.getDeviceSettings();
        var isSemiOctagon = (System has :SCREEN_SHAPE_SEMI_OCTAGON) &&
            (settings.screenShape == System.SCREEN_SHAPE_SEMI_OCTAGON);
        var isMonochrome = isSemiOctagon || (w <= 176);

        var subX = w;
        var subBottom = 0;
        if (WatchUi has :getSubscreen) {
            var sub = WatchUi.getSubscreen();
            if (sub != null) {
                subX = sub.x;
                subBottom = sub.y + sub.height;
            }
        } else if (isSemiOctagon) {
            subX = (w * 0.58).toNumber();
            subBottom = (h * 0.38).toNumber();
        }

        var cx = (w / 2).toNumber();
        var maxW = (w * 0.66).toNumber();
        var titleCx = cx;
        var titleMaxW = maxW;
        if (subBottom > 0) {
            var leftMargin = (w * 0.06).toNumber();
            var availW = subX - leftMargin - 4;
            if (availW > 0 && availW < maxW) {
                titleMaxW = availW;
                titleCx = leftMargin + (titleMaxW / 2).toNumber();
            }
        }

        var bottom = (h * 0.62).toNumber();
        var y = (subBottom > 0 ? (h * 0.12) : (h * 0.16)).toNumber();

        var id = _task["id"] as String;
        var title = _task["title"] as String;
        var note = (_task["note"] instanceof String) ? (_task["note"] as String) : "";
        var done = TaskList.isDone(id);

        var noteColor = isMonochrome ? Graphics.COLOR_WHITE : Graphics.COLOR_LT_GRAY;
        var statusColor = isMonochrome ? Graphics.COLOR_WHITE : (done ? Graphics.COLOR_GREEN : Graphics.COLOR_ORANGE);
        var hintColor = isMonochrome ? Graphics.COLOR_WHITE : Graphics.COLOR_DK_GRAY;

        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_BLACK);
        dc.clear();

        // Tytuł (do 3 linii)
        var tf = Graphics.FONT_SMALL;
        var th = dc.getFontHeight(tf);
        var tl = wrapText(dc, title, tf, titleMaxW, 3);
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        for (var i = 0; i < tl.size() && i < 3; i++) {
            dc.drawText(titleCx, y, tf, tl[i], Graphics.TEXT_JUSTIFY_CENTER);
            y += th;
        }
        y += th / 3;
        if (subBottom > 0 && y < subBottom + 2) {
            y = subBottom + 2;
        }

        // Notatka (tyle linii, ile się zmieści)
        var nf = Graphics.FONT_XTINY;
        var nh = dc.getFontHeight(nf);
        var noteLines = ((bottom - y) / nh).toNumber();
        var nl = wrapText(dc, note, nf, maxW, noteLines);
        dc.setColor(noteColor, Graphics.COLOR_TRANSPARENT);
        for (var j = 0; j < nl.size(); j++) {
            if (y + nh > bottom) {
                break;
            }
            dc.drawText(cx, y, nf, nl[j], Graphics.TEXT_JUSTIFY_CENTER);
            y += nh;
        }

        // Status
        dc.setColor(statusColor, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx, (h * 0.70).toNumber(), Graphics.FONT_SMALL, TaskList.statusText(done), Graphics.TEXT_JUSTIFY_CENTER);

        // Podpowiedź
        dc.setColor(hintColor, Graphics.COLOR_TRANSPARENT);
        var hint = WatchUi.loadResource(Rez.Strings.HintDelete) as String;
        dc.drawText(cx, (h * 0.84).toNumber(), Graphics.FONT_XTINY,
            fitText(dc, hint, Graphics.FONT_XTINY, (w * 0.9).toNumber()), Graphics.TEXT_JUSTIFY_CENTER);
    }

    // Zawijanie tekstu po słowach
    private function wrapText(dc as Dc, text as String, font as FontDefinition, maxW as Number, maxLines as Number) as Array<String> {
        var lines = [] as Array<String>;
        if (maxW <= 0 || maxLines <= 0) {
            return lines;
        }
        var words = splitWords(text);
        var cur = "";
        var truncated = false;
        for (var i = 0; i < words.size(); i++) {
            var word = words[i];
            if (dc.getTextWidthInPixels(word, font) > maxW) {
                if (cur.length() > 0) {
                    lines.add(cur);
                    cur = "";
                    if (lines.size() >= maxLines) {
                        truncated = true;
                        break;
                    }
                }

                var remaining = word;
                while (remaining.length() > 0 && lines.size() < maxLines) {
                    var chunkLength = fittingPrefixLength(dc, remaining, font, maxW);
                    lines.add(remaining.substring(0, chunkLength) as String);
                    remaining = remaining.substring(chunkLength, null) as String;
                }
                if (remaining.length() > 0 || i < words.size() - 1) {
                    truncated = true;
                    break;
                }
                continue;
            }
            var test = (cur.length() == 0) ? word : (cur + " " + word);
            if (dc.getTextWidthInPixels(test, font) <= maxW) {
                cur = test;
            } else {
                if (cur.length() > 0) {
                    lines.add(cur);
                    if (lines.size() >= maxLines) {
                        truncated = true;
                        break;
                    }
                }
                cur = word;
            }
        }
        if (cur.length() > 0 && lines.size() < maxLines) {
            lines.add(cur);
        } else if (cur.length() > 0) {
            truncated = true;
        }
        if (truncated && lines.size() > 0) {
            var last = lines[lines.size() - 1] as String;
            lines[lines.size() - 1] = fitText(dc, last + "...", font, maxW);
        }
        return lines;
    }

    private function fittingPrefixLength(dc as Dc, text as String, font as FontDefinition, maxW as Number) as Number {
        var length = 0;
        while (length < text.length()) {
            var candidate = text.substring(0, length + 1) as String;
            if (dc.getTextWidthInPixels(candidate, font) > maxW && length > 0) {
                break;
            }
            length++;
        }
        return length > 0 ? length : 1;
    }

    private function fitText(dc as Dc, text as String, font as FontDefinition, maxW as Number) as String {
        if (maxW <= 0 || text.length() == 0) {
            return "";
        }
        if (dc.getTextWidthInPixels(text, font) <= maxW) {
            return text;
        }
        var suffix = "...";
        if (dc.getTextWidthInPixels(suffix, font) > maxW) {
            suffix = "";
        }
        var end = text.length();
        while (end > 0) {
            end--;
            var candidate = text.substring(0, end) + suffix;
            if (dc.getTextWidthInPixels(candidate, font) <= maxW) {
                return candidate;
            }
        }
        return suffix;
    }

    private function splitWords(text as String) as Array<String> {
        var out = [] as Array<String>;
        var len = text.length();
        var start = 0;
        for (var i = 0; i <= len; i++) {
            if (i == len || isWhitespace(text.substring(i, i + 1) as String)) {
                if (i > start) {
                    out.add(text.substring(start, i) as String);
                }
                start = i + 1;
            }
        }
        return out;
    }

    private function isWhitespace(character as String) as Boolean {
        return character.equals(" ") || character.equals("\t") ||
            character.equals("\n") || character.equals("\r");
    }
}
