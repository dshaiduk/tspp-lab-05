-- Прострочені незавершені задачі користувача 1
SELECT task_id,title,due_date FROM tasks
WHERE assignee_user_id=1 AND due_date<CURRENT_DATE
AND status NOT IN ('Done','Closed');
-- Кількість проєктів кожного користувача
SELECT u.username,COUNT(p.project_id) AS projects_count
FROM users u LEFT JOIN projects p ON u.user_id=p.owner_user_id
GROUP BY u.user_id,u.username;
