-- ============================================================
-- V11: Russian translations for A1 and A2 theory blocks
-- Note: a1-greetings-introductions and a1-demonstratives are
--       already in Russian (rich JSON blocks) — skipped here.
-- ============================================================

-- ============================================================
-- A1 LESSONS
-- ============================================================

-- Lesson 1: Alphabet & Pronunciation — block 1
UPDATE theory_blocks SET content_ru =
$$В английском алфавите **26 букв**: A B C D E F G H I J K L M N O P Q R S T U V W X Y Z.

Каждая буква имеет **название** (как её произносят в алфавите) и **звук** (как её используют в словах).

**Гласные**: A, E, I, O, U — открытые звуки.
**Согласные**: все остальные 21 буква.$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a1-alphabet-pronunciation')
  AND order_index = 1;

-- Lesson 1: Alphabet & Pronunciation — block 2
UPDATE theory_blocks SET content_ru =
$$**Основные правила чтения:**
- «Немая e» в конце слова удлиняет предыдущую гласную: *cake (торт), bike (велосипед), home (дом)*
- «th» читается как /θ/ (think — думать) или /ð/ (this — это)
- «ch» = /tʃ/ (chair — стул), «sh» = /ʃ/ (she — она), «ph» = /f/ (phone — телефон)$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a1-alphabet-pronunciation')
  AND order_index = 2;

-- Lesson 3: Personal Pronouns — block 1
UPDATE theory_blocks SET content_ru =
$$**Личные местоимения** заменяют существительные в роли подлежащего:

| Местоимение | Лицо | Перевод |
|-------------|------|---------|
| I | 1-е ед.ч. | я |
| You | 2-е ед./мн.ч. | ты / вы |
| He | 3-е ед.ч. (муж.) | он |
| She | 3-е ед.ч. (жен.) | она |
| It | 3-е ед.ч. (предмет/животное) | оно |
| We | 1-е мн.ч. | мы |
| They | 3-е мн.ч. | они |

⚠️ В английском местоимение **нельзя опустить** — оно обязательно присутствует в предложении.$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a1-personal-pronouns')
  AND order_index = 1;

-- Lesson 4: Verb To Be — block 1
UPDATE theory_blocks SET content_ru =
$$**Утвердительные формы:**
- I **am** (я есть) → сокращённо **I'm**
- You/We/They **are** → сокращённо **'re**
- He/She/It **is** → сокращённо **'s**

**Отрицательные формы:**
- I **am not** / **I'm not** (я не)
- You/We/They **are not** / **aren't** (вы/мы/они не)
- He/She/It **is not** / **isn't** (он/она/оно не)$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a1-verb-to-be')
  AND order_index = 1;

-- Lesson 4: Verb To Be — block 2
UPDATE theory_blocks SET content_ru =
$$**Вопросы (да/нет):** глагол ставится перед подлежащим.
- Am I right? — Я прав?
- Are you a teacher? — Вы учитель?
- Is he busy? — Он занят?

**Частые ошибки:**
- ❌ He are my friend. → ✅ He **is** my friend.
- ❌ I is tired. → ✅ I **am** tired.$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a1-verb-to-be')
  AND order_index = 2;

-- Lesson 5: Articles — block 1
UPDATE theory_blocks SET content_ru =
$$**A / AN** — неопределённый артикль (для исчисляемых существительных в ед.ч., упомянутых впервые).
- **a** перед согласным звуком: *a book (книга), a car (машина), a university (университет)*
- **an** перед гласным звуком: *an apple (яблоко), an egg (яйцо), an hour (час)*

Артикль определяется по **звуку**, а не по написанию буквы!$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a1-articles')
  AND order_index = 1;

-- Lesson 5: Articles — block 2
UPDATE theory_blocks SET content_ru =
$$**THE** — определённый артикль (используется когда ясно, о каком именно предмете идёт речь).
- При повторном упоминании: *I have a cat. **The** cat is black.* (Уже знаем, о какой кошке речь.)
- Когда предмет единственный в своём роде: *the sun (солнце), the moon (луна)*

**Нулевой артикль** (артикль не используется):
- Имена собственные: Spain, Anna, Monday
- Неисчисляемые в общем смысле: *I love music.*
- Существительные во мн.ч. в общем смысле: *Dogs are friendly.*$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a1-articles')
  AND order_index = 2;

-- Lesson 6: Nouns & Plurals — block 1
UPDATE theory_blocks SET content_ru =
$$**Правильное множественное число:**
- Большинство слов: добавить **-s** → cat→cats, book→books
- После s, x, ch, sh: добавить **-es** → bus→buses, watch→watches
- Согласная + y → **-ies** → city→cities, baby→babies
- Некоторые слова на -f → **-ves** → knife→knives, leaf→leaves$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a1-nouns-plurals')
  AND order_index = 1;

