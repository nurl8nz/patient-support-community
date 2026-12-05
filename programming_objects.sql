-- =====================================================================
-- Patient Support Community & Health Resource Platform
-- Step 2: Database programming objects
--   Functions  : 4
--   Triggers   : 7
--   Procedures : 15
--   Views      : 12
-- Run AFTER schema.sql. The script can be run again safely.
-- =====================================================================

USE patient_support;

-- =====================================================================
-- FUNCTIONS
-- =====================================================================

DROP FUNCTION IF EXISTS fn_is_member;
DROP FUNCTION IF EXISTS fn_is_moderator;
DROP FUNCTION IF EXISTS fn_member_count;
DROP FUNCTION IF EXISTS fn_comment_count;

DELIMITER $$

-- Is the user a member of the community?
CREATE FUNCTION fn_is_member(p_user_id INT, p_community_id INT)
RETURNS BOOLEAN
READS SQL DATA
BEGIN
  RETURN EXISTS (
    SELECT 1 FROM membership
    WHERE user_id = p_user_id AND community_id = p_community_id
  );
END$$

-- Does the user have the moderator role?
CREATE FUNCTION fn_is_moderator(p_user_id INT)
RETURNS BOOLEAN
READS SQL DATA
BEGIN
  RETURN EXISTS (
    SELECT 1 FROM user
    WHERE user_id = p_user_id AND role = 'moderator'
  );
END$$

-- Number of members in a community
CREATE FUNCTION fn_member_count(p_community_id INT)
RETURNS INT
READS SQL DATA
BEGIN
  RETURN (SELECT COUNT(*) FROM membership WHERE community_id = p_community_id);
END$$

-- Number of comments in a discussion
CREATE FUNCTION fn_comment_count(p_discussion_id INT)
RETURNS INT
READS SQL DATA
BEGIN
  RETURN (SELECT COUNT(*) FROM comment WHERE discussion_id = p_discussion_id);
END$$

DELIMITER ;

-- =====================================================================
-- TRIGGERS (business rules enforced for every insert, from any client)
-- =====================================================================

DROP TRIGGER IF EXISTS trg_discussion_before_insert;
DROP TRIGGER IF EXISTS trg_comment_before_insert;
DROP TRIGGER IF EXISTS trg_resource_before_insert;
DROP TRIGGER IF EXISTS trg_discussion_tag_before_insert;
DROP TRIGGER IF EXISTS trg_exception_before_insert;
DROP TRIGGER IF EXISTS trg_exception_before_update;
DROP TRIGGER IF EXISTS trg_community_before_update;

DELIMITER $$

-- Discussions only in active communities, only by members
CREATE TRIGGER trg_discussion_before_insert
BEFORE INSERT ON discussion
FOR EACH ROW
BEGIN
  IF (SELECT status FROM community WHERE community_id = NEW.community_id) = 'archived' THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Cannot create a discussion in an archived community.';
  END IF;
  IF NOT fn_is_member(NEW.user_id, NEW.community_id) THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Only community members can create discussions.';
  END IF;
END$$

-- Comments only in open discussions, only by members,
-- and a reply must be in the same discussion as the comment it replies to
CREATE TRIGGER trg_comment_before_insert
BEFORE INSERT ON comment
FOR EACH ROW
BEGIN
  DECLARE v_status       VARCHAR(10);
  DECLARE v_community_id INT;
  DECLARE v_parent_disc  INT;

  SELECT status, community_id INTO v_status, v_community_id
  FROM discussion WHERE discussion_id = NEW.discussion_id;

  IF v_status = 'closed' THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Comments can only be added to open discussions.';
  END IF;
  IF NOT fn_is_member(NEW.user_id, v_community_id) THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Only community members can comment.';
  END IF;
  IF NEW.parent_comment_id IS NOT NULL THEN
    SELECT discussion_id INTO v_parent_disc
    FROM comment WHERE comment_id = NEW.parent_comment_id;
    IF v_parent_disc IS NULL OR v_parent_disc <> NEW.discussion_id THEN
      SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'A reply must belong to the same discussion as its parent comment.';
    END IF;
  END IF;
END$$

