-- =====================================================================
-- Patient Support Community & Health Resource Platform
-- CS 5200 Final Project - Group ZhaparovNYesmakhanbetA
-- Step 1: Database schema (12 tables)
-- =====================================================================

DROP DATABASE IF EXISTS patient_support;
CREATE DATABASE patient_support
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE patient_support;

-- ---------------------------------------------------------------------
-- 1. user
-- ---------------------------------------------------------------------
CREATE TABLE user (
  user_id           INT AUTO_INCREMENT PRIMARY KEY,
  username          VARCHAR(50)  NOT NULL UNIQUE,
  email             VARCHAR(100) NOT NULL UNIQUE,
  phone_number      VARCHAR(20)  NULL,
  password_hash     VARCHAR(255) NOT NULL,
  display_name      VARCHAR(100) NOT NULL,
  registration_date DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  role              ENUM('member', 'moderator') NOT NULL DEFAULT 'member',
  CONSTRAINT chk_user_username_length CHECK (CHAR_LENGTH(username) >= 3),
  CONSTRAINT chk_user_email_format    CHECK (email LIKE '%_@_%._%')
) ENGINE = InnoDB;

-- ---------------------------------------------------------------------
-- 2. health_topic
-- ---------------------------------------------------------------------
CREATE TABLE health_topic (
  topic_id    INT AUTO_INCREMENT PRIMARY KEY,
  name        VARCHAR(100) NOT NULL UNIQUE,
  description TEXT         NULL
) ENGINE = InnoDB;

