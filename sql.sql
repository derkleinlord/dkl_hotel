CREATE TABLE IF NOT EXISTS hotel_room_versions (
    job VARCHAR(50) NOT NULL,
    room INT NOT NULL,
    version INT NOT NULL DEFAULT 1,
    PRIMARY KEY (job, room)
);

CREATE TABLE IF NOT EXISTS hotel_staff_versions (
    job VARCHAR(50) NOT NULL PRIMARY KEY,
    version INT NOT NULL DEFAULT 1
);