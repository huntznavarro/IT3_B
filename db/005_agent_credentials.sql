-- 005: Create login credentials for existing agents
-- Default password for all agents: agent123
-- Run after 004_accomplishments.sql

-- 1. Create a user account for every agent that doesn't have one yet
INSERT INTO users (user_email, user_username, user_password, user_role)
SELECT
    COALESCE(NULLIF(agent_email, ''), CONCAT(agent_code, '@agent.local')) AS user_email,
    agent_code AS user_username,
    '$2y$10$FdNNt6RTefLYTbAp1iUiUeGTzBCfZZXhEJtHDuzUdeYw2m/AVMQIi' AS user_password,
    'user' AS user_role
FROM agents
WHERE user_id IS NULL;

-- 2. Link each agent to its newly created user account
UPDATE agents a
JOIN users u ON u.user_email = COALESCE(NULLIF(a.agent_email, ''), CONCAT(a.agent_code, '@agent.local'))
SET a.user_id = u.user_id
WHERE a.user_id IS NULL;
