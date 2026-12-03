FROM Department SELECT (title, description, department_id) WHERE parent_id IS 
    (SELECT department_id FROM Department WHERE parent_id IS NULL)