-- Lesson 6: Nouns & Plurals — block 2
UPDATE theory_blocks SET content_ru =
$$**Неправильное множественное число — нужно запомнить:**
- man → men (мужчина → мужчины)
- woman → women (женщина → женщины)
- child → children (ребёнок → дети)
- tooth → teeth (зуб → зубы), foot → feet (нога → ноги)
- mouse → mice (мышь → мыши)
- person → people (человек → люди)
- fish → fish, sheep → sheep (не изменяются)$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a1-nouns-plurals')
  AND order_index = 2;

-- Lesson 7: Numbers, Dates & Time — block 1
UPDATE theory_blocks SET content_ru =
$$**Количественные числительные**: 1 one, 2 two, 3 three, 4 four, 5 five, 6 six, 7 seven, 8 eight, 9 nine, 10 ten, 11 eleven, 12 twelve, 13 thirteen, 20 twenty, 21 twenty-one, 100 one hundred.

**Порядковые числительные**: 1st first (первый), 2nd second (второй), 3rd third (третий), 4th fourth, 5th fifth, 10th tenth.$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a1-numbers-dates-time')
  AND order_index = 1;

-- Lesson 7: Numbers, Dates & Time — block 2
UPDATE theory_blocks SET content_ru =
$$**Как говорить время:**
- 3:00 — three o'clock (ровно три)
- 3:15 — quarter past three (четверть четвёртого)
- 3:30 — half past three (полчетвёртого)
- 3:45 — quarter to four (без четверти четыре)

**Даты**: the 1st of January (первое января), the 25th of December (двадцать пятое декабря).
**Дни недели**: Monday (пн), Tuesday (вт), Wednesday (ср), Thursday (чт), Friday (пт), Saturday (сб), Sunday (вс).$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a1-numbers-dates-time')
  AND order_index = 2;

-- Lesson 8: Possessives — block 1
UPDATE theory_blocks SET content_ru =
$$**Притяжательные прилагательные** (стоят перед существительным):
- my (мой), your (твой/ваш), his (его), her (её), its (его/её — для предметов), our (наш), their (их)
- *This is **my** book.* — Это **моя** книга.

**Притяжательный падеж 's** (апостроф s):
- Единственное число: *Tom**'s** car* — машина Тома
- Множественное число (оканчивается на s): *the students**'** books* — книги студентов$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a1-possessives')
  AND order_index = 1;

-- Lesson 10: Have / Have Got — block 1
UPDATE theory_blocks SET content_ru =
$$**Have** и **have got** — оба выражают обладание (одинаковый смысл):
- **Have** — чаще в американском английском
- **Have got** — чаще в британском английском

| Форма | Have | Have got |
|-------|------|----------|
| Утверждение | I have a car. | I've got a car. |
| Отрицание | I don't have a car. | I haven't got a car. |
| Вопрос | Do you have a car? | Have you got a car? |

Для He/She/It: **has** / **has got**.$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a1-have-have-got')
  AND order_index = 1;

-- Lesson 11: Present Simple — block 1
UPDATE theory_blocks SET content_ru =
$$**Настоящее простое время** используется для:
- Привычек и регулярных действий: *I work every day.*
- Общеизвестных фактов: *The sun rises in the east.*
- Расписания: *The train leaves at 9.*

**Утверждение:**
- I/You/We/They **work** (работаю/работаешь...)
- He/She/It **works** (работает) — добавить **-s** или **-es**

Правила написания -s/-es/-ies: аналогичны правилам множественного числа существительных.$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a1-present-simple')
  AND order_index = 1;

-- Lesson 11: Present Simple — block 2
UPDATE theory_blocks SET content_ru =
$$**Отрицание:** Subject + **don't / doesn't** + глагол в начальной форме
- I/You/We/They **don't work** on Sundays.
- He/She/It **doesn't work** on Sundays.

**Вопрос:** **Do / Does** + subject + глагол?
- **Do** you like coffee? — Yes, I do. / No, I don't.
- **Does** she speak Spanish? — Yes, she does. / No, she doesn't.

⚠️ После does/doesn't глагол **без -s**: Does she work? ✓ (НЕ Does she works? ✗)$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a1-present-simple')
  AND order_index = 2;

-- Lesson 12: Adverbs of Frequency — block 1
UPDATE theory_blocks SET content_ru =
$$**Наречия частотности** (от 100% до 0%):
**always** (всегда) → **usually** (обычно, ~80%) → **often** (часто, ~60%) → **sometimes** (иногда, ~40%) → **rarely** (редко, ~20%) → **never** (никогда, 0%)

**Место в предложении:**
- Перед основным глаголом: *I **always** eat breakfast.* (Я всегда завтракаю.)
- После глагола **to be**: *She **is** usually late.* (Она обычно опаздывает.)$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a1-adverbs-frequency')
  AND order_index = 1;

