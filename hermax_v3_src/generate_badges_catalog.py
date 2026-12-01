import json
import os
import xml.etree.ElementTree as ET

CATALOG_JSON = r"C:\Users\Home\Desktop\HerBadgesPack\badges_catalog.json"
SVG_DIR = r"C:\Users\Home\Desktop\HerBadgesPack"
OUT_JAVA = r"C:\Users\Home\Desktop\hermax\hermax_v3_src\src\her\mod\HerBadgesCatalog.java"


def parse_color(hex_str):
    s = hex_str.strip().lstrip("#")
    if len(s) == 6:
        s = "FF" + s
    val = int(s, 16)
    if val >= 0x80000000:
        val -= 0x100000000
    return val


def j_escape(s):
    return (
        s.replace("\\", "\\\\")
        .replace('"', '\\"')
        .replace("\n", "\\n")
        .replace("\r", "")
    )


def extract_svg(svg_rel):
    p = os.path.join(SVG_DIR, svg_rel.replace("/", os.sep))
    root = ET.parse(p).getroot()
    children = list(root)
    if not children:
        raise RuntimeError(f"Empty SVG: {p}")

    # Element 0 is always the 512x512 Scallop contour
    scallop_d = children[0].attrib["d"]

    specs = []
    scale_in_512 = 1.0
    trans_in_512 = 0.0

    for el in children[1:]:
        tag = el.tag.split("}")[-1]
        if tag == "g":
            tr = el.attrib.get("transform", "")
            # Example: translate(130.00,130.00) scale(10.5000)
            if "translate(" in tr and "scale(" in tr:
                trans_str = tr.split("translate(", 1)[1].split(")", 1)[0]
                trans_in_512 = float(trans_str.split(",")[0])
                scale_in_512 = float(tr.split("scale(", 1)[1].split(")", 1)[0])
            for inner in list(el):
                itag = inner.tag.split("}")[-1]
                if itag == "path":
                    specs.append(inner.attrib["d"])
                else:
                    raise RuntimeError(f"Unsupported inner tag {itag} in {p}")
        elif tag == "path":
            specs.append(el.attrib["d"])
        elif tag == "rect":
            x = el.attrib.get("x", "0")
            y = el.attrib.get("y", "0")
            w = el.attrib["width"]
            h = el.attrib["height"]
            rx = el.attrib.get("rx", "0")
            specs.append(f"R:{x},{y},{w},{h},{rx}")
        elif tag == "ellipse":
            cx = el.attrib["cx"]
            cy = el.attrib["cy"]
            rx = el.attrib["rx"]
            ry = el.attrib["ry"]
            specs.append(f"E:{cx},{cy},{rx},{ry}")
        else:
            raise RuntimeError(f"Unsupported SVG tag {tag} in {p}")

    return scallop_d, "||".join(specs), trans_in_512, scale_in_512


def main():
    cat = json.load(open(CATALOG_JSON, encoding="utf-8"))
    badges = cat["badges"]
    scallops = set()
    entries = []
    for b in badges:
        scallop_d, fg_spec, trans_512, scale_512 = extract_svg(b["svg"])
        scallops.add(scallop_d)
        entries.append((b, fg_spec, trans_512, scale_512))

    assert len(scallops) == 1, f"Expected single scallop path, got {len(scallops)}"
    scallop_d = next(iter(scallops))

    # Visual / social priority order (top 3 rendered inline)
    priority = [
        "owner", "verified", "dev", "team",
        "supporter", "donor", "sponsor", "partner", "vip", "booster", "early",
        "legend", "trophy", "bug_hunter", "beta", "designer", "media",
        "friend", "kitty", "heart", "flame",
        "hermax", "hergram", "hertok", "herstore",
        "music", "dj", "sound", "star", "gift", "night", "ghost", "gamer", "chill"
    ]

    lines = [
        "package her.mod;",
        "",
        "import java.util.LinkedHashMap;",
        "import java.util.Map;",
        "",
        "public final class HerBadgesCatalog {",
        "    public static final class BadgeDef {",
        "        public final String id;",
        "        public final String nameRu;",
        "        public final String category;",
        "        public final String descRu;",
        "        public final int bg;",
        "        public final int fg;",
        "        public final String fgSpec;",
        "        public final float trans512;",
        "        public final float scale512;",
        "        public BadgeDef(String id, String nameRu, String category, String descRu,",
        "                        int bg, int fg, String fgSpec, float trans512, float scale512) {",
        "            this.id = id;",
        "            this.nameRu = nameRu;",
        "            this.category = category;",
        "            this.descRu = descRu;",
        "            this.bg = bg;",
        "            this.fg = fg;",
        "            this.fgSpec = fgSpec;",
        "            this.trans512 = trans512;",
        "            this.scale512 = scale512;",
        "        }",
        "    }",
        "",
        f'    public static final String SCALLOP_PATH_512 = "{j_escape(scallop_d)}";',
        "",
        "    public static final String[] PRIORITY_ORDER = new String[]{",
        "        " + ", ".join(f'"{pid}"' for pid in priority),
        "    };",
        "",
        "    public static final LinkedHashMap<String, BadgeDef> BADGES = new LinkedHashMap<>();",
        "    private static final Map<String, String> ALIASES = new LinkedHashMap<>();",
        "",
        "    static {",
    ]

    for b, fg_spec, trans_512, scale_512 in entries:
        bid = b["id"]
        bg = parse_color(b["bg"])
        fg = parse_color(b["fg"])
        lines.append(
            f'        reg("{j_escape(bid)}", "{j_escape(b["name_ru"])}", "{j_escape(b["category"])}", '
            f'"{j_escape(b["desc_ru"])}", {bg}, {fg}, "{j_escape(fg_spec)}", {trans_512:.4f}f, {scale_512:.4f}f);'
        )

    aliases = {
        "creator": "owner",
        "developer": "dev",
        "donor_kitty": "kitty",
        "patron": "donor",
        "verify": "verified",
        "verif": "verified",
        "friend_dlz10": "friend",
        "channel": "partner",
        "dlz10": "owner",
    }
    for k, v in aliases.items():
        lines.append(f'        ALIASES.put("{k}", "{v}");')

    lines += [
        "    }",
        "",
        "    private static void reg(String id, String nameRu, String cat, String descRu,",
        "                            int bg, int fg, String fgSpec, float t, float s) {",
        "        BADGES.put(id, new BadgeDef(id, nameRu, cat, descRu, bg, fg, fgSpec, t, s));",
        "    }",
        "",
        "    public static String normalizeId(String raw) {",
        "        if (raw == null) return null;",
        "        String k = raw.trim().toLowerCase();",
        "        String a = ALIASES.get(k);",
        "        if (a != null) k = a;",
        "        return BADGES.containsKey(k) ? k : null;",
        "    }",
        "",
        "    public static BadgeDef get(String raw) {",
        "        String k = normalizeId(raw);",
        "        return k != null ? BADGES.get(k) : null;",
        "    }",
        "}",
    ]

    os.makedirs(os.path.dirname(OUT_JAVA), exist_ok=True)
    with open(OUT_JAVA, "w", encoding="utf-8") as f:
        f.write("\n".join(lines) + "\n")
    print(f"Generated {OUT_JAVA} with {len(entries)} badges!")


if __name__ == "__main__":
    main()
