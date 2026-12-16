

SELECT USER FROM dual;   -- must return USER1

CREATE OR REPLACE TRIGGER trg_loans_log
AFTER INSERT OR UPDATE ON Loans
FOR EACH ROW
DECLARE
  v_action VARCHAR2(10);
BEGIN
  IF INSERTING THEN
    v_action := 'INSERT';
  ELSIF UPDATING THEN
    v_action := 'UPDATE';
  END IF;

  INSERT INTO Loans_LOG (LogID, LoanID, ActionType, ActionTime)
  VALUES (seq_loans_log.NEXTVAL, :NEW.LoanID, v_action, SYSTIMESTAMP);
END;
/

-- Must show: no errors, STATUS = ENABLED
SHOW ERRORS TRIGGER trg_loans_log

SELECT trigger_name, trigger_type, triggering_event, table_name, status
FROM   user_triggers
WHERE  trigger_name = 'TRG_LOANS_LOG';
