CREATE TABLE projects (
    project_id      NUMBER PRIMARY KEY,
    project_name    VARCHAR2(100),
    start_date      DATE,
    end_date        DATE,
    budget          NUMBER(12,2),
    status          VARCHAR2(50)
);