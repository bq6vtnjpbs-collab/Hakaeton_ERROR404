DOCUMENT_EXTRACTION_SCHEMA = {
    "type": "object",
    "properties": {
        "document_type": {
            "type": "string",
            "enum": [
                "диплом",
                "грамота",
                "сертификат",
                "благодарность",
                "приказ",
                "патент",
                "справка",
                "другое"
            ],
            "description": "Тип документа. Выбери строго одно значение из списка."
        },
        "holder_name": {
            "type": ["string", "null"],
            "description": "ФИО владельца (тому, кому выдан документ), полностью. Не путать с подписантом."
        },
        "organization": {
            "type": ["string", "null"],
            "description": "Название организации, выдавшей документ."
        },
        "issued_at": {
            "type": ["string", "null"],
            "description": "Дата выдачи документа строго в формате YYYY-MM-DD. Если дата неполная (например, только год) или отсутствует, вернуть null."
        },
        "level": {
            "type": ["string", "null"],
            "enum": [
                "international",
                "all_russian",
                "regional",
                "city",
                "university",
                "departmental"
            ],
            "description": "Уровень мероприятия, по результатам которого выдан документ. Определяй по названию и статусу мероприятия. Если в тексте уровень не указан, вернуть null."
        },
        "scoring_type": {
            "type": ["string", "null"],
            "enum": ["individual", "team"],
            "description": "Личный (individual) или командный (team) зачёт. Если в тексте это не указано, вернуть null."
        },
        "authors_count": {
            "type": ["integer", "null"],
            "description": "Количество авторов публикации. Заполняй только для публикаций, где авторы перечислены в тексте, иначе вернуть null."
        },
        "llm_reasoning": {
            "type": "string",
            "description": "Краткое обоснование на русском языке (1-2 предложения): на какие конкретные фразы в тексте ты опиралась при извлечении реквизитов и чего не хватило для полного заполнения полей. Не оценивай валидность."
        }
    },
    "required": [
        "document_type",
        "holder_name",
        "organization",
        "issued_at",
        "level",
        "scoring_type",
        "authors_count",
        "llm_reasoning"
    ],
    "additionalProperties": False
}