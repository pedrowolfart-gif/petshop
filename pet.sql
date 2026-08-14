CREATE TABLE servicos (
    id_servico SERIAL PRIMARY KEY,
    nome_servico VARCHAR(100) NOT NULL,
    preco NUMERIC(10, 2) NOT NULL
);


CREATE TABLE animais (
    id_animal SERIAL PRIMARY KEY,
    nome_animal VARCHAR(100) NOT NULL,
    especie VARCHAR(50) NOT NULL,
    raca VARCHAR(50),
    id_servico INT
);


INSERT INTO servicos (nome_servico, preco) VALUES
('Banho e Tosa', 80.00),
('Consulta Veterinária', 150.00),
('Corte de Unhas', 30.00),
('Vacinação', 90.00);


INSERT INTO animais (nome_animal, especie, raca, id_animal) VALUES
('Rex', 'Cachorro', 'Pastor Alemão', 1),
('Miau', 'Gato', 'Persa', 2),
('Thor', 'Cachorro', 'Golden Retriever', 3),
('Bob', 'Cachorro', 'Poodle', 4),
('Luna', 'Gato', 'Siamês', 5);


SELECT 
    a.nome_animal AS pet,
    a.especie,
    a.raca,
    s.nome_servico AS servico,
    s.preco AS valor
FROM animais a
JOIN servicos s ON a.id_animal = s.id_servico;