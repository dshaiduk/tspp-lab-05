CREATE TABLE users (
 user_id INTEGER PRIMARY KEY,
 username VARCHAR(50) NOT NULL UNIQUE,
 email VARCHAR(100) NOT NULL UNIQUE,
 password_hash VARCHAR(255) NOT NULL,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE roles (
 role_id INTEGER PRIMARY KEY,
 role_name VARCHAR(50) NOT NULL UNIQUE
);
CREATE TABLE user_roles (
 user_id INTEGER REFERENCES users(user_id),
 role_id INTEGER REFERENCES roles(role_id),
 PRIMARY KEY(user_id, role_id)
);
CREATE TABLE projects (
 project_id INTEGER PRIMARY KEY,
 name VARCHAR(150) NOT NULL CHECK(length(trim(name))>0),
 description TEXT,
 owner_user_id INTEGER NOT NULL REFERENCES users(user_id),
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
 task_id INTEGER PRIMARY KEY,
 project_id INTEGER NOT NULL REFERENCES projects(project_id),
 title VARCHAR(200) NOT NULL CHECK(length(trim(title))>0),
 description TEXT,
 assignee_user_id INTEGER REFERENCES users(user_id),
 status VARCHAR(20) NOT NULL DEFAULT 'Open'
   CHECK(status IN ('Open','InProgress','Done','Closed')),
 priority INTEGER DEFAULT 3 CHECK(priority BETWEEN 1 AND 5),
 created_at DATE DEFAULT CURRENT_DATE,
 due_date DATE,
 CHECK(due_date IS NULL OR due_date>=created_at)
);
CREATE TABLE comments (
 comment_id INTEGER PRIMARY KEY,
 task_id INTEGER NOT NULL REFERENCES tasks(task_id),
 author_user_id INTEGER NOT NULL REFERENCES users(user_id),
 content TEXT NOT NULL CHECK(length(trim(content))>0),
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
