Область:
         Кофетерий: Сатегория, евенты(нг и тд), Эксклюзивы(во время евентов), Ордер, Продукт, ПродуктОрдер(Связь ордера и продуктов), Роль, Стол, СтолОрдер(связь столиков и поьзователя), Пользователь.

Структура:
         bin/
            dart_db.dart -- основной файл запуска
         lib/ -- классы 
             input.dart -- обертка для ввода
             DataBase/     -- классы взаимодействия с бд
                      ModelBase.dart    -- наследуесый всеми моделями
                      sqlLiteRepo.dart  -- создание таблиц бд, 
                      Models/ -- Модели под каждую таблицу с конструкторами
                           Models... -- файлы
                           Validation/ -- Аннотации для валидации
                                    Validation... -- файлы
                      Repositories/ -- Файлы хранящие строки для взаимодействия с бд
                           Repos... -- файлы

Валидации:
         MinLenght 
         notNull

Тесты:            00:00 +3: All tests passed!
         Sucsess user test - ValidData
         Failed user test - MinLenght
         Failed user test - notNull