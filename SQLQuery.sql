EG:
  IF 10<20
  PRINT 'OK'
  ELSE
  PRINT 'NOT OK'

  EG:
   SELECT
      CASE
         WHEN 10<20 THEN  'X=2'
         WHEN 20<10 THEN 'NOT OK'
         ELSE 'OOOOOOOO'
         END AS CASE_RESULT


         DO
         $$
           BEGIN
               IF 10<20 THEN
                  RAISE NOTICE 'OK';
               ELSE
                  RAISE NOTICE 'NOT OK';
               END IF;
            END;
         $$