-- Resources only in active communities, only by members
CREATE TRIGGER trg_resource_before_insert
BEFORE INSERT ON resource
FOR EACH ROW
BEGIN
  IF (SELECT status FROM community WHERE community_id = NEW.community_id) = 'archived' THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Cannot share a resource in an archived community.';
  END IF;
  IF NOT fn_is_member(NEW.user_id, NEW.community_id) THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Only community members can share resources.';
  END IF;
END$$

-- At most 5 tags per discussion
CREATE TRIGGER trg_discussion_tag_before_insert
BEFORE INSERT ON discussion_tag
FOR EACH ROW
BEGIN
  IF (SELECT COUNT(*) FROM discussion_tag WHERE discussion_id = NEW.discussion_id) >= 5 THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'A discussion can have at most 5 tags.';
  END IF;
END$$

-- An exception refers to exactly one piece of content,
-- and only a moderator can be its reviewer
CREATE TRIGGER trg_exception_before_insert
BEFORE INSERT ON content_exception
FOR EACH ROW
BEGIN
  IF (NEW.discussion_id IS NOT NULL) + (NEW.comment_id IS NOT NULL)
     + (NEW.resource_id IS NOT NULL) <> 1 THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'An exception must refer to exactly one discussion, comment, or resource.';
  END IF;
  IF NEW.reviewer_id IS NOT NULL AND NOT fn_is_moderator(NEW.reviewer_id) THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Only a moderator can review an exception.';
  END IF;
END$$

CREATE TRIGGER trg_exception_before_update
BEFORE UPDATE ON content_exception
FOR EACH ROW
BEGIN
  IF (NEW.discussion_id IS NOT NULL) + (NEW.comment_id IS NOT NULL)
     + (NEW.resource_id IS NOT NULL) <> 1 THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'An exception must refer to exactly one discussion, comment, or resource.';
  END IF;
  IF NEW.reviewer_id IS NOT NULL AND NOT fn_is_moderator(NEW.reviewer_id) THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Only a moderator can review an exception.';
  END IF;
END$$

-- A community cannot be renamed to an empty name
CREATE TRIGGER trg_community_before_update
BEFORE UPDATE ON community
FOR EACH ROW
BEGIN
  IF CHAR_LENGTH(TRIM(NEW.name)) = 0 THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Community name cannot be empty.';
  END IF;
END$$

DELIMITER ;

-- =====================================================================
-- STORED PROCEDURES (user operations that need more than one statement)
-- =====================================================================

DROP PROCEDURE IF EXISTS sp_join_community;
DROP PROCEDURE IF EXISTS sp_leave_community;
DROP PROCEDURE IF EXISTS sp_set_community_status;
DROP PROCEDURE IF EXISTS sp_create_discussion;
DROP PROCEDURE IF EXISTS sp_update_discussion;
DROP PROCEDURE IF EXISTS sp_delete_discussion;
DROP PROCEDURE IF EXISTS sp_add_comment;
DROP PROCEDURE IF EXISTS sp_update_comment;
DROP PROCEDURE IF EXISTS sp_delete_comment;
DROP PROCEDURE IF EXISTS sp_share_resource;
DROP PROCEDURE IF EXISTS sp_update_resource;
DROP PROCEDURE IF EXISTS sp_remove_resource;
DROP PROCEDURE IF EXISTS sp_submit_exception;
DROP PROCEDURE IF EXISTS sp_review_exception;
DROP PROCEDURE IF EXISTS sp_set_user_interests;

DELIMITER $$

-- ---------------------------------------------------------------------
-- Memberships
-- ---------------------------------------------------------------------

-- Join a community (checks that it exists, is active, and the user is not a member yet)
CREATE PROCEDURE sp_join_community(IN p_user_id INT, IN p_community_id INT)
BEGIN
  DECLARE v_status VARCHAR(10);

  SELECT status INTO v_status FROM community WHERE community_id = p_community_id;

  IF v_status IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Community not found.';
  END IF;
  IF v_status = 'archived' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Cannot join an archived community.';
  END IF;
  IF fn_is_member(p_user_id, p_community_id) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'You are already a member of this community.';
  END IF;

  INSERT INTO membership (user_id, community_id) VALUES (p_user_id, p_community_id);
END$$

