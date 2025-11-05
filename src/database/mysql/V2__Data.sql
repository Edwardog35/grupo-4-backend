
INSERT INTO CATEGORIES (id, category) VALUES
(1, 'chaquetas'),
(2, 'pantalones'),
(3, 'zapatillas'),
(4, 'polerones'),
(5, 'vestidos'),
(6, 'camisas'),
(7, 'faldas'),
(8, 'buzos'),
(9, 'sandalias');

INSERT INTO SIZES (id, size) VALUES
(1, 'new born'),
(2, '0 a 3 meses'),
(3, '3 a 6 meses'),
(4, '6 a 9 meses'),
(5, '9 a 12 meses'),
(6, '12 a 18 meses'),
(7, '18 a 24 meses'),
(8, '1 años'),
(9, '2 años'),
(10, '3 años');

INSERT INTO STATES (id, state) VALUES
(1, 'nuevo'),
(2, 'sin detalle'),
(3, 'poco uso'),
(4, 'como nuevo');

INSERT INTO GENDERS (id, gender) VALUES
(1, 'masculino'),
(2, 'femenino'),
(3, 'unisex');


INSERT INTO AUTH (id, name, lastname, phone, email, password) VALUES
('a1b2c3d4-e5f6-7890-abcd-ef1234567891', 'Juan', 'Pérez', '+56912345678', 'juan.perez@test.cl', '$2b$10$hashedpassword1'),
('a1b2c3d4-e5f6-7890-abcd-ef1234567892', 'María', 'González', '+56987654321', 'maria.gonzalez@test.cl', '$2b$10$hashedpassword2'),
('a1b2c3d4-e5f6-7890-abcd-ef1234567893', 'Carlos', 'López', '+56911223344', 'carlos.lopez@test.cl', '$2b$10$hashedpassword3'),
('a1b2c3d4-e5f6-7890-abcd-ef1234567894', 'Ana', 'Martínez', '+56955667788', 'ana.martinez@test.cl', '$2b$10$hashedpassword4'),
('a1b2c3d4-e5f6-7890-abcd-ef1234567895', 'Pedro', 'Sánchez', '+56999887766', 'pedro.sanchez@test.cl', '$2b$10$hashedpassword5'),
('a1b2c3d4-e5f6-7890-abcd-ef1234567896', 'Laura', 'Rodríguez', '+56944332211', 'laura.rodriguez@test.cl', '$2b$10$hashedpassword6'),
('a1b2c3d4-e5f6-7890-abcd-ef1234567897', 'Diego', 'Fernández', '+56966778899', 'diego.fernandez@test.cl', '$2b$10$hashedpassword7'),
('a1b2c3d4-e5f6-7890-abcd-ef1234567898', 'Sofía', 'García', '+56922334455', 'sofia.garcia@test.cl', '$2b$10$hashedpassword8'),
('a1b2c3d4-e5f6-7890-abcd-ef1234567899', 'Miguel', 'Torres', '+56977889900', 'miguel.torres@test.cl', '$2b$10$hashedpassword9'),
('a1b2c3d4-e5f6-7890-abcd-ef1234567800', 'Elena', 'Ramírez', '+56933445566', 'elena.ramirez@test.cl', '$2b$10$hashedpassword10');


INSERT INTO USERS (id, auth_id, is_active, role, login_attempts, created_at, updated_at) VALUES
('b1c2d3e4-f5g6-7890-bcde-fg1234567891', 'a1b2c3d4-e5f6-7890-abcd-ef1234567891', true, 'user', 0, NOW(), NOW()),
('b1c2d3e4-f5g6-7890-bcde-fg1234567892', 'a1b2c3d4-e5f6-7890-abcd-ef1234567892', true, 'user', 0, NOW(), NOW()),
('b1c2d3e4-f5g6-7890-bcde-fg1234567893', 'a1b2c3d4-e5f6-7890-abcd-ef1234567893', true, 'premium', 0, NOW(), NOW()),
('b1c2d3e4-f5g6-7890-bcde-fg1234567894', 'a1b2c3d4-e5f6-7890-abcd-ef1234567894', true, 'user', 0, NOW(), NOW()),
('b1c2d3e4-f5g6-7890-bcde-fg1234567895', 'a1b2c3d4-e5f6-7890-abcd-ef1234567895', true, 'user', 0, NOW(), NOW()),
('b1c2d3e4-f5g6-7890-bcde-fg1234567896', 'a1b2c3d4-e5f6-7890-abcd-ef1234567896', true, 'premium', 0, NOW(), NOW()),
('b1c2d3e4-f5g6-7890-bcde-fg1234567897', 'a1b2c3d4-e5f6-7890-abcd-ef1234567897', true, 'user', 0, NOW(), NOW()),
('b1c2d3e4-f5g6-7890-bcde-fg1234567898', 'a1b2c3d4-e5f6-7890-abcd-ef1234567898', true, 'user', 0, NOW(), NOW()),
('b1c2d3e4-f5g6-7890-bcde-fg1234567899', 'a1b2c3d4-e5f6-7890-abcd-ef1234567899', true, 'admin', 0, NOW(), NOW()),
('b1c2d3e4-f5g6-7890-bcde-fg1234567800', 'a1b2c3d4-e5f6-7890-abcd-ef1234567800', true, 'developer', 0, NOW(), NOW());


