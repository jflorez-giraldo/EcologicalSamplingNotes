"""Comprueba enlaces internos y descargas en el libro renderizado."""
from html.parser import HTMLParser
from pathlib import Path
from urllib.parse import unquote, urlsplit


class Page(HTMLParser):
    def __init__(self, path):
        super().__init__()
        self.ids = set()
        self.links = set()
        self.feed(path.read_text(encoding="utf-8"))
        self.close()

    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)
        if "id" in attrs:
            self.ids.add(attrs["id"])
        for attr in ("href", "src"):
            if attrs.get(attr):
                self.links.add(attrs[attr])


root = Path("_book").resolve()
pages = {p: Page(p) for p in root.rglob("*.html")}
errors = []
for path, page in pages.items():
    for link in page.links:
        url = urlsplit(link)
        if url.scheme or url.netloc:
            continue
        target = (path.parent / unquote(url.path)).resolve() if url.path else path
        if not target.exists() or (
            target in pages and url.fragment
            and unquote(url.fragment) not in pages[target].ids
        ):
            errors.append(f"{path.name} → {link}")

sources = list(Path("chapters").glob("*.qmd"))
for source in sources:
    page = pages[root / source.with_suffix(".html")]
    for carpeta, ext in (("qmd", "qmd"), ("ipynb", "ipynb"), ("python", "ipynb")):
        asset = Path("notebooks") / carpeta / source.with_suffix("." + ext).name
        if "../" + asset.as_posix() not in page.links:
            errors.append(f"Falta el enlace a {asset}")
        if (root / asset).read_bytes() != asset.read_bytes():
            errors.append(f"Descarga desactualizada en {asset}")
    if "../ecological-sampling.pdf" not in page.links:
        errors.append(f"Falta el PDF en {source}")
if errors:
    raise SystemExit("\n".join(errors))
print(f"{len(pages)} páginas y {len(sources)} juegos de descargas verificados.")
