-- LEFT OUTER JOIN Example

SELECT u.user_id "id",
       u.user_username "username",
       u.user_email "email",
       s.ses_token "session_token",
       s.ses_createdat "session_created"
  FROM users u
  LEFT OUTER JOIN sessions s ON u.user_id = s.user_id
 ORDER BY u.user_id;


 -- LEFT OUTER JOIN with NVL Example

 SELECT u.user_id "id",
       u.user_username "username",
       u.user_email "email",
       NVL(s.ses_token, 'N/A') "session_token",
       s.ses_createdat "session_created"
  FROM users u
  LEFT OUTER JOIN sessions s ON u.user_id = s.user_id
 ORDER BY u.user_id;

  -- LEFT OUTER JOIN with COALESCE Example

 SELECT u.user_id "id",
       u.user_username "username",
       u.user_email "email",
       COALESCE(s.ses_token, 'N/A') "session_token",
       s.ses_createdat "session_created"
  FROM users u
  LEFT OUTER JOIN sessions s ON u.user_id = s.user_id
 ORDER BY u.user_id;