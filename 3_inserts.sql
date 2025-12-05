insert into clients values (4, 'Смирнов Алексей Иванович', 'Россия, Москва, г. Москва', to_date('12.05.1985','DD.MM.YYYY'),
                           'Россия, Москва, ул. Ленина, д. 10', '1111 222222, выдан ОВД г. Москва, 10.06.2010');
insert into clients values (5, 'Кузнецова Мария Сергеевна', 'Россия, Санкт-Петербург, г. СПб', to_date('07.07.1990','DD.MM.YYYY'),
                           'Россия, Санкт-Петербург, ул. Невский, д. 20', '3333 444444, выдан ОВД г. СПб, 15.05.2012');
insert into clients values (6, 'Воронов Денис Петрович', 'Россия, Тверская обл., г. Тверь', to_date('20.02.1980','DD.MM.YYYY'),
                           'Россия, Тверская обл., г. Тверь, ул. Свердлова, д. 2', '7777 888888, выдан ОВД г. Тверь, 22.03.2008');
insert into clients values (7, 'Никитина Ольга Владимировна', 'Россия, Калининградская обл., г. Калининград', to_date('15.11.1978','DD.MM.YYYY'),
                           'Россия, Калининградская обл., г. Калининград, ул. Озёрная, д. 5', '9999 000000, выдан ОВД г. Калининград, 12.01.2009');

insert into products values (4, 2, 'Депозитный договор со Смирновым А.И.', 4, to_date('01.02.2020','DD.MM.YYYY'), null);
insert into products values (5, 1, 'Кредитный договор с Кузнецовой М.С.', 5, to_date('01.03.2019','DD.MM.YYYY'), null);
insert into products values (6, 1, 'Кредитный договор с Вороновым Д.П.', 6, to_date('01.01.2018','DD.MM.YYYY'), null);
insert into products values (7, 3, 'Карточный договор с Никитиной О.В.', 7, to_date('01.04.2016','DD.MM.YYYY'), null);


insert into accounts values (4, 'Депозитный счет для Смирнова А.И.', 25000, 4, to_date('01.02.2020','DD.MM.YYYY'), null, 4, '42301810400000000004');
insert into accounts values (5, 'Кредитный счет для Кузнецовой М.С.', 0, 5, to_date('01.03.2019','DD.MM.YYYY'), null, 5, '45502810401020000005');
insert into accounts values (6, 'Кредитный счет для Воронова Д.П. (неконсистентный)', -500, 6, to_date('01.01.2018','DD.MM.YYYY'), null, 6, '45502810401020000006');
insert into accounts values (7, 'Карточный счет для Никитиной О.В.', 8000, 7, to_date('01.04.2016','DD.MM.YYYY'), null, 7, '40817810700000000007');
insert into accounts values (8, 'Тестовый счёт для среднего (Смирнов)', 10000, 4, to_date('01.02.2020','DD.MM.YYYY'), null, 4, '42301810400000000008');
insert into records values (16, 1, 5000, 4, to_date('10.11.2025','DD.MM.YYYY'));
insert into records values (17, 1, 3000, 4, to_date('10.11.2025','DD.MM.YYYY'));
insert into records values (18, 1, 2000, 8, to_date('10.11.2025','DD.MM.YYYY'));  

insert into records values (19, 1, 1000, 4, to_date('25.11.2025','DD.MM.YYYY'));

insert into records values (20, 1, 30000, 5, to_date('01.03.2019','DD.MM.YYYY'));  
insert into records values (21, 0, 10000, 5, to_date('01.07.2019','DD.MM.YYYY'));
insert into records values (22, 0, 10000, 5, to_date('01.12.2019','DD.MM.YYYY'));
insert into records values (23, 0, 10000, 5, to_date('01.06.2020','DD.MM.YYYY')); 

insert into records values (24, 1, 10000, 6, to_date('01.01.2018','DD.MM.YYYY')); 
insert into records values (25, 0, 2000, 6, to_date('01.06.2018','DD.MM.YYYY'));  
insert into records values (26, 0, 2000, 6, to_date('01.12.2018','DD.MM.YYYY'));  
insert into records values (27, 0, 4800, 6, to_date('01.06.2019','DD.MM.YYYY'));  

insert into records values (28, 1, 5000, 7, to_date('01.09.2025','DD.MM.YYYY'));

insert into records values (29, 0, 1500, 3, to_date('10.11.2025','DD.MM.YYYY'));
insert into records values (30, 0, 2500, 2, to_date('10.11.2025','DD.MM.YYYY')); 
insert into records values (31, 1, 4000, 1, to_date('10.11.2025','DD.MM.YYYY')); 

insert into records values (32, 1, 700, 4, to_date('11.11.2025','DD.MM.YYYY'));
insert into records values (33, 0, 1300, 3, to_date('11.11.2025','DD.MM.YYYY'));
insert into records values (34, 1, 900, 8, to_date('11.11.2025','DD.MM.YYYY'));
insert into records values (35, 0, 2000, 7, to_date('01.08.2025','DD.MM.YYYY'));


INSERT INTO product_type (id, name, begin_date, close_date)
VALUES (999, 'тест без движений', CURRENT_DATE - INTERVAL '2 years', NULL);

INSERT INTO products (id, product_type_id, name, client_ref, open_date, close_date)
VALUES (999, 999, 'Тестовый продукт без движений', 7, CURRENT_DATE - INTERVAL '1 year', NULL);

INSERT INTO accounts (id, name, saldo, client_ref, open_date, close_date, product_ref, acc_num)
VALUES (999, 'Тестовый счёт без движений', 0, 7, CURRENT_DATE - INTERVAL '1 year', NULL, 999, '40817899900000000999');

INSERT INTO records (id, dt, sum, acc_ref, oper_date)
VALUES 
    (9991, 1, 1000, 999, CURRENT_DATE - INTERVAL '2 months'),
    (9992, 0,  500, 999, CURRENT_DATE - INTERVAL '3 months');
