package her.mod;

import android.graphics.Matrix;
import android.graphics.Path;
import android.graphics.RectF;

public final class HerSvgPath {

    private HerSvgPath() {}

    public static Path buildPath(String spec, float dstW, float dstH, float translateIn512, float scaleIn512) {
        Path p = new Path();
        if (spec == null || spec.isEmpty()) return p;
        String[] layers = spec.split("\\|\\|");
        float sx = dstW / 512.0f;
        float sy = dstH / 512.0f;
        for (String layer : layers) {
            String s = layer.trim();
            if (s.isEmpty()) continue;
            if (s.startsWith("R:")) {
                String[] parts = s.substring(2).split(",");
                if (parts.length >= 5) {
                    float x = Float.parseFloat(parts[0]) * sx;
                    float y = Float.parseFloat(parts[1]) * sy;
                    float w = Float.parseFloat(parts[2]) * sx;
                    float h = Float.parseFloat(parts[3]) * sy;
                    float rx = Float.parseFloat(parts[4]) * Math.min(sx, sy);
                    p.addRoundRect(new RectF(x, y, x + w, y + h), rx, rx, Path.Direction.CW);
                }
            } else if (s.startsWith("E:")) {
                String[] parts = s.substring(2).split(",");
                if (parts.length >= 4) {
                    float cx = Float.parseFloat(parts[0]) * sx;
                    float cy = Float.parseFloat(parts[1]) * sy;
                    float rx = Float.parseFloat(parts[2]) * sx;
                    float ry = Float.parseFloat(parts[3]) * sy;
                    p.addOval(new RectF(cx - rx, cy - ry, cx + rx, cy + ry), Path.Direction.CW);
                }
            } else {
                Path sub = new Path();
                parseSvgPathData(s, sub);
                Matrix m = new Matrix();
                if (scaleIn512 != 1.0f || translateIn512 != 0.0f) {
                    m.postScale(scaleIn512, scaleIn512);
                    m.postTranslate(translateIn512, translateIn512);
                }
                m.postScale(sx, sy);
                sub.transform(m);
                p.addPath(sub);
            }
        }
        p.setFillType(Path.FillType.EVEN_ODD);
        return p;
    }

