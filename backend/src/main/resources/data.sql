-- seed data for user
INSERT IGNORE INTO users (email, first_name, last_name, password) VALUES ('samanthaadebayo@yahoo.com','Samantha', 'Adebayo', '$2a$12$VobmH.YDf5H9QwbUgunwtucQG5BM29yRv99glOd/uoypBW4CY3dUC' );
INSERT IGNORE INTO users (email, first_name, last_name, password) VALUES ('davitkt@yahoo.com','David', 'Lance', '$2a$12$gAdGEN2c6Etj9UAtp84c2ePKu/wPRKZ4umHkwWbePULxeNomNQNg6' );
INSERT IGNORE INTO users (email, first_name, last_name, password) VALUES ('adaeze@yahoo.com', 'Adaeze', 'Chukwu', '$2a$12$gAdGEN2c6Etj9UAtp84c2ePKu/wPRKZ4umHkwWbePULxeNomNQNg6');

-- seed data for circle
INSERT IGNORE INTO circles (name, contribution_amount, frequency, max_members, start_date, invite_code, current_cycle, organiser_id) SELECT 'FamilyCircle', 100,'BIWEEKLY', 5, '2026-09-12', 'AJO-0966', 1, u.id FROM users u WHERE u.email = 'samanthaadebayo@yahoo.com';;

INSERT IGNORE INTO circles (name, contribution_amount, frequency, max_members, start_date, invite_code, current_cycle, organiser_id) SELECT 'FriendsCircle', 50, 'WEEKLY', 8, '2026-09-15', 'AJO-1142', 1, u.id FROM users u WHERE u.email = 'davitkt@yahoo.com';

INSERT IGNORE INTO circles (name, contribution_amount, frequency, max_members, start_date, invite_code, current_cycle, organiser_id) SELECT 'UniGroupCircle', 30, 'WEEKLY', 10, '2026-09-20', 'AJO-3021', 1, u.id FROM users u WHERE u.email = 'adaeze@yahoo.com';