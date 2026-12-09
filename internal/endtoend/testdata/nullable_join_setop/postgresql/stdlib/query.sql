-- name: LeftJoinExtension :many
SELECT u.id, u.name, e.nickname, e.bio
FROM users u
LEFT JOIN user_extensions e ON e.user_id = u.id;

-- name: DerivedExtensionLeftJoin :many
SELECT u.id, u.name, e.nickname, e.bio
FROM users u
LEFT JOIN (
  SELECT user_id, nickname, bio
  FROM user_extensions
) e ON e.user_id = u.id;

-- name: UnionRequiredAndOptional :many
SELECT u.id, u.name, e.nickname, e.bio
FROM users u
INNER JOIN user_extensions e ON e.user_id = u.id
UNION ALL
SELECT u.id, u.name, e.nickname, e.bio
FROM users u
LEFT JOIN user_extensions e ON e.user_id = u.id;
