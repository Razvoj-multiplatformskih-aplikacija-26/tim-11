BEGIN;

CREATE TABLE IF NOT EXISTS kljucevi_operacija (
    korisnik_id text NOT NULL REFERENCES korisnici(id) ON DELETE CASCADE,
    kljuc text NOT NULL CHECK (char_length(kljuc) BETWEEN 1 AND 255),
    otisak text NOT NULL,
    status integer,
    telo text,
    napravljen_u timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (korisnik_id, kljuc)
);

CREATE INDEX IF NOT EXISTS kljucevi_operacija_starost_idx
    ON kljucevi_operacija (napravljen_u);

COMMIT;