-- Lesson 13: Question Words — block 1
UPDATE theory_blocks SET content_ru =
$$**Вопросительные слова:**
- **What** — что / какой: *What is your name?* (Как вас зовут?)
- **Where** — где / куда: *Where do you live?* (Где вы живёте?)
- **When** — когда: *When does the film start?* (Когда начинается фильм?)
- **Why** — почему: *Why are you late?* (Почему вы опоздали?)
- **Who** — кто: *Who is your teacher?* (Кто ваш учитель?)
- **How** — как: *How are you?* / **How old** — сколько лет: *How old are you?*
- **Which** — который / какой: *Which bag is yours?* (Какая сумка ваша?)$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a1-question-words')
  AND order_index = 1;

-- Lesson 14: There Is / There Are — block 1
UPDATE theory_blocks SET content_ru =
$$**There is / There are** используется для описания наличия или местонахождения предметов (аналог «есть» в русском).
- **There is** — единственное число: *There is a book on the table.* (На столе есть книга.)
- **There are** — множественное число: *There are three books.* (Есть три книги.)

**Отрицание:** There **isn't** / There **aren't**
**Вопрос:** **Is there** a...? / **Are there** any...?

В вопросе и ответе местоимение **there** сохраняется: *Is there a café? — Yes, there is.*$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a1-there-is-there-are')
  AND order_index = 1;

-- Lesson 15: Prepositions — block 1
UPDATE theory_blocks SET content_ru =
$$**Предлоги места:**
- **in** — внутри: *in the box* (в коробке), *in Spain* (в Испании)
- **on** — на поверхности: *on the table* (на столе), *on the wall* (на стене)
- **at** — в точке/месте: *at the door* (у двери), *at school* (в школе)
- **under** — под: *under the bed* (под кроватью)
- **next to** — рядом с: *next to the bank* (рядом с банком)
- **between** — между: *between the chair and the desk*$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a1-prepositions')
  AND order_index = 1;

-- Lesson 15: Prepositions — block 2
UPDATE theory_blocks SET content_ru =
$$**Предлоги времени:**
- **in** + месяц / год / сезон / часть дня:
  *in May* (в мае), *in 2024* (в 2024 году), *in summer* (летом), *in the morning* (утром)
- **on** + день / дата:
  *on Monday* (в понедельник), *on the 5th of March* (5 марта)
- **at** + точное время:
  *at 7 o'clock* (в 7 часов), *at Christmas* (на Рождество), *at night* (ночью)$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a1-prepositions')
  AND order_index = 2;

-- Lesson 16: Can / Can't — block 1
UPDATE theory_blocks SET content_ru =
$$**Can** выражает:
- Способность: *I can swim.* (Я умею плавать.) / *She can't drive.* (Она не умеет водить.)
- Разрешение: *You can use my phone.* (Можешь пользоваться моим телефоном.)
- Просьба: *Can you help me, please?* (Поможешь мне?)

**Форма:** Subject + can/can't + глагол в начальной форме (без **-s**, без **to**)
- ✓ She **can swim**. ✗ ~~She can swims.~~ ✗ ~~She can to swim.~~$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a1-can-cant')
  AND order_index = 1;

-- Lesson 17: Present Continuous — block 1
UPDATE theory_blocks SET content_ru =
$$**Настоящее продолжённое время** — действие происходит прямо сейчас или в данный период.
**Форма:** am/is/are + глагол**-ing**

- I **am working** right now. (Я сейчас работаю.)
- She **is reading** a book. (Она читает книгу.)
- They **are playing** football. (Они играют в футбол.)

**Написание -ing:** run→running (удвоить согл.), write→writing (убрать e), play→playing (просто +ing)$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a1-present-continuous')
  AND order_index = 1;

-- Lesson 18: Imperatives — block 1
UPDATE theory_blocks SET content_ru =
$$**Повелительное наклонение** — приказы, указания, просьбы.
**Форма:** глагол в начальной форме (без подлежащего)

- Положительное: *Open the door.* (Открой дверь.) *Sit down.* (Садись.)
- Отрицательное: *Don't run!* (Не беги!) *Don't forget your keys.* (Не забудь ключи.)
- Вежливое: *Please come in.* (Пожалуйста, входите.) *Please be quiet.* (Пожалуйста, тишина.)$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a1-imperatives')
  AND order_index = 1;

-- Lesson 19: Some / Any — block 1
UPDATE theory_blocks SET content_ru =
$$**Some** (несколько / немного) — в утвердительных предложениях
**Any** (какой-нибудь / никакого) — в вопросах и отрицаниях

- I have **some** apples. (У меня есть яблоки.)
- Do you have **any** apples? (У тебя есть яблоки?)
- I don't have **any** apples. (У меня нет яблок.)

**Исчисляемые** (можно посчитать): apple → apples, car → cars
**Неисчисляемые** (нельзя посчитать): water, milk, money, bread, information$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a1-some-any')
  AND order_index = 1;

-- Lesson 20: Basic Adjectives — block 1
UPDATE theory_blocks SET content_ru =
$$**Прилагательные** описывают существительные.
**Место в предложении:**
1. Перед существительным: *a **big** house* (большой дом), *a **red** car* (красная машина)
2. После глагола **to be**: *The house **is** big.* (Дом большой.)

В английском прилагательные **не изменяются** по роду и числу!

