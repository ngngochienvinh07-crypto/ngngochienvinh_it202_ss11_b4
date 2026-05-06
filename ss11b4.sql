-- Cách sửa 
DELIMITER $$ 

create procedure getpatientdebt(
    in p_patient_id int,
    in p_phone varchar(20),
    out p_total_debt decimal(15,2),
    out p_status_msg varchar(255)
)
begin
    set p_total_debt = null;

    if p_patient_id is null and p_phone is null then
        set p_total_debt = 0;
        set p_status_msg = 'Loi: Vui lòng nhập id hoặc số điện thoại!';
    else
        if p_patient_id is not null then
            select debt into p_total_debt
            from patients
            where patient_id = p_patient_id
            limit 1;
        else
            select debt into p_total_debt
            from patients
            where phone = p_phone
            limit 1;
        end if;

        if p_total_debt is null then
            set p_total_debt = 0;
            set p_status_msg = 'Không tìm thấy thông tin bệnh nhân.';
        else
            set p_status_msg = 'tra cứu thành công.';
        end if;
    end if;
end $$

call getpatientdebt(5, null, @debt, @msg);
select @debt, @msg;

call getpatientdebt(null, '0987654321', @debt, @msg);
select @debt, @msg;

call getpatientdebt(null, null, @debt, @msg);
select @debt, @msg;

call getpatientdebt(9999, null, @debt, @msg);
select @debt, @msg;
