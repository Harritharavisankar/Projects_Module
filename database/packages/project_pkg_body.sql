CREATE OR REPLACE PACKAGE BODY project_pkg AS

    PROCEDURE add_project(
        p_project_id   NUMBER,
        p_project_name VARCHAR2,
        p_start_date   DATE,
        p_end_date     DATE,
        p_budget       NUMBER,
        p_status       VARCHAR2
    ) IS
    BEGIN
        INSERT INTO projects (
            project_id,
            project_name,
            start_date,
            end_date,
            budget,
            status
        ) VALUES (
            p_project_id,
            p_project_name,
            p_start_date,
            p_end_date,
            p_budget,
            p_status
        );

        COMMIT;
    END add_project;


    PROCEDURE get_project(
        p_project_id NUMBER
    ) IS
        v_project projects%ROWTYPE;
    BEGIN
        SELECT *
        INTO v_project
        FROM projects
        WHERE project_id = p_project_id;

        DBMS_OUTPUT.PUT_LINE('Project: ' || v_project.project_name);
    END get_project;

END project_pkg;
/