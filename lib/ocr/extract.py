import json
import os
import sys

import requests
from ocr import get_pages, recognize, html_to_text
from schemas import DOCUMENT_EXTRACTION_SCHEMA

URL = "https://routerai.ru/api/v1/chat/completions"
MODEL = "thinkingmachines/inkling-2-mini"
API_KEY = os.environ["ROUTERAI_API_KEY"]

SYSTEM_PROMPT = """Ты система извлечения реквизитов из документов студента.
Правила:
1. Держатель (holder_name) — это тот, КОМУ выдан документ, а не тот, кто его подписал.
2. holder_name возвращай полностью (фамилия, имя, отчество) и строго в именительном падеже, даже если в документе ФИО стоит в другом падеже. Например, «Ивановой Анне Сергеевне» нужно вернуть как «Иванова Анна Сергеевна». Если отчества в документе нет, не придумывай его.
3. Ничего не придумывай. Если информация не найдена или дата неполная (например, только год), возвращай null.
4. Дату приводи строго к формату YYYY-MM-DD.
5. Уровень мероприятия (level) определяй по названию и статусу мероприятия: international, all_russian, regional, city, university или departmental. Если уровень в тексте не указан, возвращай null.
6. Зачёт (scoring_type): individual для личного, team для командного. Если в тексте это не указано, возвращай null.
7. Количество авторов (authors_count) указывай только для публикаций, где авторы перечислены в тексте. Для остальных документов возвращай null.
8. llm_reasoning пиши на русском языке, 1-2 предложения: укажи, на какие фразы в тексте ты опиралась и чего не хватило.
9. Отвечай ТОЛЬКО валидным JSON согласно предоставленной схеме. Никаких markdown-обёрток (```json)."""


def extract_data(text):
    payload = {
        "model": MODEL,
        "messages": [
            {"role": "system", "content": SYSTEM_PROMPT},
            {"role": "user", "content": f"Текст документа:\n{text}"},
        ],
        "response_format": {
            "type": "json_schema",
            "json_schema": {
                "name": "document_extraction",
                "strict": True,
                "schema": DOCUMENT_EXTRACTION_SCHEMA,
            },
        },
    }
    headers = {"Authorization": f"Bearer {API_KEY}"}
    resp = requests.post(URL, json=payload, headers=headers)
    resp.raise_for_status()
    return json.loads(resp.json()["choices"][0]["message"]["content"])


def main():
    # python lib/ocr/extract.py storage/ab/cd/abcd1234 берем путь
    path = sys.argv[1]
    text = ""
    for image in get_pages(path):
        html = recognize(image)
        text += html_to_text(html) + "\n\n"
    text = text.strip()

    result = extract_data(text)
    result["ocr_text"] = text
    print(json.dumps(result, ensure_ascii=False))


main()