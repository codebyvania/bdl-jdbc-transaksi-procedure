CREATE TABLE akun (
id SERIAL PRIMARY KEY,
nama VARCHAR(100) NOT NULL,
saldo DECIMAL(10, 2) NOT NULL
);

INSERT INTO akun (nama, saldo) VALUES
('Akun A', 5000.00),
('Akun B', 10000.00),
('Akun C', 7000.00);

CREATE OR REPLACE PROCEDURE tambah_saldo(p_id INT, p_jumlah float8)
LANGUAGE plpgsql
AS $$
BEGIN
UPDATE akun SET saldo = saldo + p_jumlah WHERE id = p_id;
END;
$$;

CREATE OR REPLACE PROCEDURE kurangi_saldo(p_id INT, p_jumlah float8)
LANGUAGE plpgsql
AS $$
BEGIN
IF EXISTS (SELECT 1 FROM akun WHERE id = p_id AND saldo >= p_jumlah) THEN
UPDATE akun SET saldo = saldo - p_jumlah WHERE id = p_id;
ELSE
RAISE EXCEPTION 'Saldo tidak mencukupi';
END IF;
END;
$$;

CREATE OR REPLACE PROCEDURE transfer_saldo(p_pengirim INT, p_penerima INT, p_jumlah float8)
LANGUAGE plpgsql
AS $$
BEGIN
CALL kurangi_saldo(p_pengirim, p_jumlah); -- Kurangi saldo pengirim
CALL tambah_saldo(p_penerima, p_jumlah); -- Tambah saldo penerima
END;
$$;
