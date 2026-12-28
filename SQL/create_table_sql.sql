CREATE TABLE user_sessions (

    session_id     VARCHAR(20) PRIMARY KEY,
    visitor_id     VARCHAR(20) NOT NULL,
    user_id        VARCHAR(50),
    session_date   DATE NOT NULL,
    country        VARCHAR(100),
    age            SMALLINT CHECK (age >= 0),
    device         VARCHAR(50),
    visit_duration INTEGER CHECK (visit_duration >= 0),
    pages_viewed   INTEGER CHECK (pages_viewed >= 0),
    signup         SMALLINT NOT NULL DEFAULT 0 CHECK (signup IN (0, 1)),
    app_download   SMALLINT NOT NULL DEFAULT 0 CHECK (app_download IN (0, 1))
	
);


-- ADDING A NEW COLUMN

ALTER TABLE website_sessions
    ADD COLUMN month_name VARCHAR(50),
    ADD COLUMN day_name VARCHAR(50);

UPDATE website_sessions
SET
    month_name = TRIM(TO_CHAR(session_date::date, 'Month')),
    day_name   = TRIM(TO_CHAR(session_date::date, 'Day'));