"""Takes the latest version of Margile from PyPI into the formula. Says "changed" when there is a new one."""
import json
import re
import urllib.request
from pathlib import Path

formula = Path(__file__).parent / "Formula" / "margile.rb"
with urllib.request.urlopen("https://pypi.org/pypi/margile/json", timeout=30) as answer:
    files = json.load(answer)["urls"]
source = next(f for f in files if f["packagetype"] == "sdist")
text = formula.read_text()
new = re.sub(r'^  url ".*"$', f'  url "{source["url"]}"', text, count=1, flags=re.M)
new = re.sub(r'^  sha256 ".*"$', f'  sha256 "{source["digests"]["sha256"]}"', new, count=1, flags=re.M)
formula.write_text(new)
print("same" if new == text else "changed")
