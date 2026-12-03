DROP PROCEDURE IF EXISTS get_root;
DROP PROCEDURE IF EXISTS select_keyword_related;
-- split

CREATE PROCEDURE select_keyword_related(IN id INT)
BEGIN
    SELECT product_id FROM KeyWords WHERE product_id IS NOT id AND word IS IN 
        (SELECT word FROM KeyWords WHERE product_id IS id) 
END;