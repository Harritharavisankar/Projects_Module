CREATE OR REPLACE PROCEDURE create_project_entry (
    p_project_id   NUMBER,
    p_project_name VARCHAR2,
    p_start_date   DATE,
    p_end_date     DATE,
    p_budget       NUMBER,
    p_status       VARCHAR2
) AS
BEGIN
    project_pkg.add_project(
        p_project_id,
        p_project_name,
        p_start_date,
        p_end_date,
        p_budget,
        p_status
    );
END create_project_entry;
/