-- ---------------------------------------------------------------------
-- 3. user_interest  (User follows HealthTopic, M:N)
-- ---------------------------------------------------------------------
CREATE TABLE user_interest (
  user_id  INT NOT NULL,
  topic_id INT NOT NULL,
  PRIMARY KEY (user_id, topic_id),
  CONSTRAINT fk_interest_user FOREIGN KEY (user_id)
    REFERENCES user (user_id)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_interest_topic FOREIGN KEY (topic_id)
    REFERENCES health_topic (topic_id)
    ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE = InnoDB;

-- ---------------------------------------------------------------------
-- 4. community
-- ---------------------------------------------------------------------
CREATE TABLE community (
  community_id  INT AUTO_INCREMENT PRIMARY KEY,
  name          VARCHAR(100) NOT NULL UNIQUE,
  description   TEXT         NULL,
  creation_date DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  status        ENUM('active', 'archived') NOT NULL DEFAULT 'active',
  topic_id      INT          NOT NULL,
  CONSTRAINT fk_community_topic FOREIGN KEY (topic_id)
    REFERENCES health_topic (topic_id)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE = InnoDB;

-- ---------------------------------------------------------------------
-- 5. membership  (User joins Community, M:N)
-- ---------------------------------------------------------------------
CREATE TABLE membership (
  user_id      INT      NOT NULL,
  community_id INT      NOT NULL,
  join_date    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (user_id, community_id),
  CONSTRAINT fk_membership_user FOREIGN KEY (user_id)
    REFERENCES user (user_id)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_membership_community FOREIGN KEY (community_id)
    REFERENCES community (community_id)
    ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE = InnoDB;

-- ---------------------------------------------------------------------
-- 6. discussion
-- ---------------------------------------------------------------------
CREATE TABLE discussion (
  discussion_id INT AUTO_INCREMENT PRIMARY KEY,
  title         VARCHAR(200) NOT NULL,
  content       TEXT         NOT NULL,
  creation_date DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  status        ENUM('open', 'closed') NOT NULL DEFAULT 'open',
  user_id       INT          NOT NULL,
  community_id  INT          NOT NULL,
  CONSTRAINT chk_discussion_title   CHECK (CHAR_LENGTH(TRIM(title)) > 0),
  CONSTRAINT chk_discussion_content CHECK (CHAR_LENGTH(TRIM(content)) > 0),
  CONSTRAINT fk_discussion_user FOREIGN KEY (user_id)
    REFERENCES user (user_id)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_discussion_community FOREIGN KEY (community_id)
    REFERENCES community (community_id)
    ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE = InnoDB;

-- ---------------------------------------------------------------------
-- 7. comment  (replies to another comment through parent_comment_id)
-- ---------------------------------------------------------------------
CREATE TABLE comment (
  comment_id        INT AUTO_INCREMENT PRIMARY KEY,
  content           TEXT     NOT NULL,
  creation_date     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  user_id           INT      NOT NULL,
  discussion_id     INT      NOT NULL,
  parent_comment_id INT      NULL,
  CONSTRAINT chk_comment_content CHECK (CHAR_LENGTH(TRIM(content)) > 0),
  CONSTRAINT fk_comment_user FOREIGN KEY (user_id)
    REFERENCES user (user_id)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_comment_discussion FOREIGN KEY (discussion_id)
    REFERENCES discussion (discussion_id)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_comment_parent FOREIGN KEY (parent_comment_id)
    REFERENCES comment (comment_id)
    ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE = InnoDB;

-- ---------------------------------------------------------------------
-- 8. resource_category
-- ---------------------------------------------------------------------
CREATE TABLE resource_category (
  category_id INT AUTO_INCREMENT PRIMARY KEY,
  name        VARCHAR(100) NOT NULL UNIQUE,
  description TEXT         NULL
) ENGINE = InnoDB;

-- ---------------------------------------------------------------------
-- 9. resource  (soft delete: status = 'removed')
-- ---------------------------------------------------------------------
CREATE TABLE resource (
  resource_id   INT AUTO_INCREMENT PRIMARY KEY,
  title         VARCHAR(200) NOT NULL,
  url           VARCHAR(500) NOT NULL,
  content       TEXT         NOT NULL,
  creation_date DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  status        ENUM('active', 'removed') NOT NULL DEFAULT 'active',
  user_id       INT          NOT NULL,
  community_id  INT          NOT NULL,
  category_id   INT          NOT NULL,
  CONSTRAINT chk_resource_title   CHECK (CHAR_LENGTH(TRIM(title)) > 0),
  CONSTRAINT chk_resource_content CHECK (CHAR_LENGTH(TRIM(content)) > 0),
  CONSTRAINT chk_resource_url     CHECK (url LIKE 'http://%' OR url LIKE 'https://%'),
  CONSTRAINT fk_resource_user FOREIGN KEY (user_id)
    REFERENCES user (user_id)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_resource_community FOREIGN KEY (community_id)
    REFERENCES community (community_id)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_resource_category FOREIGN KEY (category_id)
    REFERENCES resource_category (category_id)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE = InnoDB;

-- ---------------------------------------------------------------------
-- 10. tag
-- ---------------------------------------------------------------------
CREATE TABLE tag (
  tag_id INT AUTO_INCREMENT PRIMARY KEY,
  name   VARCHAR(50) NOT NULL UNIQUE
) ENGINE = InnoDB;

-- ---------------------------------------------------------------------
-- 11. discussion_tag  (Discussion labeled with Tag, M:N, max 5 per discussion)
-- ---------------------------------------------------------------------
CREATE TABLE discussion_tag (
  discussion_id INT NOT NULL,
  tag_id        INT NOT NULL,
  PRIMARY KEY (discussion_id, tag_id),
  CONSTRAINT fk_dtag_discussion FOREIGN KEY (discussion_id)
    REFERENCES discussion (discussion_id)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_dtag_tag FOREIGN KEY (tag_id)
    REFERENCES tag (tag_id)
    ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE = InnoDB;

-- ---------------------------------------------------------------------
-- 12. content_exception  (Exception class: a complaint about one piece of content)
--     Exactly one of discussion_id / comment_id / resource_id is filled in.
--     This rule is enforced by triggers in Step 2, because MySQL does not
--     allow CHECK constraints on columns that use ON DELETE CASCADE.
-- ---------------------------------------------------------------------
CREATE TABLE content_exception (
  exception_id    INT AUTO_INCREMENT PRIMARY KEY,
  reason          ENUM('spam', 'misinformation', 'harassment',
                       'inappropriate', 'other') NOT NULL,
  details         TEXT     NULL,
  report_date     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  status          ENUM('pending', 'resolved', 'dismissed') NOT NULL DEFAULT 'pending',
  resolution_date DATETIME NULL,
  reporter_id     INT      NOT NULL,
  reviewer_id     INT      NULL,
  discussion_id   INT      NULL,
  comment_id      INT      NULL,
  resource_id     INT      NULL,
  CONSTRAINT chk_exception_resolution CHECK (
    (status = 'pending' AND resolution_date IS NULL)
    OR (status <> 'pending' AND resolution_date IS NOT NULL)
  ),
  CONSTRAINT chk_exception_dates CHECK (
    resolution_date IS NULL OR resolution_date >= report_date
  ),
  CONSTRAINT fk_exception_reporter FOREIGN KEY (reporter_id)
    REFERENCES user (user_id)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_exception_reviewer FOREIGN KEY (reviewer_id)
    REFERENCES user (user_id)
    ON UPDATE CASCADE ON DELETE SET NULL,
  CONSTRAINT fk_exception_discussion FOREIGN KEY (discussion_id)
    REFERENCES discussion (discussion_id)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_exception_comment FOREIGN KEY (comment_id)
    REFERENCES comment (comment_id)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_exception_resource FOREIGN KEY (resource_id)
    REFERENCES resource (resource_id)
    ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE = InnoDB;
