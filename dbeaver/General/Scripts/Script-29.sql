select * from password_log pl where user_id='SCL0001'

select * from form_master_new where form_name='Transhipment Assign'

select MAX(form_property_id) from form_property
order by  form_code desc
INSERT INTO public.form_master_new
(form_code, form_name, display_order, image_icon_url, module_code, form_code_parent, form_url, is_parent, form_list_page_url, form_add_page_url, is_active)
VALUES('F65683', 'ROB Assign', 11, 'img/audit_log.png', 'M0004', 'F0077', 'app.operation.robassign.list', 'N', '/views/operation/robAssign/robAssignList', 'N', 'Y');

INSERT INTO form_property
(form_property_id, form_code, property_code, available)
VALUES(7519, 'F65683', 'S', 1);
 
INSERT INTO form_property
(form_property_id, form_code, property_code, available)
VALUES(7520, 'F65683', 'A', 1);
 
INSERT INTO form_property
(form_property_id, form_code, property_code, available)
VALUES(7521, 'F65683', 'M', 1);
 
INSERT INTO form_property
(form_property_id, form_code, property_code, available)
VALUES(7522, 'F65683', 'V', 1);
 
INSERT INTO form_property
(form_property_id, form_code, property_code, available)
VALUES(7523, 'F65683', 'D', 1);



create table public.rob_assign_hdr (
    rob_id serial primary key,              
    ex_vessel character varying(100),       
    ex_voyage character varying(100),       
    ex_pot character varying(50),           
    vessel character varying(100),         
    voyage character varying(100),         
    pot character varying(50),              
    next_terminal character varying(100),   
    etd_pot timestamp without time zone,    
    eta_next_port timestamp without time zone,
    assigned_by character varying(50),      
    assigned_date timestamp without time zone default now(),
    modified_by character varying(50),
    modified_date timestamp without time zone
);

create table public.rob_assign_dtl (
    rob_dtl_id serial primary key,
    rob_id integer references public.rob_assign_hdr(rob_id) on delete cascade,
    booking_no character varying(100),
    bl_no character varying(100),
    container_no character varying(50),     
    assigned_container text,                 
    customer_name character varying(255),
    slot_op character varying(100),          
    stack character varying(100),            
    booking_type character varying(100)      
);



alter table public.rob_assign_hdr 
add column approval_status character varying(20) default 'Pending',
add column approved_by character varying(50),
add column approved_date timestamp;

alter table public.rob_assign_hdr 
add column rob_no character varying(20) unique;

insert into  public.container_status (containerstatus_code, containerstatus_description,  created_by, created_dt, isvessel, isvoyage, ispol, ispod, sub_code, sub_code_desc
) values  ('RDF','Ready for Delivery (ROB)', 'SCL0001',now(), true, true, false, true, 'FL', 'Full Load');