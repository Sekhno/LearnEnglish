-- ============================================================
-- V9: Add category fields to vocabulary_entries + seed
--     Numbers and Days/Months categories
-- ============================================================

ALTER TABLE vocabulary_entries
    ADD COLUMN IF NOT EXISTS category   VARCHAR(50),
    ADD COLUMN IF NOT EXISTS subcategory VARCHAR(100),
    ADD COLUMN IF NOT EXISTS sort_order  INTEGER DEFAULT 0;

CREATE INDEX IF NOT EXISTS idx_vocab_category ON vocabulary_entries(category);

-- ============================================================
-- NUMBERS – Cardinal
-- ============================================================
INSERT INTO vocabulary_entries (word, ipa, translation, level_code, category, subcategory, sort_order, examples) VALUES
('zero',      'ˈzɪərəʊ',       'ноль',            'A1', 'numbers', 'Cardinal Numbers',  0,  '["Zero degrees – freezing!","My score was zero."]'),
('one',       'wʌn',            'один',            'A1', 'numbers', 'Cardinal Numbers',  1,  '["I have one brother.","One coffee, please."]'),
('two',       'tuː',            'два',             'A1', 'numbers', 'Cardinal Numbers',  2,  '["Two tickets, please.","I have two cats."]'),
('three',     'θriː',           'три',             'A1', 'numbers', 'Cardinal Numbers',  3,  '["Three days a week.","She has three children."]'),
('four',      'fɔː',            'четыре',          'A1', 'numbers', 'Cardinal Numbers',  4,  '["Four seasons in a year.","I wake up at four."]'),
('five',      'faɪv',           'пять',            'A1', 'numbers', 'Cardinal Numbers',  5,  '["Five fingers on a hand.","Give me five!"]'),
('six',       'sɪks',           'шесть',           'A1', 'numbers', 'Cardinal Numbers',  6,  '["Six days of the week.","There are six apples."]'),
('seven',     'ˈsevən',         'семь',            'A1', 'numbers', 'Cardinal Numbers',  7,  '["Seven days in a week.","Lucky number seven."]'),
('eight',     'eɪt',            'восемь',          'A1', 'numbers', 'Cardinal Numbers',  8,  '["Eight hours of sleep.","An octopus has eight arms."]'),
('nine',      'naɪn',           'девять',          'A1', 'numbers', 'Cardinal Numbers',  9,  '["Nine lives of a cat.","The meeting is at nine."]'),
('ten',       'ten',            'десять',          'A1', 'numbers', 'Cardinal Numbers',  10, '["Ten fingers and ten toes.","Count to ten."]'),
('eleven',    'ɪˈlevən',        'одиннадцать',     'A1', 'numbers', 'Cardinal Numbers',  11, '["Eleven players in a football team.","It is eleven o clock."]'),
('twelve',    'twelv',          'двенадцать',      'A1', 'numbers', 'Cardinal Numbers',  12, '["Twelve months in a year.","A dozen is twelve."]'),
('thirteen',  'ˌθɜːˈtiːn',     'тринадцать',      'A1', 'numbers', 'Cardinal Numbers',  13, '["She is thirteen years old.","Thirteen is unlucky for some."]'),
('fourteen',  'ˌfɔːˈtiːn',     'четырнадцать',    'A1', 'numbers', 'Cardinal Numbers',  14, '["He is fourteen.","Fourteen days in two weeks."]'),
('fifteen',   'ˌfɪfˈtiːn',     'пятнадцать',      'A1', 'numbers', 'Cardinal Numbers',  15, '["Fifteen minutes of fame.","There are fifteen students."]'),
('sixteen',   'ˌsɪksˈtiːn',    'шестнадцать',     'A1', 'numbers', 'Cardinal Numbers',  16, '["Sweet sixteen.","Sixteen pieces in chess."]'),
('seventeen', 'ˌsevənˈtiːn',   'семнадцать',      'A1', 'numbers', 'Cardinal Numbers',  17, '["Seventeen is a prime number.","She turned seventeen today."]'),
('eighteen',  'ˌeɪˈtiːn',      'восемнадцать',    'A1', 'numbers', 'Cardinal Numbers',  18, '["Eighteen is an adult age.","Eighteen holes of golf."]'),
('nineteen',  'ˌnaɪnˈtiːn',    'девятнадцать',    'A1', 'numbers', 'Cardinal Numbers',  19, '["Nineteen students in the class.","Nineteen ninety-nine."]'),
('twenty',    'ˈtwenti',        'двадцать',        'A1', 'numbers', 'Cardinal Numbers',  20, '["Twenty dollars.","Twenty questions."]'),
('thirty',    'ˈθɜːti',         'тридцать',        'A1', 'numbers', 'Cardinal Numbers',  30, '["She is thirty years old.","Thirty days in September."]'),
('forty',     'ˈfɔːti',         'сорок',           'A1', 'numbers', 'Cardinal Numbers',  40, '["Forty students.","Ali Baba and forty thieves."]'),
('fifty',     'ˈfɪfti',         'пятьдесят',       'A1', 'numbers', 'Cardinal Numbers',  50, '["Fifty percent.","A fifty-dollar bill."]'),
('sixty',     'ˈsɪksti',        'шестьдесят',      'A1', 'numbers', 'Cardinal Numbers',  60, '["Sixty seconds in a minute.","Sixty kilometres per hour."]'),
('seventy',   'ˈsevənti',       'семьдесят',       'A1', 'numbers', 'Cardinal Numbers',  70, '["Seventy years old.","Page seventy."]'),
('eighty',    'ˈeɪti',          'восемьдесят',     'A1', 'numbers', 'Cardinal Numbers',  80, '["Eighty kilometres.","She is eighty years old."]'),
('ninety',    'ˈnaɪnti',        'девяносто',       'A1', 'numbers', 'Cardinal Numbers',  90, '["Ninety degrees.","Ninety minutes."]'),
('hundred',   'ˈhʌndrəd',       'сто',             'A1', 'numbers', 'Cardinal Numbers',  100,'["One hundred people.","A hundred dollars."]'),
('thousand',  'ˈθaʊzənd',       'тысяча',          'A1', 'numbers', 'Cardinal Numbers',  101,'["One thousand years.","A thousand thanks."]'),
('million',   'ˈmɪljən',        'миллион',         'A1', 'numbers', 'Cardinal Numbers',  102,'["A million stars.","One million dollars."]');