-- Leave a community (real SQL DELETE)
CREATE PROCEDURE sp_leave_community(IN p_user_id INT, IN p_community_id INT)
BEGIN
  DELETE FROM membership
  WHERE user_id = p_user_id AND community_id = p_community_id;

  IF ROW_COUNT() = 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'You are not a member of this community.';
  END IF;
END$$

-- Moderator archives or reactivates a community
CREATE PROCEDURE sp_set_community_status(
  IN p_moderator_id INT, IN p_community_id INT, IN p_status VARCHAR(10))
BEGIN
  IF NOT fn_is_moderator(p_moderator_id) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Only moderators can change community status.';
  END IF;
  IF p_status NOT IN ('active', 'archived') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Status must be active or archived.';
  END IF;

  UPDATE community SET status = p_status WHERE community_id = p_community_id;

  IF ROW_COUNT() = 0 AND NOT EXISTS (
       SELECT 1 FROM community WHERE community_id = p_community_id) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Community not found.';
  END IF;
END$$

-- ---------------------------------------------------------------------
-- Discussions
-- ---------------------------------------------------------------------

-- Create a discussion with up to 5 tags in one transaction.
-- p_tags is a comma-separated list, for example 'diabetes, diet, insulin'.
-- New tags are created automatically.
CREATE PROCEDURE sp_create_discussion(
  IN  p_user_id       INT,
  IN  p_community_id  INT,
  IN  p_title         VARCHAR(200),
  IN  p_content       TEXT,
  IN  p_tags          VARCHAR(500),
  OUT p_discussion_id INT)
BEGIN
  DECLARE v_rest     VARCHAR(500);
  DECLARE v_tag_name VARCHAR(50);
  DECLARE v_tag_id   INT;

  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;

  START TRANSACTION;

  INSERT INTO discussion (title, content, user_id, community_id)
  VALUES (TRIM(p_title), TRIM(p_content), p_user_id, p_community_id);
  SET p_discussion_id = LAST_INSERT_ID();

  SET v_rest = TRIM(IFNULL(p_tags, ''));
  WHILE CHAR_LENGTH(v_rest) > 0 DO
    SET v_tag_name = LEFT(LOWER(TRIM(SUBSTRING_INDEX(v_rest, ',', 1))), 50);
    IF LOCATE(',', v_rest) > 0 THEN
      SET v_rest = TRIM(SUBSTRING(v_rest, LOCATE(',', v_rest) + 1));
    ELSE
      SET v_rest = '';
    END IF;

    IF CHAR_LENGTH(v_tag_name) > 0 THEN
      IF NOT EXISTS (SELECT 1 FROM tag WHERE name = v_tag_name) THEN
        INSERT INTO tag (name) VALUES (v_tag_name);
      END IF;
      SELECT tag_id INTO v_tag_id FROM tag WHERE name = v_tag_name;
      IF NOT EXISTS (SELECT 1 FROM discussion_tag
                     WHERE discussion_id = p_discussion_id AND tag_id = v_tag_id) THEN
        INSERT INTO discussion_tag (discussion_id, tag_id)
        VALUES (p_discussion_id, v_tag_id);
      END IF;
    END IF;
  END WHILE;

  COMMIT;
END$$

-- Edit a discussion (author or moderator)
CREATE PROCEDURE sp_update_discussion(
  IN p_user_id INT, IN p_discussion_id INT,
  IN p_title VARCHAR(200), IN p_content TEXT, IN p_status VARCHAR(10))
BEGIN
  DECLARE v_author_id INT;

  SELECT user_id INTO v_author_id FROM discussion WHERE discussion_id = p_discussion_id;

  IF v_author_id IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Discussion not found.';
  END IF;
  IF v_author_id <> p_user_id AND NOT fn_is_moderator(p_user_id) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'You can only edit your own discussions.';
  END IF;
  IF p_status NOT IN ('open', 'closed') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Status must be open or closed.';
  END IF;

  UPDATE discussion
  SET title = TRIM(p_title), content = TRIM(p_content), status = p_status
  WHERE discussion_id = p_discussion_id;
END$$

