    SELECT product_id FROM KeyWords WHERE product_id IS NOT :id AND word IS IN 
        (SELECT word FROM KeyWords WHERE product_id IS :id) 