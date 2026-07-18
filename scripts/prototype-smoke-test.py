#!/usr/bin/env python3
"""Smoke-check static prototype packages without browser automation."""

from html.parser import HTMLParser
from pathlib import Path
from urllib.parse import urlparse


ROOT = Path(__file__).resolve().parents[1]
EXAMPLES = ROOT / "examples"


class RefParser(HTMLParser):
    def __init__(self):
        super().__init__()
        self.refs = []

    def handle_starttag(self, tag, attrs):
        attr_map = dict(attrs)
        for key in ("href", "src"):
            value = attr_map.get(key)
            if value:
                self.refs.append((tag, key, value))


def is_local_ref(ref):
    parsed = urlparse(ref)
    if parsed.scheme in {"http", "https", "mailto", "tel", "javascript"}:
        return False
    return not ref.startswith("#")


def html_text(path):
    return path.read_text(encoding="utf-8")


def validate_refs(html_file, errors):
    parser = RefParser()
    parser.feed(html_text(html_file))
    local_page_links = 0

    for _, _, ref in parser.refs:
        if not is_local_ref(ref):
            continue
        clean_ref = ref.split("#", 1)[0].split("?", 1)[0]
        if not clean_ref:
            continue
        target = (html_file.parent / clean_ref).resolve()
        if not target.exists():
            errors.append(f"{html_file.relative_to(ROOT)}: broken ref {ref}")
        if clean_ref.endswith(".html"):
            local_page_links += 1

    return local_page_links


def require_signal(name, haystack, needles, errors, proto):
    if not any(needle in haystack for needle in needles):
        errors.append(f"{proto.relative_to(ROOT)}: missing {name} signal")


def validate_prototype(proto, errors):
    index = proto / "index.html"
    assets = proto / "assets"
    pages = proto / "pages"

    if not index.exists():
        errors.append(f"{proto.relative_to(ROOT)}: missing index.html")
        return
    if not assets.exists():
        errors.append(f"{proto.relative_to(ROOT)}: missing assets/")
    if not pages.exists():
        errors.append(f"{proto.relative_to(ROOT)}: missing pages/")

    html_files = sorted(proto.rglob("*.html"))
    if len(html_files) < 4:
        errors.append(f"{proto.relative_to(ROOT)}: expected at least 4 HTML files, got {len(html_files)}")

    css_files = sorted(assets.glob("*.css")) if assets.exists() else []
    js_files = sorted(assets.glob("*.js")) if assets.exists() else []
    if not css_files:
        errors.append(f"{proto.relative_to(ROOT)}: missing CSS asset")
    if not js_files:
        errors.append(f"{proto.relative_to(ROOT)}: missing JS asset")

    total_page_links = 0
    combined = []
    for html_file in html_files:
        total_page_links += validate_refs(html_file, errors)
        combined.append(html_text(html_file))
    for asset_file in css_files + js_files:
        combined.append(html_text(asset_file))

    corpus = "\n".join(combined).lower()
    if total_page_links < 3:
        errors.append(f"{proto.relative_to(ROOT)}: expected at least 3 local HTML navigation links")

    require_signal("list/table", corpus, ["<table", "列表", "list"], errors, proto)
    require_signal("filter", corpus, ["filter", "筛选"], errors, proto)
    require_signal("form", corpus, ["<form", "<input", "<select", "<textarea"], errors, proto)
    require_signal("detail/config", corpus, ["详情", "配置", "detail", "config"], errors, proto)
    require_signal("modal/dialog", corpus, ["modal", "<dialog", "data-open-modal"], errors, proto)
    require_signal("empty state", corpus, ["empty", "空状态"], errors, proto)
    require_signal("error/failure state", corpus, ["error", "失败", "异常"], errors, proto)
    require_signal("success feedback", corpus, ["success", "成功", "已保存", "已提交"], errors, proto)


def main():
    errors = []
    prototypes = sorted(EXAMPLES.glob("*/06_原型输出/原型"))
    if len(prototypes) < 2:
        errors.append(f"expected at least 2 example prototypes, got {len(prototypes)}")

    for proto in prototypes:
        validate_prototype(proto, errors)

    if errors:
        raise SystemExit("Prototype smoke test failed:\n" + "\n".join(f"- {error}" for error in errors))

    print(f"PASS: prototype smoke test passed for {len(prototypes)} prototypes")


if __name__ == "__main__":
    main()
