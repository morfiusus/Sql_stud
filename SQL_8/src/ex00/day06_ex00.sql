CREATE TABLE person_discounts 
(
	id bigint primary key ,
	person_id bigint not null,
	pizzeria_id bigint not null,
	discount numeric(4,2) not null DEFAULT 0,
	constraint fk_person_visits_person_id
		foreign key  (person_id)
		references person(id),
	constraint fk_person_visits_pizzeria_id 
		foreign key  (pizzeria_id) 
		references pizzeria(id)
)