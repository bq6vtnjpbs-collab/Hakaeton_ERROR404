import base64
import sys
import os
import re

import pymupdf
import requests
from bs4 import BeautifulSoup

URL = os.environ["OCR_URL"]
MODEL = "datalab-to/surya-ocr-2.5"
PROMPT = (
    "OCR this image to HTML. Each block is a div with data-label "
    "and data-bbox (x0 y0 x1 y1, normalized 0-1000)."
)


def get_pages(path):
    with pymupdf.open(path) as doc:
        return [page.get_pixmap(dpi=200).tobytes("png") for page in doc]


def recognize(image):
    b64 = base64.b64encode(image).decode()
    payload = {
        "model": MODEL,
        "messages": [{
            "role": "user",
            "content": [
                {"type": "image_url", "image_url": {"url": f"data:image/png;base64,{b64}"}},
                {"type": "text", "text": PROMPT},
            ],
        }],
        "max_tokens": 4096,
        "temperature": 0,
    }
    resp = requests.post(URL, json=payload)
    resp.raise_for_status()
    return resp.json()["choices"][0]["message"]["content"]


def html_to_text(html):
    html = re.sub(r"<\|[^>]*>", "", html)
    soup = BeautifulSoup(html, "html.parser")
    return soup.get_text("\n", strip=True)