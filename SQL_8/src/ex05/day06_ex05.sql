
COMMENT ON TABLE person_discounts 
IS 'Эта таблица хранит информацию о персональных скидках для клиентов в различных пиццериях в зависимосии от количества их посещений.';

COMMENT ON COLUMN person_discounts.id 
IS 'Уникальный идентификатор записи о скидке (первичный ключ).';

COMMENT ON COLUMN person_discounts.person_id 
IS 'Идентификатор клиента, которому предоставляется скидка. Ссылается на таблицу person.';

COMMENT ON COLUMN person_discounts.pizzeria_id 
IS 'Идентификатор пиццерии, которая предоставляет скидку. Ссылается на таблицу pizzeria.';

COMMENT ON COLUMN person_discounts.discount
IS 'Размер скидки в процентах в конкретной пиццерии для конкретного клиента.';