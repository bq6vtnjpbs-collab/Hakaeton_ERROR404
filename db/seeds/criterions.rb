CRITERIONS = [
  # ============================================================
  # 1. УЧЕБНАЯ ДЕЯТЕЛЬНОСТЬ (educational)
  # ============================================================
  {
    activity_area: "educational",
    criterion_number: "1.1",
    name: "Только отличные оценки за две промежуточные аттестации подряд",
    level: nil,
    scoring_type: nil,
    points: 10,
    divide_by_authors: false,
    required_documents: "Документ, подтверждающий достигнутые результаты в учебной деятельности"
  },
  {
    activity_area: "educational",
    criterion_number: "1.2.1",
    name: "Formula Student (FS), Togliatti Racing Team: награда (диплом, благодарность) за проектную деятельность",
    level: nil,
    scoring_type: nil,
    points: 40,
    divide_by_authors: false,
    required_documents: "Копия приказа о составе команды; копия диплома о награждении; копия приказа о направлении на соревнования"
  },
  {
    activity_area: "educational",
    criterion_number: "1.2.1",
    name: "Formula Student (FS): успешное прохождение этапа для участия в соревнованиях",
    level: nil,
    scoring_type: nil,
    points: 10,
    divide_by_authors: false,
    required_documents: "Копия приказа о составе команды; подтверждающие документы прохождения этапа"
  },
  {
    activity_area: "educational",
    criterion_number: "1.2.1",
    name: "Formula Student (FS): успешное участие в соревнованиях, международный уровень",
    level: "international",
    scoring_type: nil,
    points: 15,
    divide_by_authors: false,
    required_documents: "Копия приказа о направлении на соревнования; скриншот и другие подтверждающие документы"
  },
  {
    activity_area: "educational",
    criterion_number: "1.2.1",
    name: "Formula Student (FS): успешное участие в соревнованиях, российский уровень",
    level: "all_russian",
    scoring_type: nil,
    points: 10,
    divide_by_authors: false,
    required_documents: "Копия приказа о направлении на соревнования; скриншот и другие подтверждающие документы"
  },
  {
    activity_area: "educational",
    criterion_number: "1.2.2",
    name: "Центр IT-Student: награда за успешное выполнение проекта (включая разработку элементов ИТ-Инфраструктуры ТГУ)",
    level: nil,
    scoring_type: nil,
    points: 25,
    divide_by_authors: false,
    required_documents: "Копия приказа о составе команды; копия ТЗ или договора и акта выполненных работ; копия распоряжения о награждении; копия диплома"
  },
  {
    activity_area: "educational",
    criterion_number: "1.2.3",
    name: "Иные мероприятия проектной деятельности: международный и всероссийский уровень",
    level: "international, all_russian",
    scoring_type: nil,
    points: 20,
    divide_by_authors: false,
    required_documents: "Копия приказа о составе команды; копия диплома о награждении"
  },
  {
    activity_area: "educational",
    criterion_number: "1.2.3",
    name: "Иные мероприятия проектной деятельности: региональный и областной уровень",
    level: "regional",
    scoring_type: nil,
    points: 15,
    divide_by_authors: false,
    required_documents: "Копия приказа о составе команды; копия диплома о награждении"
  },
  {
    activity_area: "educational",
    criterion_number: "1.2.3",
    name: "Иные мероприятия проектной деятельности: городской и университетский уровень",
    level: "city, university",
    scoring_type: nil,
    points: 10,
    divide_by_authors: false,
    required_documents: "Копия приказа о составе команды; копия диплома о награждении"
  },
  {
    activity_area: "educational",
    criterion_number: "1.3",
    name: "Победитель/призёр олимпиады, конкурса, соревнования: международный, всероссийский, ведомственный уровень (командный зачёт)",
    level: "international, all_russian, departmental",
    scoring_type: "team",
    points: 50,
    divide_by_authors: false,
    required_documents: "Копия диплома, грамоты, сертификата победителя или призёра; копия диплома лауреата с указанием призового места. Не учитываются платные мероприятия"
  },
  {
    activity_area: "educational",
    criterion_number: "1.3",
    name: "Победитель/призёр олимпиады, конкурса, соревнования: международный, всероссийский, ведомственный уровень (личный зачёт)",
    level: "international, all_russian, departmental",
    scoring_type: "individual",
    points: 55,
    divide_by_authors: false,
    required_documents: "Копия диплома, грамоты, сертификата победителя или призёра; копия диплома лауреата с указанием призового места. Не учитываются платные мероприятия"
  },
  {
    activity_area: "educational",
    criterion_number: "1.3",
    name: "Победитель/призёр олимпиады, конкурса, соревнования: региональный и областной уровень (командный зачёт)",
    level: "regional",
    scoring_type: "team",
    points: 35,
    divide_by_authors: false,
    required_documents: "Копия диплома, грамоты, сертификата; копия диплома лауреата с указанием призового места. Не учитываются платные мероприятия"
  },
  {
    activity_area: "educational",
    criterion_number: "1.3",
    name: "Победитель/призёр олимпиады, конкурса, соревнования: региональный и областной уровень (личный зачёт)",
    level: "regional",
    scoring_type: "individual",
    points: 40,
    divide_by_authors: false,
    required_documents: "Копия диплома, грамоты, сертификата; копия диплома лауреата с указанием призового места. Не учитываются платные мероприятия"
  },

  # ============================================================
  # 2. НАУЧНО-ИССЛЕДОВАТЕЛЬСКАЯ ДЕЯТЕЛЬНОСТЬ (research)
  # ============================================================
  {
    activity_area: "research",
    criterion_number: "2.1.1",
    name: "Мероприятия международного, всероссийского уровня: победитель или призёр финала",
    level: "international, all_russian",
    scoring_type: nil,
    points: 20,
    divide_by_authors: false,
    required_documents: "Копия диплома, грамоты (1, 2, 3 место, гран-при); копия приказа (распоряжения)"
  },
  {
    activity_area: "research",
    criterion_number: "2.1.1",
    name: "Мероприятия международного, всероссийского уровня: победитель полуфинала, победитель и призёр этапа",
    level: "international, all_russian",
    scoring_type: nil,
    points: 12,
    divide_by_authors: false,
    required_documents: "Копия диплома, грамоты; копия приказа (распоряжения)"
  },
  {
    activity_area: "research",
    criterion_number: "2.1.2",
    name: "Мероприятия регионального, областного уровня: победитель или призёр финала",
    level: "regional",
    scoring_type: nil,
    points: 15,
    divide_by_authors: false,
    required_documents: "Копия диплома, грамоты; копия приказа (распоряжения)"
  },
  {
    activity_area: "research",
    criterion_number: "2.1.2",
    name: "Мероприятия регионального, областного уровня: победитель полуфинала, победитель и призёр этапа",
    level: "regional",
    scoring_type: nil,
    points: 7,
    divide_by_authors: false,
    required_documents: "Копия диплома, грамоты; копия приказа (распоряжения)"
  },
  {
    activity_area: "research",
    criterion_number: "2.1.3",
    name: "Мероприятия городского уровня: победитель или призёр финала",
    level: "city",
    scoring_type: nil,
    points: 10,
    divide_by_authors: false,
    required_documents: "Копия диплома, грамоты; копия приказа (распоряжения). Не учитываются платные мероприятия"
  },
  {
    activity_area: "research",
    criterion_number: "2.1.4",
    name: "Мероприятия ТГУ: победитель или призёр финала",
    level: "university",
    scoring_type: nil,
    points: 15,
    divide_by_authors: false,
    required_documents: "Копия диплома, грамоты; копия приказа (распоряжения)"
  },
  {
    activity_area: "research",
    criterion_number: "2.1.4",
    name: "Мероприятия ТГУ: победитель полуфинала, победитель и призёр этапа",
    level: "university",
    scoring_type: nil,
    points: 7,
    divide_by_authors: false,
    required_documents: "Копия диплома, грамоты; копия приказа (распоряжения)"
  },
  {
    activity_area: "research",
    criterion_number: "2.2",
    name: "Публикация в журналах Web of Science Q1-Q2 (автор, соавтор)",
    level: nil,
    scoring_type: nil,
    points: 100,
    divide_by_authors: false,
    required_documents: "Копия титульного листа журнала; копия листа оглавления; копия публикации полностью; заключение о возможности открытого опубликования; скриншот из WoS"
  },
  {
    activity_area: "research",
    criterion_number: "2.2",
    name: "Публикация в Web of Science, Scopus, MathSciNet, PubMed, AstroPhysics, Chemical Abstracts (автор, соавтор)",
    level: nil,
    scoring_type: nil,
    points: 40,
    divide_by_authors: false,
    required_documents: "Копия титульного листа журнала; копия листа оглавления; копия публикации полностью; заключение о возможности открытого опубликования; скриншот из базы данных"
  },
  {
    activity_area: "research",
    criterion_number: "2.2",
    name: "Публикация в изданиях перечня ВАК (автор)",
    level: nil,
    scoring_type: nil,
    points: 15,
    divide_by_authors: false,
    required_documents: "Копия титульного листа журнала; копия листа оглавления; копия публикации полностью; заключение о возможности открытого опубликования; скриншот из РИНЦ/ВАК"
  },
  {
    activity_area: "research",
    criterion_number: "2.2",
    name: "Публикация в изданиях перечня ВАК (в соавторстве)",
    level: nil,
    scoring_type: nil,
    points: 10,
    divide_by_authors: true,
    required_documents: "Копия титульного листа журнала; копия листа оглавления; копия публикации полностью; заключение о возможности открытого опубликования; скриншот из РИНЦ/ВАК"
  },
  {
    activity_area: "research",
    criterion_number: "2.2",
    name: "Монография (автор)",
    level: nil,
    scoring_type: nil,
    points: 15,
    divide_by_authors: false,
    required_documents: "Копия титульного листа; копия публикации полностью; заключение о возможности открытого опубликования"
  },
  {
    activity_area: "research",
    criterion_number: "2.2",
    name: "Монография (в соавторстве)",
    level: nil,
    scoring_type: nil,
    points: 10,
    divide_by_authors: true,
    required_documents: "Копия титульного листа; копия публикации полностью; заключение о возможности открытого опубликования"
  },
  {
    activity_area: "research",
    criterion_number: "2.2",
    name: "Публикация в журналах РИНЦ (автор)",
    level: nil,
    scoring_type: nil,
    points: 15,
    divide_by_authors: false,
    required_documents: "Копия титульного листа журнала; копия листа оглавления; копия публикации полностью; скриншот из РИНЦ"
  },
  {
    activity_area: "research",
    criterion_number: "2.2",
    name: "Публикация в журналах РИНЦ (в соавторстве)",
    level: nil,
    scoring_type: nil,
    points: 10,
    divide_by_authors: true,
    required_documents: "Копия титульного листа журнала; копия листа оглавления; копия публикации полностью; скриншот из РИНЦ"
  },
  {
    activity_area: "research",
    criterion_number: "2.2",
    name: "Другие издания (статьи в сборниках, доклады, отчёты) (автор)",
    level: nil,
    scoring_type: nil,
    points: 10,
    divide_by_authors: false,
    required_documents: "Копия титульного листа; копия листа оглавления; копия публикации полностью. Не учитываются платные мероприятия"
  },
  {
    activity_area: "research",
    criterion_number: "2.2",
    name: "Другие издания (статьи в сборниках, доклады, отчёты) (в соавторстве)",
    level: nil,
    scoring_type: nil,
    points: 0,
    divide_by_authors: true,
    required_documents: "Копия титульного листа; копия листа оглавления; копия публикации полностью. Баллы рассчитываются по формуле: базовый балл / число авторов. Не учитываются платные мероприятия"
  },
  {
    activity_area: "research",
    criterion_number: "2.3",
    name: "Патент, свидетельство: именной",
    level: nil,
    scoring_type: nil,
    points: 25,
    divide_by_authors: false,
    required_documents: "Копия патента (с приложением заключения о возможности открытого опубликования); копия свидетельства и приложения к нему"
  },
  {
    activity_area: "research",
    criterion_number: "2.3",
    name: "Патент, свидетельство: в составе соавторов",
    level: nil,
    scoring_type: nil,
    points: 15,
    divide_by_authors: false,
    required_documents: "Копия патента (с приложением заключения о возможности открытого опубликования); копия свидетельства и приложения к нему"
  },
  {
    activity_area: "research",
    criterion_number: "2.4",
    name: "Грант на выполнение научно-исследовательской работы: именной",
    level: nil,
    scoring_type: nil,
    points: 25,
    divide_by_authors: false,
    required_documents: "Копия протокола конкурсной комиссии и/или копия договора о получении гранта"
  },
  {
    activity_area: "research",
    criterion_number: "2.4",
    name: "Грант на выполнение научно-исследовательской работы: в составе исполнителей",
    level: nil,
    scoring_type: nil,
    points: 15,
    divide_by_authors: false,
    required_documents: "Копия протокола конкурсной комиссии и/или копия договора о получении гранта"
  },

  # ============================================================
  # 3. ОБЩЕСТВЕННАЯ ДЕЯТЕЛЬНОСТЬ (social)
  # ============================================================
  {
    activity_area: "social",
    criterion_number: "3.1.1",
    name: "Общественно значимая деятельность: международный, всероссийский, ведомственный уровень",
    level: "international, all_russian, departmental",
    scoring_type: nil,
    points: 7,
    divide_by_authors: false,
    required_documents: "Копия грамоты, диплома, благодарственного письма; копия приказа (распоряжения) о благодарности или участии; рекомендация руководителя подразделения. Не учитываются платные мероприятия"
  },
  {
    activity_area: "social",
    criterion_number: "3.1.1",
    name: "Общественно значимая деятельность: региональный уровень",
    level: "regional",
    scoring_type: nil,
    points: 4,
    divide_by_authors: false,
    required_documents: "Копия грамоты, диплома, благодарственного письма; копия приказа (распоряжения); рекомендация руководителя подразделения"
  },
  {
    activity_area: "social",
    criterion_number: "3.1.1",
    name: "Общественно значимая деятельность: городской, университетский уровень",
    level: "city, university",
    scoring_type: nil,
    points: 3,
    divide_by_authors: false,
    required_documents: "Копия грамоты, диплома, благодарственного письма; копия приказа (распоряжения); рекомендация руководителя подразделения"
  },
  {
    activity_area: "social",
    criterion_number: "3.1.2",
    name: "Участие в приёмной кампании ТГУ: работа в составе агитбригады, иных акций",
    level: nil,
    scoring_type: nil,
    points: 20,
    divide_by_authors: false,
    required_documents: "Копия приказа об утверждении списка участников мероприятия в рамках приёмной кампании ТГУ или приказ об объявлении благодарности или рекомендация проректора по учебной работе"
  },
  {
    activity_area: "social",
    criterion_number: "3.1.2",
    name: "Участие в приёмной кампании ТГУ: работа в приёмной комиссии (операторы, консультанты)",
    level: nil,
    scoring_type: nil,
    points: 20,
    divide_by_authors: false,
    required_documents: "Копия приказа об утверждении списка участников или приказ об объявлении благодарности или рекомендация проректора по учебной работе"
  },
  {
    activity_area: "social",
    criterion_number: "3.1.3",
    name: "Юридическая клиника института права ТГУ: систематическое выполнение функций консультанта",
    level: nil,
    scoring_type: nil,
    points: 7,
    divide_by_authors: false,
    required_documents: "Копия документа, подтверждающего выполнение функции консультанта (приказ, распоряжение о включении в состав консультационной группы); копия рекомендательного письма руководителя Юридической клиники"
  },
  {
    activity_area: "social",
    criterion_number: "3.1.3",
    name: "Юридическая клиника: благодарственные письма органов государственной власти, прокуратуры, адвокатуры",
    level: nil,
    scoring_type: nil,
    points: 7,
    divide_by_authors: false,
    required_documents: "Копия грамот, дипломов, благодарственных писем; копия рекомендательного письма руководителя Юридической клиники"
  },
  {
    activity_area: "social",
    criterion_number: "3.1.4",
    name: "Награда за успешную работу в качестве куратора студенческого проекта (сквозная проектная деятельность)",
    level: nil,
    scoring_type: nil,
    points: 20,
    divide_by_authors: false,
    required_documents: "Благодарность ректора"
  },
  {
    activity_area: "social",
    criterion_number: "3.1.5",
    name: "Награда за активную деятельность в ТГУ (научная, исследовательская, инновационная, научно-просветительская): грамота проректора по научно-инновационной деятельности",
    level: nil,
    scoring_type: nil,
    points: 15,
    divide_by_authors: false,
    required_documents: "Копия грамоты проректора по научно-инновационной деятельности"
  },
  {
    activity_area: "social",
    criterion_number: "3.1.5",
    name: "Награда за активную деятельность в ТГУ: благодарность проректора по научно-инновационной деятельности",
    level: nil,
    scoring_type: nil,
    points: 10,
    divide_by_authors: false,
    required_documents: "Копия благодарности проректора по научно-инновационной деятельности"
  },
  {
    activity_area: "social",
    criterion_number: "3.1.6",
    name: "Награда за активность в Студенческом научном объединении ТГУ: грамота проректора по научно-инновационной деятельности",
    level: nil,
    scoring_type: nil,
    points: 15,
    divide_by_authors: false,
    required_documents: "Копия грамоты проректора по научно-инновационной деятельности"
  },
  {
    activity_area: "social",
    criterion_number: "3.1.6",
    name: "Награда за активность в Студенческом научном объединении ТГУ: благодарность проректора по научно-инновационной деятельности",
    level: nil,
    scoring_type: nil,
    points: 10,
    divide_by_authors: false,
    required_documents: "Копия благодарности проректора по научно-инновационной деятельности"
  },
  {
    activity_area: "social",
    criterion_number: "3.2",
    name: "Информационное обеспечение (СМИ): техническое редактирование страниц и разделов сайта ТГУ",
    level: nil,
    scoring_type: nil,
    points: 6,
    divide_by_authors: false,
    required_documents: "Техническое задание; акт выполненных работ; скриншот и другие подтверждающие документы"
  },
  {
    activity_area: "social",
    criterion_number: "3.2",
    name: "Информационное обеспечение (СМИ): создание новых плагинов для CMS сайта",
    level: nil,
    scoring_type: nil,
    points: 8,
    divide_by_authors: false,
    required_documents: "Техническое задание; акт выполненных работ; скриншот"
  },
  {
    activity_area: "social",
    criterion_number: "3.2",
    name: "Информационное обеспечение (СМИ): участие в разработке новых сайтов структурных подразделений университета",
    level: nil,
    scoring_type: nil,
    points: 10,
    divide_by_authors: false,
    required_documents: "Техническое задание; акт выполненных работ; скриншот"
  },
  {
    activity_area: "social",
    criterion_number: "3.2",
    name: "Информационное обеспечение (СМИ): оформление сайта/газеты/телепрограммы с использованием уже разработанных элементов",
    level: nil,
    scoring_type: nil,
    points: 5,
    divide_by_authors: false,
    required_documents: "Техническое задание; акт выполненных работ; копии соответствующих страниц газеты; скриншот"
  },
  {
    activity_area: "social",
    criterion_number: "3.2",
    name: "Информационное обеспечение (СМИ): разработка элементов оформления сайта/газеты/телепрограммы",
    level: nil,
    scoring_type: nil,
    points: 4,
    divide_by_authors: false,
    required_documents: "Техническое задание; акт выполненных работ; копии соответствующих страниц газеты; скриншот"
  },
  {
    activity_area: "social",
    criterion_number: "3.2",
    name: "Информационное обеспечение (СМИ): разработка элементов инфографики",
    level: nil,
    scoring_type: nil,
    points: 6,
    divide_by_authors: false,
    required_documents: "Техническое задание; акт выполненных работ; скриншот"
  },
  {
    activity_area: "social",
    criterion_number: "3.2",
    name: "Информационное обеспечение (СМИ): разработка дизайн-макетов корпоративной продукции в фирменном стиле",
    level: nil,
    scoring_type: nil,
    points: 5,
    divide_by_authors: false,
    required_documents: "Техническое задание; акт выполненных работ; скриншот"
  },
  {
    activity_area: "social",
    criterion_number: "3.2",
    name: "Информационное обеспечение (СМИ): разработка дизайн-макетов информационно-презентационных материалов (альбомы, брошюры, буклеты, презентации)",
    level: nil,
    scoring_type: nil,
    points: 9,
    divide_by_authors: false,
    required_documents: "Техническое задание; акт выполненных работ; скриншот"
  },
  {
    activity_area: "social",
    criterion_number: "3.2",
    name: "Информационное обеспечение (СМИ): обеспечение сайта/газеты/телепрограммы репортажными фото",
    level: nil,
    scoring_type: nil,
    points: 4,
    divide_by_authors: false,
    required_documents: "Техническое задание; акт выполненных работ; копии соответствующих страниц газеты; скриншот"
  },
  {
    activity_area: "social",
    criterion_number: "3.2",
    name: "Информационное обеспечение (СМИ): обеспечение сайта/газеты/телепрограммы постановочными фото",
    level: nil,
    scoring_type: nil,
    points: 5,
    divide_by_authors: false,
    required_documents: "Техническое задание; акт выполненных работ; копии соответствующих страниц газеты; скриншот"
  },
  {
    activity_area: "social",
    criterion_number: "3.2",
    name: "Информационное обеспечение (СМИ): подготовка текстов новостей для сайта ТГУ, сайта «Есть talk!», газет «Тольяттинский университет» и «Speechka»",
    level: nil,
    scoring_type: nil,
    points: 6,
    divide_by_authors: false,
    required_documents: "Техническое задание; акт выполненных работ; копии соответствующих страниц газеты; скриншот"
  },
  {
    activity_area: "social",
    criterion_number: "3.2",
    name: "Информационное обеспечение (СМИ): подготовка информационно-аналитической публикации, интервью для газет «Тольяттинский университет» и «Speechka»",
    level: nil,
    scoring_type: nil,
    points: 10,
    divide_by_authors: false,
    required_documents: "Техническое задание; акт выполненных работ; копии соответствующих страниц газеты; скриншот"
  },
  {
    activity_area: "social",
    criterion_number: "3.2",
    name: "Информационное обеспечение (СМИ): подготовка мультимедийной информационно-аналитической публикации для сайта «Есть talk!»",
    level: nil,
    scoring_type: nil,
    points: 12,
    divide_by_authors: false,
    required_documents: "Техническое задание; акт выполненных работ; скриншот"
  },
  {
    activity_area: "social",
    criterion_number: "3.2",
    name: "Информационное обеспечение (СМИ): участие в создании и реализации телепрограмм ТГУ",
    level: nil,
    scoring_type: nil,
    points: 8,
    divide_by_authors: false,
    required_documents: "Техническое задание; акт выполненных работ; скриншот"
  },
  {
    activity_area: "social",
    criterion_number: "3.2",
    name: "Информационное обеспечение (СМИ): участие в создании радиопрограмм ТГУ",
    level: nil,
    scoring_type: nil,
    points: 4,
    divide_by_authors: false,
    required_documents: "Техническое задание; акт выполненных работ; скриншот"
  },
  {
    activity_area: "social",
    criterion_number: "3.2",
    name: "Информационное обеспечение (СМИ): администрирование официальных страниц ТГУ в соцсетях («ВКонтакте»)",
    level: nil,
    scoring_type: nil,
    points: 6,
    divide_by_authors: false,
    required_documents: "Техническое задание; акт выполненных работ; скриншот"
  },
  {
    activity_area: "social",
    criterion_number: "3.2",
    name: "Информационное обеспечение (СМИ): администрирование официальных сайтов проектов ТГУ (на домене tltsu.ru)",
    level: nil,
    scoring_type: nil,
    points: 6,
    divide_by_authors: false,
    required_documents: "Техническое задание; акт выполненных работ; скриншот"
  },
  {
    activity_area: "social",
    criterion_number: "3.2",
    name: "Информационное обеспечение (СМИ): иные достижения в рамках данного критерия",
    level: nil,
    scoring_type: nil,
    points: 3,
    divide_by_authors: false,
    required_documents: "Техническое задание; акт выполненных работ; скриншот и другие подтверждающие документы"
  },
  {
    activity_area: "social",
    criterion_number: "3.3",
    name: "Патриотическая деятельность: международный, всероссийский, ведомственный уровень",
    level: "international, all_russian, departmental",
    scoring_type: nil,
    points: 7,
    divide_by_authors: false,
    required_documents: "Копия грамоты, диплома; копия приказа (распоряжения) о благодарности или участии"
  },
  {
    activity_area: "social",
    criterion_number: "3.3",
    name: "Патриотическая деятельность: региональный уровень",
    level: "regional",
    scoring_type: nil,
    points: 4,
    divide_by_authors: false,
    required_documents: "Копия грамоты, диплома; копия приказа (распоряжения) о благодарности или участии"
  },
  {
    activity_area: "social",
    criterion_number: "3.3",
    name: "Патриотическая деятельность: городской, университетский уровень",
    level: "city, university",
    scoring_type: nil,
    points: 3,
    divide_by_authors: false,
    required_documents: "Копия грамоты, диплома; копия приказа (распоряжения) о благодарности или участии"
  },

  # ============================================================
  # 4. КУЛЬТУРНО-ТВОРЧЕСКАЯ ДЕЯТЕЛЬНОСТЬ (cultural)
  # ============================================================
  {
    activity_area: "cultural",
    criterion_number: "4.1",
    name: "Награда за культурно-творческую деятельность: международный, всероссийский и ведомственный уровень",
    level: "international, all_russian, departmental",
    scoring_type: nil,
    points: 10,
    divide_by_authors: false,
    required_documents: "Копия грамоты, диплома (гран-при лауреата; дипломанта 1, 2, 3 степени); копии иных документов, подтверждающих получение награды. Не учитываются платные мероприятия и заочное участие"
  },
  {
    activity_area: "cultural",
    criterion_number: "4.1",
    name: "Награда за культурно-творческую деятельность: региональный уровень",
    level: "regional",
    scoring_type: nil,
    points: 5,
    divide_by_authors: false,
    required_documents: "Копия грамоты, диплома (гран-при лауреата; дипломанта 1, 2, 3 степени); копии иных документов, подтверждающих получение награды. Не учитываются платные мероприятия и заочное участие"
  },
  {
    activity_area: "cultural",
    criterion_number: "4.2",
    name: "Публичное представление произведения литературы или искусства: международный, всероссийский уровень",
    level: "international, all_russian",
    scoring_type: nil,
    points: 10,
    divide_by_authors: false,
    required_documents: "Копия грамоты, диплома об участии; копия приказа (распоряжения) о благодарности или участии; документы, подтверждающие публичное представление работы (протокол или выписка из протокола). Не учитываются платные мероприятия"
  },
  {
    activity_area: "cultural",
    criterion_number: "4.2",
    name: "Публичное представление произведения литературы или искусства: региональный уровень",
    level: "regional",
    scoring_type: nil,
    points: 5,
    divide_by_authors: false,
    required_documents: "Копия грамоты, диплома об участии; копия приказа (распоряжения) о благодарности или участии; документы, подтверждающие публичное представление работы. Не учитываются платные мероприятия"
  },
  {
    activity_area: "cultural",
    criterion_number: "4.2",
    name: "Публичное представление произведения литературы или искусства: городской, университетский уровень",
    level: "city, university",
    scoring_type: nil,
    points: 3,
    divide_by_authors: false,
    required_documents: "Копия грамоты, диплома об участии; копия приказа (распоряжения) о благодарности или участии; документы, подтверждающие публичное представление работы. Не учитываются платные мероприятия"
  },
  {
    activity_area: "cultural",
    criterion_number: "4.3",
    name: "Публичная культурно-творческая деятельность воспитательного, пропагандистского характера: международный, всероссийский, ведомственный уровень",
    level: "international, all_russian, departmental",
    scoring_type: nil,
    points: 7,
    divide_by_authors: false,
    required_documents: "Копия грамоты, диплома об участии; копия приказа (распоряжения) о благодарности или об участии в мероприятии. Не учитываются платные мероприятия"
  },
  {
    activity_area: "cultural",
    criterion_number: "4.3",
    name: "Публичная культурно-творческая деятельность: региональный и областной уровень",
    level: "regional",
    scoring_type: nil,
    points: 4,
    divide_by_authors: false,
    required_documents: "Копия грамоты, диплома об участии; копия приказа (распоряжения) о благодарности или об участии в мероприятии. Не учитываются платные мероприятия"
  },
  {
    activity_area: "cultural",
    criterion_number: "4.3",
    name: "Публичная культурно-творческая деятельность: городской, университетский уровень",
    level: "city, university",
    scoring_type: nil,
    points: 3,
    divide_by_authors: false,
    required_documents: "Копия грамоты, диплома об участии; копия приказа (распоряжения) о благодарности или об участии в мероприятии. Не учитываются платные мероприятия"
  },

  # ============================================================
  # 5. СПОРТИВНАЯ ДЕЯТЕЛЬНОСТЬ (sports)
  # ============================================================
  {
    activity_area: "sports",
    criterion_number: "5.1",
    name: "Награда за спортивную деятельность: международный уровень (личный зачёт)",
    level: "international",
    scoring_type: "individual",
    points: 30,
    divide_by_authors: false,
    required_documents: "Копия грамоты, диплома (1, 2, 3 степени); копия приказа (распоряжения) о благодарности или участии; медаль (копия диплома или сертификата к медали); публикация в СМИ"
  },
  {
    activity_area: "sports",
    criterion_number: "5.1",
    name: "Награда за спортивную деятельность: международный уровень (командный зачёт)",
    level: "international",
    scoring_type: "team",
    points: 25,
    divide_by_authors: false,
    required_documents: "Копия грамоты, диплома (1, 2, 3 степени); копия приказа (распоряжения) о благодарности или участии; медаль (копия диплома или сертификата к медали); публикация в СМИ"
  },
  {
    activity_area: "sports",
    criterion_number: "5.1",
    name: "Награда за спортивную деятельность: всероссийский и ведомственный уровень (личный зачёт)",
    level: "all_russian, departmental",
    scoring_type: "individual",
    points: 20,
    divide_by_authors: false,
    required_documents: "Копия грамоты, диплома (1, 2, 3 степени); копия приказа (распоряжения) о благодарности или участии; медаль (копия диплома или сертификата к медали); публикация в СМИ"
  },
  {
    activity_area: "sports",
    criterion_number: "5.1",
    name: "Награда за спортивную деятельность: всероссийский и ведомственный уровень (командный зачёт)",
    level: "all_russian, departmental",
    scoring_type: "team",
    points: 15,
    divide_by_authors: false,
    required_documents: "Копия грамоты, диплома (1, 2, 3 степени); копия приказа (распоряжения) о благодарности или участии; медаль (копия диплома или сертификата к медали); публикация в СМИ"
  },
  {
    activity_area: "sports",
    criterion_number: "5.1",
    name: "Награда за спортивную деятельность: региональный уровень (личный зачёт)",
    level: "regional",
    scoring_type: "individual",
    points: 15,
    divide_by_authors: false,
    required_documents: "Копия грамоты, диплома (1, 2, 3 степени); копия приказа (распоряжения) о благодарности или участии; медаль (копия диплома или сертификата к медали); публикация в СМИ"
  },
  {
    activity_area: "sports",
    criterion_number: "5.1",
    name: "Награда за спортивную деятельность: региональный уровень (командный зачёт)",
    level: "regional",
    scoring_type: "team",
    points: 10,
    divide_by_authors: false,
    required_documents: "Копия грамоты, диплома (1, 2, 3 степени); копия приказа (распоряжения) о благодарности или участии; медаль (копия диплома или сертификата к медали); публикация в СМИ"
  },
  {
    activity_area: "sports",
    criterion_number: "5.2",
    name: "Систематическое участие (не менее двух мероприятий) в спортивных мероприятиях воспитательного, пропагандистского характера и иных общественно значимых спортивных мероприятиях",
    level: nil,
    scoring_type: nil,
    points: 3,
    divide_by_authors: false,
    required_documents: "Копия грамоты, диплома об участии; копия грамоты, диплома (гран-при лауреата; дипломанта; 1, 2, 3 степени); копия приказа (распоряжения) о благодарности или об участии в мероприятии"
  },
  {
    activity_area: "sports",
    criterion_number: "5.3",
    name: "Выполнение нормативов и требований золотого знака отличия ВФСК «Готов к труду и обороне» (ГТО) соответствующей возрастной группы",
    level: nil,
    scoring_type: nil,
    points: 20,
    divide_by_authors: false,
    required_documents: "Копия удостоверения о награждении золотым знаком отличия ВФСК «Готов к труду и обороне» (ГТО) с предъявлением знака отличия при подаче документов"
  }
]