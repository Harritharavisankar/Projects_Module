-- View all projects
SELECT * FROM projects;

-- Update project status
UPDATE projects
SET status = 'COMPLETED'
WHERE project_id = 1;

COMMIT;