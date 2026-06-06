CREATE OR REPLACE FUNCTION release_bed()
RETURNS TRIGGER
AS $$
BEGIN
    IF OLD.discharge_date IS NULL AND NEW.discharge_date IS NOT NULL THEN
        UPDATE beds
        SET status = 'available'
        WHERE id = NEW.bed_id;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_release_bed
AFTER UPDATE
ON admissions
FOR EACH ROW
EXECUTE FUNCTION release_bed();


CREATE OR REPLACE FUNCTION occupied_bed()
RETURNS TRIGGER
AS $$
BEGIN
    IF NEW.discharge_date IS NOT NULL THEN
        UPDATE beds
        SET status = 'occupied'
        WHERE id = NEW.bed_id;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_occupied_bed
AFTER INSERT
ON admissions
FOR EACH ROW
EXECUTE FUNCTION occupied_bed();


CREATE OR REPLACE FUNCTION auto_billing()
RETURNS TRIGGER
AS $$
BEGIN
    IF NOT EXISTS (
    SELECT 1 FROM bills WHERE admission_id = NEW.id
    ) THEN
    INSERT INTO bills (patient_id, admission_id, total_amount)
	VALUES (New.patient_id, NEW.id, 0.00);
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_auto_billing
AFTER INSERT
ON admissions
FOR EACH ROW
EXECUTE FUNCTION auto_billing();