-- Delete a discussion (author or moderator).
-- Comments, tags, and exceptions of the discussion are deleted by ON DELETE CASCADE.
CREATE PROCEDURE sp_delete_discussion(IN p_user_id INT, IN p_discussion_id INT)
BEGIN
  DECLARE v_author_id INT;

  SELECT user_id INTO v_author_id FROM discussion WHERE discussion_id = p_discussion_id;

  IF v_author_id IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Discussion not found.';
  END IF;
  IF v_author_id <> p_user_id AND NOT fn_is_moderator(p_user_id) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'You can only delete your own discussions.';
  END IF;

  DELETE FROM discussion WHERE discussion_id = p_discussion_id;
END$$

-- ---------------------------------------------------------------------
-- Comments
-- ---------------------------------------------------------------------

-- Add a comment or a reply (rules are checked by trg_comment_before_insert)
CREATE PROCEDURE sp_add_comment(
  IN  p_user_id INT, IN p_discussion_id INT, IN p_parent_comment_id INT,
  IN  p_content TEXT, OUT p_comment_id INT)
BEGIN
  INSERT INTO comment (content, user_id, discussion_id, parent_comment_id)
  VALUES (TRIM(p_content), p_user_id, p_discussion_id, p_parent_comment_id);
  SET p_comment_id = LAST_INSERT_ID();
END$$

-- Edit a comment (author or moderator)
CREATE PROCEDURE sp_update_comment(IN p_user_id INT, IN p_comment_id INT, IN p_content TEXT)
BEGIN
  DECLARE v_author_id INT;

  SELECT user_id INTO v_author_id FROM comment WHERE comment_id = p_comment_id;

  IF v_author_id IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Comment not found.';
  END IF;
  IF v_author_id <> p_user_id AND NOT fn_is_moderator(p_user_id) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'You can only edit your own comments.';
  END IF;

  UPDATE comment SET content = TRIM(p_content) WHERE comment_id = p_comment_id;
END$$

-- Delete a comment (author or moderator). Replies are deleted by ON DELETE CASCADE.
CREATE PROCEDURE sp_delete_comment(IN p_user_id INT, IN p_comment_id INT)
BEGIN
  DECLARE v_author_id INT;

  SELECT user_id INTO v_author_id FROM comment WHERE comment_id = p_comment_id;

  IF v_author_id IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Comment not found.';
  END IF;
  IF v_author_id <> p_user_id AND NOT fn_is_moderator(p_user_id) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'You can only delete your own comments.';
  END IF;

  DELETE FROM comment WHERE comment_id = p_comment_id;
END$$

-- ---------------------------------------------------------------------
-- Resources
-- ---------------------------------------------------------------------

-- Share a resource (rules are checked by trg_resource_before_insert)
CREATE PROCEDURE sp_share_resource(
  IN  p_user_id INT, IN p_community_id INT, IN p_category_id INT,
  IN  p_title VARCHAR(200), IN p_url VARCHAR(500), IN p_content TEXT,
  OUT p_resource_id INT)
BEGIN
  INSERT INTO resource (title, url, content, user_id, community_id, category_id)
  VALUES (TRIM(p_title), TRIM(p_url), TRIM(p_content), p_user_id, p_community_id, p_category_id);
  SET p_resource_id = LAST_INSERT_ID();
END$$

-- Edit a resource (author or moderator)
CREATE PROCEDURE sp_update_resource(
  IN p_user_id INT, IN p_resource_id INT, IN p_category_id INT,
  IN p_title VARCHAR(200), IN p_url VARCHAR(500), IN p_content TEXT)
BEGIN
  DECLARE v_author_id INT;
  DECLARE v_status    VARCHAR(10);

  SELECT user_id, status INTO v_author_id, v_status
  FROM resource WHERE resource_id = p_resource_id;

  IF v_author_id IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Resource not found.';
  END IF;
  IF v_status = 'removed' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'A removed resource cannot be edited.';
  END IF;
  IF v_author_id <> p_user_id AND NOT fn_is_moderator(p_user_id) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'You can only edit your own resources.';
  END IF;

  UPDATE resource
  SET title = TRIM(p_title), url = TRIM(p_url), content = TRIM(p_content),
      category_id = p_category_id
  WHERE resource_id = p_resource_id;
END$$