INSERT INTO ADD_PRODUCT (id, name, description, quantity, price, category, state, gender, size) VALUES
('c1d2e3f4-g5h6-7890-cdef-gh1234567891', 'chaqueta invierno niño', 'Chaqueta térmica impermeable para niños, con forro polar interior y capucha desmontable.', 4, 35000, 1, 4, 1, 1),
('c1d2e3f4-g5h6-7890-cdef-gh1234567892', 'pantalón jeans niña', 'Jeans elasticados para niñas, corte slim fit, color azul oscuro.', 6, 22000, 2, 3, 2, 2),
('c1d2e3f4-g5h6-7890-cdef-gh1234567893', 'zapatillas deportivas unisex', 'Zapatillas deportivas livianas, con suela antideslizante y ventilación.', 10, 28000, 3, 2, 3, 3),
('c1d2e3f4-g5h6-7890-cdef-gh1234567894', 'polerón niño', 'Polerón de algodón con cierre frontal y bolsillos, ideal para días fríos de otoño e invierno.', 5, 18000, 4, 4, 1, 4),
('c1d2e3f4-g5h6-7890-cdef-gh1234567895', 'vestido niña verano', 'Vestido de algodón fresco, estampado floral, ideal para niñas en días soleados.', 3, 25000, 5, 3, 2, 5),
('c1d2e3f4-g5h6-7890-cdef-gh1234567896', 'camisa manga larga niño', 'Camisa de algodón 100%, color celeste, con botones al frente y bolsillo lateral.', 7, 21000, 6, 2, 1, 6),
('c1d2e3f4-g5h6-7890-cdef-gh1234567897', 'falda plisada niña', 'Falda plisada en tela ligera, color rosado pastel, con elástico ajustable en la cintura.', 4, 19000, 7, 4, 2, 7),
('c1d2e3f4-g5h6-7890-cdef-gh1234567898', 'buzo deportivo unisex', 'Conjunto deportivo de dos piezas (chaqueta + pantalón), material respirable, ideal para actividad física.', 8, 30000, 8, 3, 3, 8),
('c1d2e3f4-g5h6-7890-cdef-gh1234567899', 'chaqueta jeans niña', 'Chaqueta de mezclilla clásica, resistente y con bolsillos frontales, tallas 6 a 10 años.', 5, 27000, 1, 2, 2, 9),
('c1d2e3f4-g5h6-7890-cdef-gh1234567800', 'sandalias verano unisex', 'Sandalias cómodas con ajuste de velcro, suela antideslizante, disponibles en tallas 25 a 30.', 12, 15000, 9, 4, 3, 10);


INSERT INTO PRODUCTS (id, add_product_id, available, outstanding, created_at, updated_at) VALUES
('d1e2f3g4-h5i6-7890-defg-hi1234567891', 'c1d2e3f4-g5h6-7890-cdef-gh1234567891', true, true, NOW(), NOW()),
('d1e2f3g4-h5i6-7890-defg-hi1234567892', 'c1d2e3f4-g5h6-7890-cdef-gh1234567892', true, false, NOW(), NOW()),
('d1e2f3g4-h5i6-7890-defg-hi1234567893', 'c1d2e3f4-g5h6-7890-cdef-gh1234567893', true, true, NOW(), NOW()),
('d1e2f3g4-h5i6-7890-defg-hi1234567894', 'c1d2e3f4-g5h6-7890-cdef-gh1234567894', true, false, NOW(), NOW()),
('d1e2f3g4-h5i6-7890-defg-hi1234567895', 'c1d2e3f4-g5h6-7890-cdef-gh1234567895', true, true, NOW(), NOW()),
('d1e2f3g4-h5i6-7890-defg-hi1234567896', 'c1d2e3f4-g5h6-7890-cdef-gh1234567896', true, false, NOW(), NOW()),
('d1e2f3g4-h5i6-7890-defg-hi1234567897', 'c1d2e3f4-g5h6-7890-cdef-gh1234567897', true, true, NOW(), NOW()),
('d1e2f3g4-h5i6-7890-defg-hi1234567898', 'c1d2e3f4-g5h6-7890-cdef-gh1234567898', true, false, NOW(), NOW()),
('d1e2f3g4-h5i6-7890-defg-hi1234567899', 'c1d2e3f4-g5h6-7890-cdef-gh1234567899', true, true, NOW(), NOW()),
('d1e2f3g4-h5i6-7890-defg-hi1234567800', 'c1d2e3f4-g5h6-7890-cdef-gh1234567800', true, false, NOW(), NOW());


