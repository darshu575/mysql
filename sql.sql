use darshu;
desc hospital_info;

select * from hospital_info;
-- add the coulmn
alter table hospital_info add column patient_details varchar(20);
alter table hospital_info add column date varchar(20);



alter table hospital_info drop column contact_no;
alter table hospital_info drop column no_of_nurse;
alter table hospital_info drop column loc;



select * from hospital_info;



desc hospital_info;
alter table hospital_info rename column  id to hospital_id;


alter table hospital_info modify column no_Of_floor bigint;

insert into hospital_info values(1,'ESI',10,3,d);