**Антонимы:** big ↔ small, old ↔ young/new, hot ↔ cold, fast ↔ slow, happy ↔ sad, cheap ↔ expensive$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a1-basic-adjectives')
  AND order_index = 1;


-- ============================================================
-- A2 LESSONS
-- ============================================================

-- Lesson 1: Past Simple — block 1
UPDATE theory_blocks SET content_ru =
$$**Прошедшее простое время** — для завершённых действий в прошлом.

**Правильные глаголы:** добавить **-ed**
- work → worked (работал), play → played (играл), study → studied (учился), stop → stopped (остановился)

**Правила написания -ed:**
- Оканчивается на -e: добавить **-d** → *liked, used*
- Согласная + y → **ied** → *tried, carried*
- Краткая гласная + согласная → удвоить согласную → *stopped, planned*$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-past-simple')
  AND order_index = 1;

-- Lesson 1: Past Simple — block 2
UPDATE theory_blocks SET content_ru =
$$**Неправильные глаголы** — нужно выучить:
- go → went (шёл), come → came (пришёл), see → saw (видел), eat → ate (ел), have → had (было)

**Отрицание:** Subject + **didn't** + глагол в начальной форме
- I **didn't go** to school yesterday. (Я не ходил в школу вчера.)

**Вопрос:** **Did** + subject + глагол?
- **Did** you see that film? — Yes, I **did**. / No, I **didn't**.

**Was / Were** (глагол to be в прошедшем):
- I/He/She/It **was** (был/а) ↔ You/We/They **were** (были)$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-past-simple')
  AND order_index = 2;

-- Lesson 2: Past Continuous — block 1
UPDATE theory_blocks SET content_ru =
$$**Прошедшее продолжённое время** — действие, которое *происходило* в определённый момент в прошлом.

**Форма:** was/were + глагол**-ing**
- I **was sleeping** at 10 PM. (Я спал в 10 вечера.)
- They **were watching** TV when I arrived. (Они смотрели ТВ, когда я пришёл.)

**Когда использовать:**
1. Действие, происходившее в конкретный момент прошлого: *At 7 AM she was having breakfast.*
2. Фон для события в Past Simple: *I was walking home when it started to rain.*$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-past-continuous')
  AND order_index = 1;

-- Lesson 2: Past Continuous — block 2
UPDATE theory_blocks SET content_ru =
$$**Отрицание:** was/were + **not** + V-ing
- He **wasn't listening** to me. (Он меня не слушал.)

**Вопрос:** Was/Were + subject + V-ing?
- **Were** you sleeping? — Yes, I was. / No, I wasn't.

**When / While:**
- **When** — перед коротким завершённым действием (Past Simple): *I was cooking **when** she called.*
- **While** — перед продолжающимся действием (Past Continuous): ***While** I was cooking, she called.*$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-past-continuous')
  AND order_index = 2;

-- Lesson 3: Future: Will — block 1
UPDATE theory_blocks SET content_ru =
$$**Will** используется для:
1. **Предсказаний** (что-то произойдёт): *It will rain tomorrow.* (Завтра будет дождь.)
2. **Спонтанных решений** (принятых в момент речи): *The phone is ringing. I'll get it!* (Я отвечу!)
3. **Обещаний и предложений**: *I'll help you.* (Я тебе помогу.)

**Форма:** Subject + **will** + глагол (одинаково для всех лиц, без изменений)
Сокращение: **'ll** → I'll, you'll, he'll, she'll, we'll, they'll$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-future-will')
  AND order_index = 1;

-- Lesson 3: Future: Will — block 2
UPDATE theory_blocks SET content_ru =
$$**Отрицание:** Subject + **won't** (will not) + глагол
- She **won't come** to the party. (Она не придёт на вечеринку.)

**Вопрос:** **Will** + subject + глагол?
- **Will** it snow tomorrow? — Yes, it will. / No, it won't.

**Will vs Going to:**
- **Will** → спонтанное решение / предсказание без видимых признаков
- **Going to** → запланированное решение / предсказание с очевидными признаками$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-future-will')
  AND order_index = 2;

-- Lesson 4: Be Going To — block 1
UPDATE theory_blocks SET content_ru =
$$**Be Going To** используется для:
1. **Намерений и планов** (решение принято заранее):
   - *I'm going to study medicine.* (Я собираюсь изучать медицину.)
2. **Предсказаний на основе видимых признаков:**
   - *Look at those clouds! It's going to rain.* (Смотри на тучи — будет дождь!)

**Форма:** am/is/are + **going to** + глагол
- I **am going to** visit Paris next summer.$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-be-going-to')
  AND order_index = 1;

-- Lesson 4: Be Going To — block 2
UPDATE theory_blocks SET content_ru =
$$**Отрицание:** am/is/are + **not going to** + глагол
- I **am not going to** eat fast food anymore. (Я больше не буду есть фастфуд.)

**Вопрос:** Am/Is/Are + subject + **going to** + глагол?
- **Are** you **going to** watch the game tonight?
  → Yes, I am. / No, I'm not.