    public static void parseSvgPathData(String d, Path path) {
        int len = d.length();
        int[] idx = new int[]{0};
        float curX = 0f, curY = 0f;
        float startX = 0f, startY = 0f;
        float lastCtrlX = 0f, lastCtrlY = 0f;
        char cmd = 0;
        char prevCmd = 0;

        while (idx[0] < len) {
            skipWsAndCommas(d, idx);
            if (idx[0] >= len) break;
            char c = d.charAt(idx[0]);
            if (isCmdChar(c)) {
                cmd = c;
                idx[0]++;
            } else if (cmd == 0) {
                idx[0]++;
                continue;
            }

            switch (cmd) {
                case 'Z':
                case 'z':
                    path.close();
                    curX = startX;
                    curY = startY;
                    prevCmd = cmd;
                    cmd = 0;
                    break;
                case 'M':
                case 'm': {
                    float x = nextFloat(d, idx);
                    float y = nextFloat(d, idx);
                    if (cmd == 'm') {
                        x += curX;
                        y += curY;
                    }
                    path.moveTo(x, y);
                    curX = x;
                    curY = y;
                    startX = x;
                    startY = y;
                    prevCmd = cmd;
                    cmd = (cmd == 'm') ? 'l' : 'L';
                    break;
                }
                case 'L':
                case 'l': {
                    float x = nextFloat(d, idx);
                    float y = nextFloat(d, idx);
                    if (cmd == 'l') {
                        x += curX;
                        y += curY;
                    }
                    path.lineTo(x, y);
                    curX = x;
                    curY = y;
                    prevCmd = cmd;
                    break;
                }
                case 'H':
                case 'h': {
                    float x = nextFloat(d, idx);
                    if (cmd == 'h') x += curX;
                    path.lineTo(x, curY);
                    curX = x;
                    prevCmd = cmd;
                    break;
                }
                case 'V':
                case 'v': {
                    float y = nextFloat(d, idx);
                    if (cmd == 'v') y += curY;
                    path.lineTo(curX, y);
                    curY = y;
                    prevCmd = cmd;
                    break;
                }
                case 'C':
                case 'c': {
                    float x1 = nextFloat(d, idx), y1 = nextFloat(d, idx);
                    float x2 = nextFloat(d, idx), y2 = nextFloat(d, idx);
                    float x = nextFloat(d, idx), y = nextFloat(d, idx);
                    if (cmd == 'c') {
                        x1 += curX; y1 += curY;
                        x2 += curX; y2 += curY;
                        x += curX; y += curY;
                    }
                    path.cubicTo(x1, y1, x2, y2, x, y);
                    lastCtrlX = x2;
                    lastCtrlY = y2;
                    curX = x;
                    curY = y;
                    prevCmd = cmd;
                    break;
                }
                case 'S':
                case 's': {
                    float x1 = curX, y1 = curY;
                    if (prevCmd == 'C' || prevCmd == 'c' || prevCmd == 'S' || prevCmd == 's') {
                        x1 = 2f * curX - lastCtrlX;
                        y1 = 2f * curY - lastCtrlY;
                    }
                    float x2 = nextFloat(d, idx), y2 = nextFloat(d, idx);
                    float x = nextFloat(d, idx), y = nextFloat(d, idx);
                    if (cmd == 's') {
                        x2 += curX; y2 += curY;
                        x += curX; y += curY;
                    }
                    path.cubicTo(x1, y1, x2, y2, x, y);
                    lastCtrlX = x2;
                    lastCtrlY = y2;
                    curX = x;
                    curY = y;
                    prevCmd = cmd;
                    break;
                }
                case 'Q':
                case 'q': {
                    float x1 = nextFloat(d, idx), y1 = nextFloat(d, idx);
                    float x = nextFloat(d, idx), y = nextFloat(d, idx);
                    if (cmd == 'q') {
                        x1 += curX; y1 += curY;
                        x += curX; y += curY;
                    }
                    path.quadTo(x1, y1, x, y);
                    lastCtrlX = x1;
                    lastCtrlY = y1;
                    curX = x;
                    curY = y;
                    prevCmd = cmd;
                    break;
                }
                case 'T':
                case 't': {
                    float x1 = curX, y1 = curY;
                    if (prevCmd == 'Q' || prevCmd == 'q' || prevCmd == 'T' || prevCmd == 't') {
                        x1 = 2f * curX - lastCtrlX;
                        y1 = 2f * curY - lastCtrlY;
                    }
                    float x = nextFloat(d, idx), y = nextFloat(d, idx);
                    if (cmd == 't') {
                        x += curX; y += curY;
                    }
                    path.quadTo(x1, y1, x, y);
                    lastCtrlX = x1;
                    lastCtrlY = y1;
                    curX = x;
                    curY = y;
                    prevCmd = cmd;
                    break;
                }
                case 'A':
                case 'a': {
                    float rx = nextFloat(d, idx), ry = nextFloat(d, idx);
                    float xRot = nextFloat(d, idx);
                    boolean largeArc = nextFlag(d, idx);
                    boolean sweep = nextFlag(d, idx);
                    float x = nextFloat(d, idx), y = nextFloat(d, idx);
                    if (cmd == 'a') {
                        x += curX;
                        y += curY;
                    }
                    arcToBezier(path, curX, curY, x, y, rx, ry, xRot, largeArc, sweep);
                    curX = x;
                    curY = y;
                    lastCtrlX = x;
                    lastCtrlY = y;
                    prevCmd = cmd;
                    break;
                }
                default:
                    idx[0]++;
                    break;
            }
        }
    }

    private static boolean isCmdChar(char c) {
        return (c >= 'A' && c <= 'Z') || (c >= 'a' && c <= 'z');
    }

    private static void skipWsAndCommas(String d, int[] idx) {
        int n = d.length();
        while (idx[0] < n) {
            char c = d.charAt(idx[0]);
            if (c == ' ' || c == '\t' || c == '\r' || c == '\n' || c == ',') {
                idx[0]++;
            } else {
                break;
            }
        }
    }

    private static boolean nextFlag(String d, int[] idx) {
        skipWsAndCommas(d, idx);
        if (idx[0] >= d.length()) return false;
        char c = d.charAt(idx[0]++);
        return c == '1';
    }

    private static float nextFloat(String d, int[] idx) {
        skipWsAndCommas(d, idx);
        int n = d.length();
        if (idx[0] >= n) return 0f;
        int start = idx[0];
        boolean seenDot = false;
        boolean seenExp = false;
        if (d.charAt(idx[0]) == '-' || d.charAt(idx[0]) == '+') {
            idx[0]++;
        }
        while (idx[0] < n) {
            char c = d.charAt(idx[0]);
            if (c >= '0' && c <= '9') {
                idx[0]++;
            } else if (c == '.' && !seenDot && !seenExp) {
                seenDot = true;
                idx[0]++;
            } else if ((c == 'e' || c == 'E') && !seenExp) {
                seenExp = true;
                idx[0]++;
                if (idx[0] < n && (d.charAt(idx[0]) == '-' || d.charAt(idx[0]) == '+')) {
                    idx[0]++;
                }
            } else {
                break;
            }
        }
        if (idx[0] == start) return 0f;
        try {
            return Float.parseFloat(d.substring(start, idx[0]));
        } catch (Throwable t) {
            return 0f;
        }
    }