-- ============================================================
-- NUMBERS – Ordinal
-- ============================================================
INSERT INTO vocabulary_entries (word, ipa, translation, level_code, category, subcategory, sort_order, examples) VALUES
('first',       'fɜːst',          'первый / первая',   'A1', 'numbers', 'Ordinal Numbers', 1,  '["She is first in line.","My first day at school."]'),
('second',      'ˈsekənd',        'второй / вторая',   'A1', 'numbers', 'Ordinal Numbers', 2,  '["The second floor.","Second place."]'),
('third',       'θɜːd',           'третий / третья',   'A1', 'numbers', 'Ordinal Numbers', 3,  '["Third time lucky.","The third chapter."]'),
('fourth',      'fɔːθ',           'четвёртый',         'A1', 'numbers', 'Ordinal Numbers', 4,  '["The fourth of July.","Fourth place."]'),
('fifth',       'fɪfθ',           'пятый',             'A1', 'numbers', 'Ordinal Numbers', 5,  '["The fifth lesson.","Fifth Avenue."]'),
('sixth',       'sɪksθ',          'шестой',            'A1', 'numbers', 'Ordinal Numbers', 6,  '["The sixth sense.","Sixth grade."]'),
('seventh',     'ˈsevənθ',        'седьмой',           'A1', 'numbers', 'Ordinal Numbers', 7,  '["The seventh day.","Seventh heaven."]'),
('eighth',      'eɪtθ',           'восьмой',           'A1', 'numbers', 'Ordinal Numbers', 8,  '["The eighth wonder.","Eighth grade."]'),
('ninth',       'naɪnθ',          'девятый',           'A1', 'numbers', 'Ordinal Numbers', 9,  '["The ninth month.","Cloud nine."]'),
('tenth',       'tenθ',           'десятый',           'A1', 'numbers', 'Ordinal Numbers', 10, '["The tenth anniversary.","Tenth floor."]'),
('eleventh',    'ɪˈlevənθ',       'одиннадцатый',      'A1', 'numbers', 'Ordinal Numbers', 11, '["The eleventh hour.","Eleventh of November."]'),
('twelfth',     'twelfθ',         'двенадцатый',       'A1', 'numbers', 'Ordinal Numbers', 12, '["The twelfth night.","December twelfth."]'),
('twentieth',   'ˈtwentiəθ',      'двадцатый',         'A1', 'numbers', 'Ordinal Numbers', 20, '["The twentieth century.","March twentieth."]'),
('thirtieth',   'ˈθɜːtiəθ',       'тридцатый',         'A1', 'numbers', 'Ordinal Numbers', 30, '["The thirtieth birthday.","April thirtieth."]'),
('hundredth',   'ˈhʌndrədθ',      'сотый',             'A1', 'numbers', 'Ordinal Numbers', 100,'["The hundredth visitor.","For the hundredth time."]');