**Сокращения:** I'm, he's, she's, we're, they're going to...$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-be-going-to')
  AND order_index = 2;

-- Lesson 5: Present Continuous for Future — block 1
UPDATE theory_blocks SET content_ru =
$$**Настоящее продолжённое для будущего** — для **заранее договорённых мероприятий** (встреч, бронирований, конкретных запланированных событий).

- *I'm meeting Anna at 3 PM tomorrow.* (Я встречаюсь с Анной в 15:00 — уже договорились.)
- *We're flying to London on Friday.* (Мы летим в Лондон в пятницу — билеты куплены.)

**Форма:** am/is/are + V-ing (та же форма, что и настоящее продолжённое, но с указанием будущего времени)$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-present-continuous-future')
  AND order_index = 1;

-- Lesson 5: Present Continuous for Future — block 2
UPDATE theory_blocks SET content_ru =
$$**Сравнение форм будущего времени:**
| Форма | Использование | Пример |
|-------|---------------|--------|
| Will | Спонтанное решение / обещание | I'll call you later. |
| Going to | Намерение / план | I'm going to learn Spanish. |
| Present Continuous | Конкретная договорённость | I'm having lunch with Tom tomorrow. |

⚠️ Всегда используйте выражение времени, чтобы показать, что речь идёт о будущем.$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-present-continuous-future')
  AND order_index = 2;

-- Lesson 6: Comparatives & Superlatives — block 1
UPDATE theory_blocks SET content_ru =
$$**Сравнительная степень** — сравниваем два предмета:
- Короткие прилагательные (1 слог): добавить **-er** + than
  - tall → **taller** than (выше, чем), fast → **faster** than (быстрее, чем)
- Прилагательные на -e: добавить **-r** → nice → **nicer** than
- Краткая гласная + согласная: удвоить → big → **bigger** than
- Длинные прилагательные (2+ слога): **more** + прилагательное + than
  - expensive → **more expensive** than (дороже, чем)$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-comparatives-superlatives')
  AND order_index = 1;

-- Lesson 6: Comparatives & Superlatives — block 2
UPDATE theory_blocks SET content_ru =
$$**Превосходная степень** — сравниваем три и более предметов (используем **the**):
- Короткие: **the** + прилагательное + **-est** → tall → **the tallest** (самый высокий)
- Длинные: **the most** + прилагательное → **the most expensive** (самый дорогой)

**Исключения — нужно запомнить:**
| Прилагательное | Сравнительная | Превосходная |
|----------------|---------------|--------------|
| good (хороший) | better (лучше) | the best (лучший) |
| bad (плохой) | worse (хуже) | the worst (худший) |
| far (далёкий) | farther/further | the farthest/furthest |$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-comparatives-superlatives')
  AND order_index = 2;

-- Lesson 7: Much, Many, A Lot Of — block 1
UPDATE theory_blocks SET content_ru =
$$**Much, Many, A lot of** — для выражения большого количества:

| Слово | Используется с | Пример |
|-------|----------------|--------|
| **Much** | Неисчисляемые (в вопросах/отрицаниях) | How much milk? / Not much time. |
| **Many** | Исчисляемые во мн.ч. (в вопросах/отрицаниях) | How many people? / Not many cars. |
| **A lot of** | Оба типа (в утверждениях) | A lot of money. / A lot of people. |$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-much-many-a-lot-of')
  AND order_index = 1;

-- Lesson 7: Much, Many, A Lot Of — block 2
UPDATE theory_blocks SET content_ru =
$$**Lots of** = A lot of (разговорный вариант):
- *There are **lots of** things to do here.*

**How much / How many** — вопросы о количестве:
- **How much** does it cost? (Сколько это стоит?)
- **How many** students are in the class? (Сколько студентов в классе?)

⚠️ Частые ошибки:
- ❌ I have many homework. → ✅ I have **a lot of** homework. *(неисчисляемое)*
- ❌ How much brothers? → ✅ How **many** brothers? *(исчисляемое)*$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-much-many-a-lot-of')
  AND order_index = 2;

-- Lesson 8: A Few, A Little, Enough — block 1
UPDATE theory_blocks SET content_ru =
$$**A few / A little** — небольшое количество:

| Слово | Используется с | Значение | Пример |
|-------|----------------|----------|--------|
| **A few** | Исчисляемые | несколько (позитивно) | I have **a few** friends. |
| **A little** | Неисчисляемые | немного (позитивно) | I have **a little** money. |
| **Few** | Исчисляемые | почти не (негативно) | **Few** people know this. |
| **Little** | Неисчисляемые | почти нет (негативно) | There is **little** hope. |$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-a-few-a-little-enough')
  AND order_index = 1;

-- Lesson 8: A Few, A Little, Enough — block 2
UPDATE theory_blocks SET content_ru =
$$**Enough** (достаточно) — правильное/достаточное количество:
- Прилагательное + **enough**: *Is the coffee hot **enough**?* (Кофе достаточно горячий?)
- **Enough** + существительное: *Do we have **enough** time?* (У нас достаточно времени?)
- **Not enough** (недостаточно): *There isn't **enough** bread.*