INSERT INTO CARTS (id, user_id) VALUES
('e1f2g3h4-i5j6-7890-efgh-ij1234567891', 'b1c2d3e4-f5g6-7890-bcde-fg1234567891'),
('e1f2g3h4-i5j6-7890-efgh-ij1234567892', 'b1c2d3e4-f5g6-7890-bcde-fg1234567892'),
('e1f2g3h4-i5j6-7890-efgh-ij1234567893', 'b1c2d3e4-f5g6-7890-bcde-fg1234567893'),
('e1f2g3h4-i5j6-7890-efgh-ij1234567894', 'b1c2d3e4-f5g6-7890-bcde-fg1234567894'),
('e1f2g3h4-i5j6-7890-efgh-ij1234567895', 'b1c2d3e4-f5g6-7890-bcde-fg1234567895'),
('e1f2g3h4-i5j6-7890-efgh-ij1234567896', 'b1c2d3e4-f5g6-7890-bcde-fg1234567896'),
('e1f2g3h4-i5j6-7890-efgh-ij1234567897', 'b1c2d3e4-f5g6-7890-bcde-fg1234567897'),
('e1f2g3h4-i5j6-7890-efgh-ij1234567898', 'b1c2d3e4-f5g6-7890-bcde-fg1234567898'),
('e1f2g3h4-i5j6-7890-efgh-ij1234567899', 'b1c2d3e4-f5g6-7890-bcde-fg1234567899'),
('e1f2g3h4-i5j6-7890-efgh-ij1234567800', 'b1c2d3e4-f5g6-7890-bcde-fg1234567800');


INSERT INTO CART_ITEMS (id, cart_id, product_id, quantity) VALUES
('f1g2h3i4-j5k6-7890-fghi-jk1234567891', 'e1f2g3h4-i5j6-7890-efgh-ij1234567891', 'd1e2f3g4-h5i6-7890-defg-hi1234567891', 1),
('f1g2h3i4-j5k6-7890-fghi-jk1234567892', 'e1f2g3h4-i5j6-7890-efgh-ij1234567892', 'd1e2f3g4-h5i6-7890-defg-hi1234567892', 1),
('f1g2h3i4-j5k6-7890-fghi-jk1234567893', 'e1f2g3h4-i5j6-7890-efgh-ij1234567893', 'd1e2f3g4-h5i6-7890-defg-hi1234567893', 1),
('f1g2h3i4-j5k6-7890-fghi-jk1234567894', 'e1f2g3h4-i5j6-7890-efgh-ij1234567894', 'd1e2f3g4-h5i6-7890-defg-hi1234567894', 1),
('f1g2h3i4-j5k6-7890-fghi-jk1234567895', 'e1f2g3h4-i5j6-7890-efgh-ij1234567895', 'd1e2f3g4-h5i6-7890-defg-hi1234567895', 1),
('f1g2h3i4-j5k6-7890-fghi-jk1234567896', 'e1f2g3h4-i5j6-7890-efgh-ij1234567896', 'd1e2f3g4-h5i6-7890-defg-hi1234567896', 1),
('f1g2h3i4-j5k6-7890-fghi-jk1234567897', 'e1f2g3h4-i5j6-7890-efgh-ij1234567897', 'd1e2f3g4-h5i6-7890-defg-hi1234567897', 1),
('f1g2h3i4-j5k6-7890-fghi-jk1234567898', 'e1f2g3h4-i5j6-7890-efgh-ij1234567898', 'd1e2f3g4-h5i6-7890-defg-hi1234567898', 1),
('f1g2h3i4-j5k6-7890-fghi-jk1234567899', 'e1f2g3h4-i5j6-7890-efgh-ij1234567899', 'd1e2f3g4-h5i6-7890-defg-hi1234567899', 1),
('f1g2h3i4-j5k6-7890-fghi-jk1234567800', 'e1f2g3h4-i5j6-7890-efgh-ij1234567800', 'd1e2f3g4-h5i6-7890-defg-hi1234567800', 1);


