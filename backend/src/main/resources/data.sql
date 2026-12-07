-- seed data for user
INSERT IGNORE INTO users (email, first_name, last_name, password) VALUES ('tsimbiat@yahoo.com','Simbiat', 'Taofeek', '$2a$12$VobmH.YDf5H9QwbUgunwtucQG5BM29yRv99glOd/uoypBW4CY3dUC' );
INSERT IGNORE INTO users (email, first_name, last_name, password) VALUES ('davitkt@yahoo.com','David', 'Lance', '$2a$12$LB06CGRWjBc8I02g4blbs.Z8TKhM1DEqSMY9mm6o62h4RA6YuwP5W' );
INSERT IGNORE INTO users (email, first_name, last_name, password) VALUES ('tayeTaofeek@yahoo.com','Jumoke', 'Taofeek', '$2a$12$9LZSJ1aJ0GVkQhXrjcnVyOo3wJQpgJ9Yk/lSM2F.OX7sHoP7Mbg.m' );
INSERT IGNORE INTO users (email, first_name, last_name, password) VALUES ('adaeze@yahoo.com', 'Adaeze', 'Chukwu', '$2a$12$gAdGEN2c6Etj9UAtp84c2ePKu/wPRKZ4umHkwWbePULxeNomNQNg6');

-- seed data for circle
INSERT IGNORE INTO circles (name, contribution_amount, frequency, max_members, start_date, invite_code, current_cycle, organiser_id) SELECT 'FamilyCircle', 100,'BIWEEKLY', 5, '2026-09-12', 'AJO-0966', 1, u.id FROM users u WHERE u.email = 'tsimbiat@yahoo.com';;

INSERT IGNORE INTO circles (name, contribution_amount, frequency, max_members, start_date, invite_code, current_cycle, organiser_id) SELECT 'FriendsCircle', 50, 'WEEKLY', 8, '2026-09-15', 'AJO-1142', 1, u.id FROM users u WHERE u.email = 'davitkt@yahoo.com';

INSERT IGNORE INTO circles (name, contribution_amount, frequency, max_members, start_date, invite_code, current_cycle, organiser_id) SELECT 'WorkCircle', 250, 'MONTHLY', 6, '2026-10-01', 'AJO-2384', 1, u.id FROM users u WHERE u.email = 'tayeTaofeek@yahoo.com';

INSERT IGNORE INTO circles (name, contribution_amount, frequency, max_members, start_date, invite_code, current_cycle, organiser_id) SELECT 'UniGroupCircle', 30, 'WEEKLY', 10, '2026-09-20', 'AJO-3021', 1, u.id FROM users u WHERE u.email = 'adaeze@yahoo.com';