**Too** (слишком) — больше, чем нужно:
- *This coffee is **too** hot to drink.* (Кофе слишком горячий, чтобы пить.)

**Enough** стоит ПОСЛЕ прилагательного: *hot **enough*** (не *enough hot*)$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-a-few-a-little-enough')
  AND order_index = 2;

-- Lesson 9: Must, Have To, Should — block 1
UPDATE theory_blocks SET content_ru =
$$**Must / Have to** — обязательство:
- **Must** — личная необходимость (говорящий считает важным):
  - *I **must** remember to call her.* (Я должен ей позвонить — сам так решил.)
- **Have to** — внешняя обязанность (правила, обстоятельства):
  - *I **have to** wear a uniform at work.* (Правило компании.)

**Don't have to** — необязательно (нет принуждения):
- *You **don't have to** come if you are busy.* (Можешь не приходить — это необязательно.)

**Mustn't** — запрет (категорически нельзя):
- *You **mustn't** smoke in here.*$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-must-have-to-should')
  AND order_index = 1;

-- Lesson 9: Must, Have To, Should — block 2
UPDATE theory_blocks SET content_ru =
$$**Should / Shouldn't** — совет и рекомендация:
- **Should** → хорошая идея: *You **should** see a doctor.* (Тебе стоит обратиться к врачу.)
- **Shouldn't** → плохая идея: *You **shouldn't** eat so much sugar.*

| Модальный | Значение | Пример |
|-----------|----------|--------|
| must | сильное обязательство (личное) | I must finish this. |
| have to | внешняя обязанность | She has to work Saturdays. |
| should | совет | You should sleep more. |
| mustn't | запрет | You mustn't be late. |
| don't have to | нет обязательства | We don't have to hurry. |$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-must-have-to-should')
  AND order_index = 2;

-- Lesson 10: Present Perfect Introduction — block 1
UPDATE theory_blocks SET content_ru =
$$**Present Perfect** — связывает прошлое с настоящим.

