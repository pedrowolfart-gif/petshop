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

CREATE TABLE produtos(
    id SERIAL PRIMARY KEY,
    item VARCHAR(100) not null,
    qtd_estoque int,
    custo_unitario decimal(10, 2)
)

insert into produtos (item, qtd_estoque, custo_unitario)
values
('LCI', 8, 1000),
('LCA', 6, 1000),
('MXRF11', 50, 10.50),
('CPFF11', 40, 8.90),
('Tesouro selic', 3, 1200),
('tesouro IPC', 2, 1500),
('PETR4', 20, 38.50),
('VALE3', 15, 65),
('ITUB4', 25, 32)

select * from produtos

select 
id,
qtd_estoque,
custo_unitario,
(qtd_estoque * custo_unitario) as valor_total_estoque from produtos
