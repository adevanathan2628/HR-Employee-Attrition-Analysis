BEGIN
    FOR i IN 1..1000 LOOP
        INSERT INTO HR_EMPLOYEES VALUES (
            1000+i,
            'Employee_'||LPAD(i,4,'0'),
            21+MOD(i*7,40),
            CASE WHEN MOD(i,2)=0 THEN 'Male' ELSE 'Female' END,
            1+MOD(i,5),
            CASE MOD(i,5)
                WHEN 0 THEN 'Developer'
                WHEN 1 THEN 'HR Executive'
                WHEN 2 THEN 'Sales Executive'
                WHEN 3 THEN 'Financial Analyst'
                WHEN 4 THEN 'Operations Analyst'
            END,
            18000+MOD(i*137,77000),
            MOD(i*3,26),
            1+MOD(i*7,4),
            CASE WHEN MOD(i,3)=0 THEN 'Yes' ELSE 'No' END,
            1+MOD(i*5,4),
            1+MOD(i*11,30),
            MOD(i*2,13),
            CASE
                WHEN MOD(i,5)=0
                  OR (MOD(i,7)=0 AND MOD(i,3)=0)
                THEN 'Yes'
                ELSE 'No'
            END
        );
    END LOOP;
    COMMIT;
END;/