**Форма:** have/has + **причастие прошедшего времени (V3)**
- I/You/We/They **have seen** (сокращённо: I've seen)
- He/She/It **has seen** (сокращённо: He's seen)

**Основное применение: жизненный опыт** — действие произошло в неопределённый момент до сейчас.
- *I **have visited** Paris.* (Я бывал в Париже — когда-то в жизни.)
- *She **has never eaten** sushi.* (Она никогда не пробовала суши.)

**ever** (когда-нибудь) — в вопросах; **never** (никогда) — в утверждениях$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-present-perfect-intro')
  AND order_index = 1;

-- Lesson 10: Present Perfect Introduction — block 2
UPDATE theory_blocks SET content_ru =
$$**Отрицание:** have/has + **not** + причастие
- I **haven't** seen that film. (Я не видел этот фильм.)
- She **hasn't** tried sushi. (Она не пробовала суши.)

**Вопрос:** Have/Has + subject + причастие?
- **Have** you **ever** met a famous person? → Yes, I have. / No, I haven't.

**Неправильные причастия (V3) — нужно запомнить:**
- go → gone/been, see → seen, eat → eaten
- do → done, make → made, take → taken
- write → written, give → given, speak → spoken$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-present-perfect-intro')
  AND order_index = 2;

-- Lesson 11: Present Perfect vs Past Simple — block 1
UPDATE theory_blocks SET content_ru =
$$**Present Perfect vs Past Simple:**

| Present Perfect | Past Simple |
|-----------------|-------------|
| Жизненный опыт (время не указано) | Конкретное завершённое время |
| *I have visited Rome.* (Я бывал в Риме.) | *I visited Rome in 2019.* (Я был в Риме в 2019.) |
| Связан с настоящим | Полностью в прошлом |
| ever, never, already, yet | yesterday, last year, in 2020, ago |

Ключевое правило: если есть конкретное время (yesterday, in 2020) → **Past Simple**.$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-present-perfect-vs-past')
  AND order_index = 1;

-- Lesson 11: Present Perfect vs Past Simple — block 2
UPDATE theory_blocks SET content_ru =
$$**Маркеры времени:**
- **Present Perfect:** ever, never, already (уже), yet (ещё/уже), just (только что), recently (недавно)
- **Past Simple:** yesterday (вчера), last week (на прошлой неделе), in 2020, two years ago, when I was young

**Примеры:**
- *I've **already** eaten.* (PP — результат важен сейчас)
- *I ate at 7 PM.* (PS — конкретное время)

⚠️ Нельзя использовать конкретное прошедшее время с Present Perfect:
- ❌ I have seen him yesterday. → ✅ I **saw** him yesterday.$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-present-perfect-vs-past')
  AND order_index = 2;

-- Lesson 12: Verb Patterns — block 1
UPDATE theory_blocks SET content_ru =
$$**Глагольные модели** — одни глаголы требуют **-ing**, другие — **to + инфинитив**.

**Глагол + -ing (герундий):**
- enjoy, love, like, hate, mind, finish, stop, miss, suggest
- *I **enjoy swimming**.* (Мне нравится плавать.)

**Глагол + to + инфинитив:**
- want, need, hope, decide, plan, forget, learn, promise, refuse
- *I **want to travel**.* (Я хочу путешествовать.)$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-verb-patterns')
  AND order_index = 1;

-- Lesson 12: Verb Patterns — block 2
UPDATE theory_blocks SET content_ru =
$$**Глаголы с ОБЕИМИ формами (одинаковый смысл):**
- like, love, hate + -ing или to + inf: *I like cooking. / I like to cook.*

**Глаголы с ОБЕИМИ формами (разный смысл):**
- **stop + -ing** = прекратить действие: *She stopped smoking.* (Она бросила курить.)
- **stop + to inf** = остановиться, чтобы: *She stopped to smoke.* (Остановилась, чтобы покурить.)
- **remember + -ing** = вспомнить о прошлом: *I remember meeting him.*
- **remember + to inf** = не забыть сделать: *Remember to call me.*

⚠️ Запоминайте глагольную модель вместе с самим глаголом при изучении словаря.$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-verb-patterns')
  AND order_index = 2;

-- Lesson 13: Adverbs of Manner — block 1
UPDATE theory_blocks SET content_ru =
$$**Наречия образа действия** описывают **как** выполняется действие.

**Образование:** прилагательное + **-ly**
- quick → **quickly** (быстро), careful → **carefully** (осторожно), slow → **slowly** (медленно)

**Правила написания:**
- Оканчивается на -y: y→i+ly → *happy → happily, angry → angrily*
- Оканчивается на -le: e→y → *gentle → gently, simple → simply*
- Оканчивается на -ic: +ally → *basic → basically*

**Исключения:** good → **well**, fast → **fast**, hard → **hard**, early → **early**$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-adverbs-manner')
  AND order_index = 1;

-- Lesson 13: Adverbs of Manner — block 2
UPDATE theory_blocks SET content_ru =
$$**Место наречий в предложении:**
- Обычно **после** глагола (или глагола + дополнения):
  - *She speaks **quietly**.* (Она говорит тихо.)
  - *He drives the car **carefully**.*
- **Перед** прилагательным или другим наречием:
  - *She is **incredibly** smart.* (Она невероятно умна.)

⚠️ Частые ошибки:
- ❌ She plays good. → ✅ She plays **well**.
- ❌ He spoke very quick. → ✅ He spoke very **quickly**.
- ❌ She works hardly. → ✅ She works **hard**. (hardly = почти не)$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-adverbs-manner')
  AND order_index = 2;

-- Lesson 14: First Conditional — block 1
UPDATE theory_blocks SET content_ru =
$$**Первый условный тип** — реальные, возможные условия в будущем.

**Структура:** If + **Present Simple** ... **will** + глагол
- *If it **rains** tomorrow, I **will** stay at home.* (Если завтра пойдёт дождь, я останусь дома.)
- *If you **study** hard, you **will** pass the exam.* (Если будешь усердно учиться, сдашь экзамен.)

Придаточное if-условие может стоять первым или вторым:
- Запятая, если if-предложение идёт первым: *If..., will...*
- Нет запятой, если главное предложение первое: *...will... if...*$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-first-conditional')
  AND order_index = 1;

-- Lesson 14: First Conditional — block 2
UPDATE theory_blocks SET content_ru =
$$**Варианты с другими модальными глаголами:**
- *If you are tired, you **can** go to bed.* (можете)
- *If she calls, **tell** her I'm busy.* (повелительное наклонение)
- *If they arrive late, we **might** start without them.* (возможно)

**Частые ошибки:**
- ❌ If it **will** rain, I will stay home. → ✅ If it **rains**, I will stay home.
  *(После if **никогда** не используется will!)*

**unless** = if not (если не):
- *Unless you hurry, you will miss the train.* (= If you don't hurry, you will miss the train.)$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-first-conditional')
  AND order_index = 2;

-- Lesson 15: Infinitive of Purpose — block 1
UPDATE theory_blocks SET content_ru =
$$**Инфинитив цели** — **to + глагол** объясняет **зачем / с какой целью** мы что-то делаем.

- *I went to the shop **to buy** milk.* (Я пошёл в магазин, чтобы купить молоко.)
- *She is studying **to pass** her exam.* (Она учится, чтобы сдать экзамен.)
- *He called me **to ask** for help.* (Он позвонил мне, чтобы попросить помощи.)

**In order to** — более формальный вариант с тем же значением.

⚠️ НЕ используйте *for + глагол*:
- ❌ I went **for buy** milk. → ✅ I went **to buy** milk.$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-infinitive-purpose')
  AND order_index = 1;

-- Lesson 15: Infinitive of Purpose — block 2
UPDATE theory_blocks SET content_ru =
$$**Отрицательный инфинитив цели:** not to / in order not to
- *I whispered **not to** wake the baby.* (чтобы не разбудить ребёнка)
- *She left early **in order not to** miss the train.*

**For + существительное** — правильно (цель с существительным, не с глаголом):
- *This knife is used **for** cutting bread.* ✅
- *I go to the gym **for** exercise.* ✅

**Вопросы:** What do you use it **for**? / What did you go there **for**?
- *What did you go to the library **for**? — **To** return some books.*$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-infinitive-purpose')
  AND order_index = 2;

-- Lesson 16: Too / Enough — block 1
UPDATE theory_blocks SET content_ru =
$$**Too** (слишком) — больше, чем нужно (негативный смысл):
- **too** + прилагательное: *This coffee is **too** hot to drink.* (Кофе слишком горячий.)
- **too** + наречие: *He drives **too** fast.* (Он едет слишком быстро.)
- **too many** + исчисляемое: *There are **too many** cars.* (Слишком много машин.)
- **too much** + неисчисляемое: *I had **too much** food.* (Я съел слишком много.)

**Enough** (достаточно) — нужное количество:
- Прилагательное + **enough**: *hot **enough*** / **enough** + существительное: ***enough** time*$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-too-enough')
  AND order_index = 1;

-- Lesson 16: Too / Enough — block 2
UPDATE theory_blocks SET content_ru =
$$**Not enough** — меньше, чем нужно (негативно):
- *There isn't **enough** food for everyone.* (Еды недостаточно.)
- *She's not old **enough** to drive.* (Она недостаточно взрослая.)

**Конструкция: too/enough + to + инфинитив**
- *This bag is **too heavy** to carry.* (Сумка слишком тяжёлая, чтобы нести.)
- *She is **tall enough** to reach the shelf.* (Она достаточно высокая.)

⚠️ Порядок слов:
- **Too** ПЕРЕД прилагательным: *too expensive*
- **Enough** ПОСЛЕ прилагательного: *good enough* (НЕ *enough good*)
- **Enough** ПЕРЕД существительным: *enough time* (НЕ *time enough*)$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-too-enough')
  AND order_index = 2;

-- Lesson 17: Basic Relative Clauses — block 1
UPDATE theory_blocks SET content_ru =
$$**Определительные придаточные предложения** добавляют информацию о существительном.

**Who** — для людей:
- *The man **who** lives next door is a doctor.* (Мужчина, который живёт по соседству, врач.)

**Which** — для предметов и животных:
- *I lost the book **which** you gave me.* (Я потерял книгу, которую ты мне дал.)

**That** — для людей ИЛИ предметов (разговорный вариант):
- *The girl **that** called is my sister.*
- *The film **that** we watched was amazing.*$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-relative-clauses')
  AND order_index = 1;

-- Lesson 17: Basic Relative Clauses — block 2
UPDATE theory_blocks SET content_ru =
$$- **Where** — для мест: *the café **where** I met her* (кафе, где я с ней познакомился)
- **Whose** — для притяжательности: *the student **whose** bag was stolen* (студент, у которого украли сумку)

⚠️ **Определительные vs Неопределительные придаточные:**
- Определительные (без запятых) — необходимая информация:
  - *The man **who** lives next door is a doctor.*
- Неопределительные (с запятыми) — дополнительная информация:
  - *My brother, **who** lives in Paris, is a chef.*$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-relative-clauses')
  AND order_index = 2;

-- Lesson 18: Everyday Requests — block 1
UPDATE theory_blocks SET content_ru =
$$**Вежливые просьбы** (от менее к более вежливым):
- **Can** I / you...? — неформально: *Can you open the window?* (Откроешь окно?)
- **Could** I / you...? — вежливее: *Could you help me, please?* (Не могли бы вы помочь?)
- **May** I...? — официально: *May I leave early today?* (Могу ли я уйти пораньше?)
- **Would you mind** + V-ing? — очень вежливо: *Would you mind closing the door?*

**Предложения:**
- **Would you like** + сущ./инфинитив: *Would you like a coffee?* (Хотите кофе?)$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-everyday-requests')
  AND order_index = 1;

-- Lesson 18: Everyday Requests — block 2
UPDATE theory_blocks SET content_ru =
$$**Ответ на просьбы:**
- Принять: *Of course! / Certainly! / Sure! / No problem!* (Конечно! / Без проблем!)
- Вежливо отказать: *I'm sorry, I'm afraid I can't.* (Извините, боюсь, не смогу.)

**Ответ на "Would you mind...?":**
- Принять: *Not at all. / Of course not. / No, go ahead.* (Нисколько. / Конечно нет.)
  *(mind = возражать, поэтому "not at all" = да, сделаю)*
- Отказать: *I'm sorry, I'd rather you didn't.*

**В кафе/ресторане:**
- *I'd like a coffee, please.* (Мне кофе, пожалуйста.)
- *Could I have the menu, please?* (Можно мне меню?)$$
WHERE lesson_id = (SELECT id FROM lessons WHERE slug = 'a2-everyday-requests')
  AND order_index = 2;