-- Remove a resource (soft delete: status becomes 'removed')
CREATE PROCEDURE sp_remove_resource(IN p_user_id INT, IN p_resource_id INT)
BEGIN
  DECLARE v_author_id INT;
  DECLARE v_status    VARCHAR(10);

  SELECT user_id, status INTO v_author_id, v_status
  FROM resource WHERE resource_id = p_resource_id;

  IF v_author_id IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Resource not found.';
  END IF;
  IF v_status = 'removed' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'This resource is already removed.';
  END IF;
  IF v_author_id <> p_user_id AND NOT fn_is_moderator(p_user_id) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'You can only remove your own resources.';
  END IF;

  UPDATE resource SET status = 'removed' WHERE resource_id = p_resource_id;
END$$

-- ---------------------------------------------------------------------
-- Exceptions (complaints about content)
-- ---------------------------------------------------------------------

-- Submit an exception. p_content_type is 'discussion', 'comment', or 'resource'.
CREATE PROCEDURE sp_submit_exception(
  IN  p_reporter_id INT, IN p_content_type VARCHAR(20), IN p_content_id INT,
  IN  p_reason VARCHAR(20), IN p_details TEXT, OUT p_exception_id INT)
BEGIN
  DECLARE v_discussion_id INT DEFAULT NULL;
  DECLARE v_comment_id    INT DEFAULT NULL;
  DECLARE v_resource_id   INT DEFAULT NULL;

  CASE p_content_type
    WHEN 'discussion' THEN
      IF NOT EXISTS (SELECT 1 FROM discussion WHERE discussion_id = p_content_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Discussion not found.';
      END IF;
      SET v_discussion_id = p_content_id;
    WHEN 'comment' THEN
      IF NOT EXISTS (SELECT 1 FROM comment WHERE comment_id = p_content_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Comment not found.';
      END IF;
      SET v_comment_id = p_content_id;
    WHEN 'resource' THEN
      IF NOT EXISTS (SELECT 1 FROM resource WHERE resource_id = p_content_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Resource not found.';
      END IF;
      SET v_resource_id = p_content_id;
    ELSE
      SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Content type must be discussion, comment, or resource.';
  END CASE;

  IF EXISTS (
    SELECT 1 FROM content_exception
    WHERE reporter_id = p_reporter_id AND status = 'pending'
      AND (discussion_id <=> v_discussion_id)
      AND (comment_id    <=> v_comment_id)
      AND (resource_id   <=> v_resource_id)) THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'You already have a pending report about this content.';
  END IF;

  INSERT INTO content_exception
    (reason, details, reporter_id, discussion_id, comment_id, resource_id)
  VALUES
    (p_reason, NULLIF(TRIM(p_details), ''), p_reporter_id,
     v_discussion_id, v_comment_id, v_resource_id);
  SET p_exception_id = LAST_INSERT_ID();
END$$

-- Moderator resolves or dismisses a pending exception
CREATE PROCEDURE sp_review_exception(
  IN p_moderator_id INT, IN p_exception_id INT, IN p_new_status VARCHAR(10))
BEGIN
  DECLARE v_status VARCHAR(10);

  IF NOT fn_is_moderator(p_moderator_id) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Only moderators can review exceptions.';
  END IF;
  IF p_new_status NOT IN ('resolved', 'dismissed') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'New status must be resolved or dismissed.';
  END IF;

  SELECT status INTO v_status FROM content_exception WHERE exception_id = p_exception_id;

  IF v_status IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Exception not found.';
  END IF;
  IF v_status <> 'pending' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'This exception has already been reviewed.';
  END IF;

  UPDATE content_exception
  SET status = p_new_status, reviewer_id = p_moderator_id, resolution_date = NOW()
  WHERE exception_id = p_exception_id;
END$$

-- ---------------------------------------------------------------------
-- Profile
-- ---------------------------------------------------------------------

-- Replace the health topics a user follows in one transaction.
-- p_topic_ids is a comma-separated list of topic ids, for example '1,4,7'.
CREATE PROCEDURE sp_set_user_interests(IN p_user_id INT, IN p_topic_ids VARCHAR(500))
BEGIN
  DECLARE v_rest    VARCHAR(500);
  DECLARE v_id_text VARCHAR(20);

  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;

  IF NOT EXISTS (SELECT 1 FROM user WHERE user_id = p_user_id) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'User not found.';
  END IF;

  START TRANSACTION;

  DELETE FROM user_interest WHERE user_id = p_user_id;

  SET v_rest = TRIM(IFNULL(p_topic_ids, ''));
  WHILE CHAR_LENGTH(v_rest) > 0 DO
    SET v_id_text = TRIM(SUBSTRING_INDEX(v_rest, ',', 1));
    IF LOCATE(',', v_rest) > 0 THEN
      SET v_rest = TRIM(SUBSTRING(v_rest, LOCATE(',', v_rest) + 1));
    ELSE
      SET v_rest = '';
    END IF;

    IF v_id_text REGEXP '^[0-9]+$' THEN
      IF NOT EXISTS (SELECT 1 FROM health_topic WHERE topic_id = CAST(v_id_text AS UNSIGNED)) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'One of the selected health topics does not exist.';
      END IF;
      IF NOT EXISTS (SELECT 1 FROM user_interest
                     WHERE user_id = p_user_id AND topic_id = CAST(v_id_text AS UNSIGNED)) THEN
        INSERT INTO user_interest (user_id, topic_id)
        VALUES (p_user_id, CAST(v_id_text AS UNSIGNED));
      END IF;
    END IF;
  END WHILE;

  COMMIT;
END$$

DELIMITER ;

-- =====================================================================
-- VIEWS (ready-made READ queries for the application)
-- =====================================================================

-- Discussions with author, community, comment count, and tags
CREATE OR REPLACE VIEW v_discussion_summary AS
SELECT
  d.discussion_id,
  d.title,
  d.status,
  d.creation_date,
  c.community_id,
  c.name     AS community_name,
  u.user_id  AS author_id,
  u.username AS author_username,
  fn_comment_count(d.discussion_id) AS comment_count,
  (SELECT GROUP_CONCAT(t.name ORDER BY t.name SEPARATOR ', ')
     FROM discussion_tag dt JOIN tag t ON t.tag_id = dt.tag_id
    WHERE dt.discussion_id = d.discussion_id) AS tags
FROM discussion d
JOIN community c ON c.community_id = d.community_id
JOIN user u      ON u.user_id = d.user_id;

-- Communities with topic and activity counts
CREATE OR REPLACE VIEW v_community_overview AS
SELECT
  c.community_id,
  c.name,
  c.description,
  c.status,
  c.creation_date,
  ht.name AS topic_name,
  fn_member_count(c.community_id) AS member_count,
  (SELECT COUNT(*) FROM discussion d WHERE d.community_id = c.community_id) AS discussion_count,
  (SELECT COUNT(*) FROM resource r
    WHERE r.community_id = c.community_id AND r.status = 'active') AS resource_count
FROM community c
JOIN health_topic ht ON ht.topic_id = c.topic_id;

-- Pending exceptions for the moderator dashboard
CREATE OR REPLACE VIEW v_pending_exceptions AS
SELECT
  e.exception_id,
  e.reason,
  e.details,
  e.report_date,
  rep.username AS reporter_username,
  CASE
    WHEN e.discussion_id IS NOT NULL THEN 'discussion'
    WHEN e.comment_id    IS NOT NULL THEN 'comment'
    ELSE 'resource'
  END AS content_type,
  COALESCE(e.discussion_id, e.comment_id, e.resource_id) AS content_id,
  LEFT(COALESCE(d.title, cm.content, r.title), 80) AS content_preview,
  com.name AS community_name
FROM content_exception e
JOIN user rep              ON rep.user_id = e.reporter_id
LEFT JOIN discussion d     ON d.discussion_id = e.discussion_id
LEFT JOIN comment cm       ON cm.comment_id = e.comment_id
LEFT JOIN discussion cmd   ON cmd.discussion_id = cm.discussion_id
LEFT JOIN resource r       ON r.resource_id = e.resource_id
LEFT JOIN community com    ON com.community_id =
                              COALESCE(d.community_id, cmd.community_id, r.community_id)
WHERE e.status = 'pending';


-- Members of each community with their name and role (community circle)
CREATE OR REPLACE VIEW v_community_members AS
SELECT m.community_id, m.user_id, m.join_date, u.display_name, u.role
FROM membership m
JOIN user u ON u.user_id = m.user_id;

-- One discussion with its author and community (discussion page)
CREATE OR REPLACE VIEW v_discussion_detail AS
SELECT d.discussion_id, d.title, d.content, d.creation_date, d.status,
       d.user_id, d.community_id,
       u.display_name AS author_name, u.role AS author_role,
       c.name AS community_name, c.status AS community_status
FROM discussion d
JOIN user u      ON u.user_id = d.user_id
JOIN community c ON c.community_id = d.community_id;

-- Comments with their author and discussion (comment thread, edit page)
CREATE OR REPLACE VIEW v_comment_thread AS
SELECT cm.comment_id, cm.content, cm.creation_date, cm.user_id,
       cm.discussion_id, cm.parent_comment_id,
       u.display_name AS author_name, u.role AS author_role,
       d.title AS discussion_title, d.community_id
FROM comment cm
JOIN user u       ON u.user_id = cm.user_id
JOIN discussion d ON d.discussion_id = cm.discussion_id;

-- Tags of each discussion (tag list, popular tags in a community)
CREATE OR REPLACE VIEW v_discussion_tags AS
SELECT dt.discussion_id, d.community_id, t.tag_id, t.name AS tag_name
FROM discussion_tag dt
JOIN tag t        ON t.tag_id = dt.tag_id
JOIN discussion d ON d.discussion_id = dt.discussion_id;

-- Resources with category, community, topic, and author (library, community page)
CREATE OR REPLACE VIEW v_resource_list AS
SELECT r.resource_id, r.title, r.url, r.content, r.creation_date, r.status,
       r.user_id, r.community_id, r.category_id,
       rc.name AS category, c.name AS community_name, ht.name AS topic_name,
       u.display_name AS author
FROM resource r
JOIN resource_category rc ON rc.category_id = r.category_id
JOIN community c          ON c.community_id = r.community_id
JOIN health_topic ht      ON ht.topic_id = c.topic_id
JOIN user u               ON u.user_id = r.user_id;

-- Every exception (any status) with the content it points to (moderation, my reports)
CREATE OR REPLACE VIEW v_report_list AS
SELECT
  e.exception_id, e.reason, e.details, e.report_date, e.status, e.resolution_date,
  e.reporter_id, e.reviewer_id,
  rep.display_name AS reporter,
  rev.display_name AS reviewer,
  CASE
    WHEN e.discussion_id IS NOT NULL THEN 'discussion'
    WHEN e.comment_id    IS NOT NULL THEN 'comment'
    ELSE 'resource'
  END AS content_type,
  COALESCE(e.discussion_id, e.comment_id, e.resource_id) AS content_id,
  LEFT(COALESCE(d.title, cm.content, r.title), 120) AS content_preview,
  COALESCE(d.discussion_id, cm.discussion_id) AS discussion_id,
  com.community_id,
  com.name AS community_name
FROM content_exception e
JOIN user rep            ON rep.user_id = e.reporter_id
LEFT JOIN user rev       ON rev.user_id = e.reviewer_id
LEFT JOIN discussion d   ON d.discussion_id = e.discussion_id
LEFT JOIN comment cm     ON cm.comment_id = e.comment_id
LEFT JOIN discussion cmd ON cmd.discussion_id = cm.discussion_id
LEFT JOIN resource r     ON r.resource_id = e.resource_id
LEFT JOIN community com  ON com.community_id =
                            COALESCE(d.community_id, cmd.community_id, r.community_id);

-- Activity counts for each user (profile page)
CREATE OR REPLACE VIEW v_user_activity AS
SELECT
  u.user_id,
  (SELECT COUNT(*) FROM membership m WHERE m.user_id = u.user_id) AS communities,
  (SELECT COUNT(*) FROM discussion d WHERE d.user_id = u.user_id) AS discussions,
  (SELECT COUNT(*) FROM comment cm   WHERE cm.user_id = u.user_id) AS comments,
  (SELECT COUNT(*) FROM resource r
    WHERE r.user_id = u.user_id AND r.status = 'active') AS resources
FROM user u;

-- Communities each user joined (profile page)
CREATE OR REPLACE VIEW v_user_memberships AS
SELECT m.user_id, m.community_id, m.join_date, c.name AS community_name, c.status
FROM membership m
JOIN community c ON c.community_id = m.community_id;

-- Health topics each user follows (profile page, home page labels)
CREATE OR REPLACE VIEW v_user_topics AS
SELECT ui.user_id, ui.topic_id, ht.name AS topic_name
FROM user_interest ui
JOIN health_topic ht ON ht.topic_id = ui.topic_id;