-- ============================================================
-- DAYS & MONTHS – Days of the Week
-- ============================================================
INSERT INTO vocabulary_entries (word, ipa, translation, level_code, category, subcategory, sort_order, examples) VALUES
('Monday',    'ˈmʌndeɪ',   'Понедельник', 'A1', 'days-months', 'Days of the Week', 1, '["The meeting is on Monday.","Monday morning."]'),
('Tuesday',   'ˈtjuːzdeɪ', 'Вторник',     'A1', 'days-months', 'Days of the Week', 2, '["See you on Tuesday.","Tuesday is my gym day."]'),
('Wednesday', 'ˈwenzdeɪ',  'Среда',       'A1', 'days-months', 'Days of the Week', 3, '["We have class on Wednesday.","Wednesday afternoon."]'),
('Thursday',  'ˈθɜːzdeɪ',  'Четверг',     'A1', 'days-months', 'Days of the Week', 4, '["Dinner on Thursday.","Thursday evening."]'),
('Friday',    'ˈfraɪdeɪ',  'Пятница',     'A1', 'days-months', 'Days of the Week', 5, '["Friday night.","Thank God it is Friday!"]'),
('Saturday',  'ˈsætədeɪ',  'Суббота',     'A1', 'days-months', 'Days of the Week', 6, '["Saturday morning.","I sleep in on Saturday."]'),
('Sunday',    'ˈsʌndeɪ',   'Воскресенье', 'A1', 'days-months', 'Days of the Week', 7, '["Sunday lunch.","We rest on Sunday."]');

-- ============================================================
-- DAYS & MONTHS – Months
-- ============================================================
INSERT INTO vocabulary_entries (word, ipa, translation, level_code, category, subcategory, sort_order, examples) VALUES
('January',   'ˈdʒænjuəri',  'Январь',   'A1', 'days-months', 'Months',  1,  '["January is the first month.","It snows in January."]'),
('February',  'ˈfebruəri',   'Февраль',  'A1', 'days-months', 'Months',  2,  '["February has 28 days.","Valentine''s Day is in February."]'),
('March',     'mɑːtʃ',       'Март',     'A1', 'days-months', 'Months',  3,  '["Spring starts in March.","My birthday is in March."]'),
('April',     'ˈeɪprəl',     'Апрель',   'A1', 'days-months', 'Months',  4,  '["April showers bring May flowers.","April Fools'' Day."]'),
('May',       'meɪ',         'Май',      'A1', 'days-months', 'Months',  5,  '["The park is beautiful in May.","May the first."]'),
('June',      'dʒuːn',       'Июнь',     'A1', 'days-months', 'Months',  6,  '["Summer begins in June.","June is warm."]'),
('July',      'dʒuˈlaɪ',     'Июль',     'A1', 'days-months', 'Months',  7,  '["The Fourth of July.","July is the hottest month."]'),
('August',    'ˈɔːɡəst',     'Август',   'A1', 'days-months', 'Months',  8,  '["We go on holiday in August.","August is very hot."]'),
('September', 'sepˈtembə',   'Сентябрь', 'A1', 'days-months', 'Months',  9,  '["School starts in September.","September is autumn."]'),
('October',   'ɒkˈtəʊbə',    'Октябрь',  'A1', 'days-months', 'Months',  10, '["Halloween is in October.","October leaves are red."]'),
('November',  'nəʊˈvembə',   'Ноябрь',   'A1', 'days-months', 'Months',  11, '["November is cold.","My exam is in November."]'),
('December',  'dɪˈsembə',    'Декабрь',  'A1', 'days-months', 'Months',  12, '["Christmas is in December.","December is festive."]');
