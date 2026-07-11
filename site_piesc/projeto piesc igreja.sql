-- Criação do Banco de Dados
CREATE DATABASE igreja_ponte_de_amor;

USE igreja_ponte_de_amor;

-- =====================================================
-- Tabela: Obreiros
-- =====================================================
CREATE TABLE obreiros (
    id_obreiro INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(20),
    email VARCHAR(100),
    data_nascimento DATE,
    ministerio VARCHAR(50),
    ativo BOOLEAN DEFAULT TRUE
);

-- =====================================================
-- Tabela: Disponibilidade
-- =====================================================
CREATE TABLE disponibilidade (
    id_disponibilidade INT AUTO_INCREMENT PRIMARY KEY,
    id_obreiro INT NOT NULL,
    data_disponivel DATE NOT NULL,
    periodo ENUM('Manhã', 'Tarde', 'Noite') NOT NULL,

    FOREIGN KEY (id_obreiro)
        REFERENCES obreiros(id_obreiro)
        ON DELETE CASCADE
);

-- =====================================================
-- Tabela: Eventos
-- =====================================================
CREATE TABLE eventos (
    id_evento INT AUTO_INCREMENT PRIMARY KEY,
    nome_evento VARCHAR(100) NOT NULL,
    tipo ENUM('Culto', 'Reunião', 'Ação Social', 'Visita') NOT NULL,
    data_evento DATE NOT NULL,
    horario TIME NOT NULL,
    local VARCHAR(100)
);

-- =====================================================
-- Tabela: Escalas
-- =====================================================
CREATE TABLE escalas (
    id_escala INT AUTO_INCREMENT PRIMARY KEY,
    id_evento INT NOT NULL,
    id_obreiro INT NOT NULL,
    funcao VARCHAR(50),
    status ENUM('Confirmado', 'Pendente', 'Ausente') DEFAULT 'Pendente',

    FOREIGN KEY (id_evento)
        REFERENCES eventos(id_evento)
        ON DELETE CASCADE,

    FOREIGN KEY (id_obreiro)
        REFERENCES obreiros(id_obreiro)
        ON DELETE CASCADE
);

-- =====================================================
-- Inserindo Obreiros
-- =====================================================
INSERT INTO obreiros
(nome, telefone, email, data_nascimento, ministerio)
VALUES
('Carlos Eduardo', '(44)99999-1111', 'carlos@email.com', '2000-05-10', 'Recepção'),
('Vitor Hugo', '(44)99999-2222', 'vitor@email.com', '2001-03-18', 'Louvor');

-- =====================================================
-- Inserindo Disponibilidades
-- =====================================================
INSERT INTO disponibilidade
(id_obreiro, data_disponivel, periodo)
VALUES
(1, '2026-08-02', 'Noite'),
(1, '2026-08-09', 'Noite'),
(2, '2026-08-02', 'Noite');

-- =====================================================
-- Inserindo Eventos
-- =====================================================
INSERT INTO eventos
(nome_evento, tipo, data_evento, horario, local)
VALUES
('Culto de Domingo', 'Culto', '2026-08-02', '19:00:00', 'Igreja Ponte de Amor'),
('Ação Social', 'Ação Social', '2026-08-15', '14:00:00', 'Comunidade');

-- =====================================================
-- Inserindo Escalas
-- =====================================================
INSERT INTO escalas
(id_evento, id_obreiro, funcao, status)
VALUES
(1, 1, 'Recepção', 'Confirmado'),
(1, 2, 'Louvor', 'Confirmado');

-- =====================================================
-- Consulta da Escala
-- =====================================================
SELECT
    e.nome_evento,
    e.data_evento,
    e.horario,
    o.nome AS obreiro,
    s.funcao,
    s.status
FROM escalas s
INNER JOIN obreiros o
    ON s.id_obreiro = o.id_obreiro
INNER JOIN eventos e
    ON s.id_evento = e.id_evento
ORDER BY e.data_evento, e.horario;