    private static void arcToBezier(Path p, double x0, double y0, double x1, double y1,
                                    double a, double b, double thetaDeg,
                                    boolean largeArc, boolean sweep) {
        if (x0 == x1 && y0 == y1) return;
        if (a == 0 || b == 0) {
            p.lineTo((float) x1, (float) y1);
            return;
        }
        a = Math.abs(a);
        b = Math.abs(b);
        double theta = Math.toRadians(thetaDeg % 360.0);
        double cosT = Math.cos(theta);
        double sinT = Math.sin(theta);
        double dx2 = (x0 - x1) / 2.0;
        double dy2 = (y0 - y1) / 2.0;
        double x1p = cosT * dx2 + sinT * dy2;
        double y1p = -sinT * dx2 + cosT * dy2;

        double rxSq = a * a;
        double rySq = b * b;
        double x1pSq = x1p * x1p;
        double y1pSq = y1p * y1p;
        double radCheck = x1pSq / rxSq + y1pSq / rySq;
        if (radCheck > 1.0) {
            double s = Math.sqrt(radCheck);
            a *= s;
            b *= s;
            rxSq = a * a;
            rySq = b * b;
        }

        double sign = (largeArc == sweep) ? -1.0 : 1.0;
        double sq = ((rxSq * rySq) - (rxSq * y1pSq) - (rySq * x1pSq))
                / ((rxSq * y1pSq) + (rySq * x1pSq));
        sq = (sq < 0) ? 0 : sq;
        double coef = sign * Math.sqrt(sq);
        double cxp = coef * ((a * y1p) / b);
        double cyp = coef * (-(b * x1p) / a);

        double cx = (x0 + x1) / 2.0 + cosT * cxp - sinT * cyp;
        double cy = (y0 + y1) / 2.0 + sinT * cxp + cosT * cyp;

        double ux = (x1p - cxp) / a;
        double uy = (y1p - cyp) / b;
        double vx = (-x1p - cxp) / a;
        double vy = (-y1p - cyp) / b;

        double n = Math.sqrt(ux * ux + uy * uy);
        double startAngle = Math.acos(Math.max(-1.0, Math.min(1.0, ux / (n == 0 ? 1 : n))));
        if (uy < 0) startAngle = -startAngle;

        double num = ux * vx + uy * vy;
        double den = Math.sqrt((ux * ux + uy * uy) * (vx * vx + vy * vy));
        double dAngle = Math.acos(Math.max(-1.0, Math.min(1.0, num / (den == 0 ? 1 : den))));
        if (ux * vy - uy * vx < 0) dAngle = -dAngle;
        if (!sweep && dAngle > 0) dAngle -= 2.0 * Math.PI;
        if (sweep && dAngle < 0) dAngle += 2.0 * Math.PI;

        int segs = (int) Math.ceil(Math.abs(dAngle) / (Math.PI / 2.0));
        if (segs < 1) segs = 1;
        double delta = dAngle / segs;
        double t = (8.0 / 3.0) * Math.sin(delta / 4.0) * Math.sin(delta / 4.0) / Math.sin(delta / 2.0);
        if (Math.abs(Math.sin(delta / 2.0)) < 1e-6) t = 0;

        double curAng = startAngle;
        for (int i = 0; i < segs; i++) {
            double cos1 = Math.cos(curAng), sin1 = Math.sin(curAng);
            double nextAng = curAng + delta;
            double cos2 = Math.cos(nextAng), sin2 = Math.sin(nextAng);

            double ep1x = cos1 - t * sin1;
            double ep1y = sin1 + t * cos1;
            double ep2x = cos2 + t * sin2;
            double ep2y = sin2 - t * cos2;

            double c1x = cx + cosT * (a * ep1x) - sinT * (b * ep1y);
            double c1y = cy + sinT * (a * ep1x) + cosT * (b * ep1y);
            double c2x = cx + cosT * (a * ep2x) - sinT * (b * ep2y);
            double c2y = cy + sinT * (a * ep2x) + cosT * (b * ep2y);
            double ex = cx + cosT * (a * cos2) - sinT * (b * sin2);
            double ey = cy + sinT * (a * cos2) + cosT * (b * sin2);

            p.cubicTo((float) c1x, (float) c1y, (float) c2x, (float) c2y, (float) ex, (float) ey);
            curAng = nextAng;
        }
    }
}
