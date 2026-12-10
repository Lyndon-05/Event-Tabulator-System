-- Proposed storage for the Top 6 method and auditable tie decisions.
-- Do not run until the application integration has been completed and tested.
-- Back up the database and verify its existing schema before applying.
CREATE TABLE competition_pageant_top_six_methods (
    event_id INT UNSIGNED NOT NULL PRIMARY KEY,
    method VARCHAR(20) NOT NULL DEFAULT 'percentage',
    updated_by INT UNSIGNED NOT NULL,
    updated_at DATETIME NOT NULL,
    CONSTRAINT pg_top6_method_event_fk FOREIGN KEY (event_id) REFERENCES competitions(event_id),
    CONSTRAINT pg_top6_method_user_fk FOREIGN KEY (updated_by) REFERENCES users(user_id)
) ENGINE=InnoDB;

CREATE TABLE competition_pageant_top_six_tie_decisions (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    event_id INT UNSIGNED NOT NULL,
    division VARCHAR(2) NOT NULL,
    category_id BIGINT UNSIGNED NULL,
    ordered_entry_ids TEXT NOT NULL,
    reason TEXT NOT NULL,
    decided_by INT UNSIGNED NOT NULL,
    decided_at DATETIME NOT NULL,
    CONSTRAINT pg_top6_tie_event_fk FOREIGN KEY (event_id) REFERENCES competition_pageant_advancements(event_id),
    CONSTRAINT pg_top6_tie_category_fk FOREIGN KEY (category_id) REFERENCES competition_pageant_categories(id),
    CONSTRAINT pg_top6_tie_user_fk FOREIGN KEY (decided_by) REFERENCES users(user_id)
) ENGINE=InnoDB;

CREATE TABLE competition_pageant_top_six_order (
    event_id INT UNSIGNED NOT NULL,
    entry_id INT UNSIGNED NOT NULL,
    position SMALLINT UNSIGNED NOT NULL,
    PRIMARY KEY (event_id, entry_id),
    CONSTRAINT pg_top6_order_entry_fk FOREIGN KEY (event_id, entry_id)
        REFERENCES competition_pageant_advancement_entries(event_id, entry_id)
) ENGINE=InnoDB;