INSERT INTO ORDERS (id, cart_id, created_at) VALUES
('g1h2i3j4-k5l6-7890-ghij-kl1234567891', 'e1f2g3h4-i5j6-7890-efgh-ij1234567891', NOW()),
('g1h2i3j4-k5l6-7890-ghij-kl1234567892', 'e1f2g3h4-i5j6-7890-efgh-ij1234567892', NOW()),
('g1h2i3j4-k5l6-7890-ghij-kl1234567893', 'e1f2g3h4-i5j6-7890-efgh-ij1234567893', NOW()),
('g1h2i3j4-k5l6-7890-ghij-kl1234567894', 'e1f2g3h4-i5j6-7890-efgh-ij1234567894', NOW()),
('g1h2i3j4-k5l6-7890-ghij-kl1234567895', 'e1f2g3h4-i5j6-7890-efgh-ij1234567895', NOW()),
('g1h2i3j4-k5l6-7890-ghij-kl1234567896', 'e1f2g3h4-i5j6-7890-efgh-ij1234567896', NOW()),
('g1h2i3j4-k5l6-7890-ghij-kl1234567897', 'e1f2g3h4-i5j6-7890-efgh-ij1234567897', NOW()),
('g1h2i3j4-k5l6-7890-ghij-kl1234567898', 'e1f2g3h4-i5j6-7890-efgh-ij1234567898', NOW()),
('g1h2i3j4-k5l6-7890-ghij-kl1234567899', 'e1f2g3h4-i5j6-7890-efgh-ij1234567899', NOW()),
('g1h2i3j4-k5l6-7890-ghij-kl1234567800', 'e1f2g3h4-i5j6-7890-efgh-ij1234567800', NOW());


INSERT INTO ORDER_ITEMS (id, order_id, product_id, price, quantity) VALUES
('h1i2j3k4-l5m6-7890-hijk-lm1234567891', 'g1h2i3j4-k5l6-7890-ghij-kl1234567891', 'd1e2f3g4-h5i6-7890-defg-hi1234567891', 35000, 1),
('h1i2j3k4-l5m6-7890-hijk-lm1234567892', 'g1h2i3j4-k5l6-7890-ghij-kl1234567892', 'd1e2f3g4-h5i6-7890-defg-hi1234567892', 22000, 1),
('h1i2j3k4-l5m6-7890-hijk-lm1234567893', 'g1h2i3j4-k5l6-7890-ghij-kl1234567893', 'd1e2f3g4-h5i6-7890-defg-hi1234567893', 28000, 1),
('h1i2j3k4-l5m6-7890-hijk-lm1234567894', 'g1h2i3j4-k5l6-7890-ghij-kl1234567894', 'd1e2f3g4-h5i6-7890-defg-hi1234567894', 18000, 1),
('h1i2j3k4-l5m6-7890-hijk-lm1234567895', 'g1h2i3j4-k5l6-7890-ghij-kl1234567895', 'd1e2f3g4-h5i6-7890-defg-hi1234567895', 25000, 1),
('h1i2j3k4-l5m6-7890-hijk-lm1234567896', 'g1h2i3j4-k5l6-7890-ghij-kl1234567896', 'd1e2f3g4-h5i6-7890-defg-hi1234567896', 21000, 1),
('h1i2j3k4-l5m6-7890-hijk-lm1234567897', 'g1h2i3j4-k5l6-7890-ghij-kl1234567897', 'd1e2f3g4-h5i6-7890-defg-hi1234567897', 19000, 1),
('h1i2j3k4-l5m6-7890-hijk-lm1234567898', 'g1h2i3j4-k5l6-7890-ghij-kl1234567898', 'd1e2f3g4-h5i6-7890-defg-hi1234567898', 30000, 1),
('h1i2j3k4-l5m6-7890-hijk-lm1234567899', 'g1h2i3j4-k5l6-7890-ghij-kl1234567899', 'd1e2f3g4-h5i6-7890-defg-hi1234567899', 27000, 1),
('h1i2j3k4-l5m6-7890-hijk-lm1234567800', 'g1h2i3j4-k5l6-7890-ghij-kl1234567800', 'd1e2f3g4-h5i6-7890-defg-hi1234567800', 15000, 1);