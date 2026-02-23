CREATE OR REPLACE PACKAGE project_pkg AS

    PROCEDURE add_project(
        p_project_id   NUMBER,
        p_project_name VARCHAR2,
        p_start_date   DATE,
        p_end_date     DATE,
        p_budget       NUMBER,
        p_status       VARCHAR2
    );

    PROCEDURE get_project(
        p_project_id NUMBER
    );

END project_pkg;
/