CREATE TABLE curso (
    id_curso INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    carga_horaria_total INT NOT NULL,
    turno VARCHAR(20) NOT NULL,
    CHECK (carga_horaria_total > 0),
    CHECK (turno IN ('Matutino', 'Vespertino', 'Noturno'))
);

CREATE TABLE professor (
    id_professor INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf CHAR(11) NOT NULL UNIQUE,
    e_mail VARCHAR(50) NOT NULL,
    titulacao VARCHAR(50) NOT NULL,
    data_admissao DATE NOT NULL
);

CREATE TABLE aluno (
    id_aluno INT AUTO_INCREMENT PRIMARY KEY,
    ra VARCHAR(20) NOT NULL UNIQUE,
    nome VARCHAR(100) NOT NULL,
    idade INT,
    data_de_nacimento DATE NOT NULL,
    cpf CHAR(11) NOT NULL UNIQUE,
    e_mail VARCHAR(100) NOT NULL UNIQUE,
    semestre INT,
    id_curso INT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Ativo',
    FOREIGN KEY (id_curso) REFERENCES curso(id_curso),
    CHECK (status IN ('Ativo', 'Trancado', 'Formado'))
);

CREATE TABLE disciplina (
    id_disciplina INT AUTO_INCREMENT PRIMARY KEY,
    id_curso INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    carga_horaria INT NOT NULL,
    periodo INT NOT NULL,
    FOREIGN KEY (id_curso) REFERENCES curso(id_curso),
    CHECK (carga_horaria > 0),
    CHECK (periodo > 0)
);

CREATE TABLE pre_requisito (
    id_disciplina INT NOT NULL,
    id_disciplina_requisito INT NOT NULL,
    PRIMARY KEY (id_disciplina, id_disciplina_requisito),
    FOREIGN KEY (id_disciplina) REFERENCES disciplina(id_disciplina),
    FOREIGN KEY (id_disciplina_requisito) REFERENCES disciplina(id_disciplina),
    CHECK (id_disciplina <> id_disciplina_requisito)
);

CREATE TABLE turma (
    id_turma INT AUTO_INCREMENT PRIMARY KEY,
    id_disciplina INT NOT NULL,
    id_professor INT NOT NULL,
    semestre VARCHAR(6) NOT NULL,
    vagas INT NOT NULL,
    total_aulas INT NOT NULL,
    FOREIGN KEY (id_disciplina) REFERENCES disciplina(id_disciplina),
    FOREIGN KEY (id_professor) REFERENCES professor(id_professor),
    CHECK (vagas > 0),
    CHECK (total_aulas > 0),
    CHECK (semestre LIKE '____._' AND RIGHT(semestre, 1) IN ('1', '2'))
);

CREATE TABLE matricula (
    id_matricula INT AUTO_INCREMENT PRIMARY KEY,
    id_aluno INT NOT NULL,
    id_turma INT NOT NULL,
    data_matricula DATE NOT NULL,
    n1 DECIMAL(4,2),
    n2 DECIMAL(4,2),
    exame DECIMAL(4,2),
    faltas INT DEFAULT 0,
    media_final DECIMAL(4,2),
    situacao VARCHAR(30) DEFAULT 'Pendente',
    FOREIGN KEY (id_aluno) REFERENCES aluno(id_aluno),
    FOREIGN KEY (id_turma) REFERENCES turma(id_turma),
    UNIQUE (id_aluno, id_turma),
    CHECK (n1 BETWEEN 0 AND 10),
    CHECK (n2 BETWEEN 0 AND 10),
    CHECK (exame BETWEEN 0 AND 10),
    CHECK (media_final BETWEEN 0 AND 10),
    CHECK (faltas >= 0)
);

CREATE TABLE log_nota (
    id_log INT AUTO_INCREMENT PRIMARY KEY,
    id_matricula INT NOT NULL,
    nota_antiga DECIMAL(4,2),
    nota_nova DECIMAL(4,2),
    data_alteracao DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_matricula) REFERENCES matricula(id_matricula)
);

-- Indices
CREATE INDEX idx_aluno_nome ON aluno(nome);
CREATE INDEX idx_aluno_cpf ON aluno(cpf);
CREATE INDEX idx_turma_semestre ON turma(semestre);

-- Carga de dados
INSERT INTO curso (nome, carga_horaria_total, turno) VALUES
('Analise e Desenvolvimento de Sistemas', 2000, 'Noturno'),
('Ciencia da Computacao', 3000, 'Matutino'),
('Engenharia de Software', 2400, 'Vespertino');

INSERT INTO disciplina (id_curso, nome, carga_horaria, periodo) VALUES
(1, 'Algoritmos', 80, 1),
(1, 'Estrutura de Dados', 80, 2),
(1, 'Banco de Dados', 80, 3),
(2, 'POO', 80, 2),
(2, 'Requisitos', 60, 2),
(3, 'Arquitetura', 80, 4);

INSERT INTO pre_requisito (id_disciplina, id_disciplina_requisito) VALUES
(2, 1),
(3, 2);

INSERT INTO professor (nome, cpf, e_mail, titulacao, data_admissao) VALUES
('Prof 1', '11111111111', 'p1@teste.com', 'Mestre', '2022-01-10'),
('Prof 2', '22222222222', 'p2@teste.com', 'Doutor', '2021-03-15'),
('Prof 3', '33333333333', 'p3@teste.com', 'Especialista', '2023-02-01'),
('Prof 4', '44444444444', 'p4@teste.com', 'Mestre', '2022-07-20'),
('Prof 5', '55555555555', 'p5@teste.com', 'Doutor', '2020-08-05');

INSERT INTO aluno (ra, nome, idade, data_de_nacimento, cpf, e_mail, semestre, id_curso, status) VALUES
('RA01', 'Aluno 01', 19, '2007-01-10', '10000000001', 'a01@teste.com', 2, 1, 'Ativo'),
('RA02', 'Aluno 02', 20, '2006-02-10', '10000000002', 'a02@teste.com', 2, 1, 'Ativo'),
('RA03', 'Aluno 03', 21, '2005-03-10', '10000000003', 'a03@teste.com', 2, 1, 'Ativo'),
('RA04', 'Aluno 04', 22, '2004-04-10', '10000000004', 'a04@teste.com', 2, 1, 'Trancado'),
('RA05', 'Aluno 05', 23, '2003-05-10', '10000000005', 'a05@teste.com', 6, 1, 'Formado'),
('RA06', 'Aluno 06', 18, '2008-06-10', '10000000006', 'a06@teste.com', 1, 1, 'Ativo'),
('RA07', 'Aluno 07', 20, '2006-07-10', '10000000007', 'a07@teste.com', 2, 2, 'Ativo'),
('RA08', 'Aluno 08', 21, '2005-08-10', '10000000008', 'a08@teste.com', 2, 2, 'Ativo'),
('RA09', 'Aluno 09', 19, '2007-09-10', '10000000009', 'a09@teste.com', 2, 2, 'Ativo'),
('RA10', 'Aluno 10', 22, '2004-10-10', '10000000010', 'a10@teste.com', 4, 3, 'Ativo'),
('RA11', 'Aluno 11', 20, '2006-11-10', '10000000011', 'a11@teste.com', 1, 1, 'Ativo'),
('RA12', 'Aluno 12', 21, '2005-12-10', '10000000012', 'a12@teste.com', 2, 1, 'Ativo'),
('RA13', 'Aluno 13', 19, '2007-01-15', '10000000013', 'a13@teste.com', 3, 1, 'Ativo'),
('RA14', 'Aluno 14', 20, '2006-02-15', '10000000014', 'a14@teste.com', 2, 2, 'Ativo'),
('RA15', 'Aluno 15', 18, '2008-03-15', '10000000015', 'a15@teste.com', 1, 1, 'Ativo'),
('RA16', 'Aluno 16', 23, '2003-04-15', '10000000016', 'a16@teste.com', 4, 3, 'Ativo'),
('RA17', 'Aluno 17', 20, '2006-05-15', '10000000017', 'a17@teste.com', 2, 2, 'Ativo'),
('RA18', 'Aluno 18', 22, '2004-06-15', '10000000018', 'a18@teste.com', 3, 1, 'Ativo'),
('RA19', 'Aluno 19', 19, '2007-07-15', '10000000019', 'a19@teste.com', 1, 1, 'Ativo'),
('RA20', 'Aluno 20', 21, '2005-08-15', '10000000020', 'a20@teste.com', 2, 2, 'Ativo');

INSERT INTO turma (id_disciplina, id_professor, semestre, vagas, total_aulas) VALUES
(1, 1, '2026.2', 20, 60),
(2, 2, '2026.2', 15, 60),
(3, 3, '2026.2', 15, 60),
(4, 4, '2026.2', 15, 60),
(5, 5, '2026.2', 15, 40);

INSERT INTO matricula (id_aluno, id_turma, data_matricula, n1, n2, exame, faltas, media_final, situacao) VALUES
(1,  1, '2026-07-20', 8.0, 9.0, NULL,  4, 8.50, 'Aprovado'),
(2,  1, '2026-07-20', 7.0, 7.0, NULL,  6, 7.00, 'Aprovado'),
(3,  1, '2026-07-20', 5.0, 6.0, NULL,  8, 5.50, 'Em exame'),
(6,  1, '2026-07-20', 2.0, 3.0, NULL,  4, 2.50, 'Reprovado por nota'),
(11, 1, '2026-07-20', 9.0, 9.0, NULL, 18, 9.00, 'Reprovado por falta'),
(12, 1, '2026-07-20', 6.0, 4.0, 6.0,   2, 5.50, 'Aprovado'),
(15, 1, '2026-07-20', 5.0, 4.0, 3.0,   4, 3.75, 'Reprovado por nota'),
(19, 1, '2026-07-20', 7.5, 8.5, NULL,  2, 8.00, 'Aprovado'),
(1,  2, '2026-07-20', 8.5, 7.5, NULL,  4, 8.00, 'Aprovado'),
(2,  2, '2026-07-20', 6.0, 6.0, NULL,  6, 6.00, 'Em exame'),
(3,  2, '2026-07-20', 8.0, 8.0, NULL,  0, 8.00, 'Aprovado'),
(12, 2, '2026-07-20', 4.0, 2.0, NULL,  8, 3.00, 'Reprovado por nota'),
(18, 2, '2026-07-20', 7.0, 8.0, NULL,  4, 7.50, 'Aprovado'),
(1,  3, '2026-07-20', 9.0, 8.0, NULL,  2, 8.50, 'Aprovado'),
(13, 3, '2026-07-20', 5.5, 5.5, NULL,  4, 5.50, 'Em exame'),
(18, 3, '2026-07-20', 3.0, 4.0, NULL,  6, 3.50, 'Reprovado por nota'),
(7,  4, '2026-07-20', 8.0, 9.0, NULL,  4, 8.50, 'Aprovado'),
(8,  4, '2026-07-20', 5.0, 5.0, NULL,  6, 5.00, 'Em exame'),
(9,  4, '2026-07-20', 2.0, 4.0, NULL,  4, 3.00, 'Reprovado por nota'),
(14, 4, '2026-07-20', 7.0, 6.0, NULL,  8, 6.50, 'Em exame'),
(17, 4, '2026-07-20', 9.5, 8.5, NULL,  2, 9.00, 'Aprovado'),
(20, 4, '2026-07-20', 6.5, 7.5, NULL,  4, 7.00, 'Aprovado'),
(7,  5, '2026-07-20', 8.0, 8.0, NULL,  2, 8.00, 'Aprovado'),
(8,  5, '2026-07-20', 4.0, 6.0, NULL,  4, 5.00, 'Em exame'),
(9,  5, '2026-07-20', 7.0, 7.0, NULL,  2, 7.00, 'Aprovado'),
(14, 5, '2026-07-20', 2.0, 2.0, NULL,  4, 2.00, 'Reprovado por nota'),
(17, 5, '2026-07-20', 8.0, 9.0, NULL,  0, 8.50, 'Aprovado'),
(20, 5, '2026-07-20', 5.0, 5.0, NULL,  2, 5.00, 'Em exame'),
(10, 1, '2026-07-20', 7.0, 8.0, NULL,  4, 7.50, 'Aprovado'),
(16, 1, '2026-07-20', 4.5, 5.5, NULL,  6, 5.00, 'Em exame'),
(10, 2, '2026-07-20', 8.0, 7.0, NULL,  2, 7.50, 'Aprovado'),
(16, 2, '2026-07-20', 3.0, 2.0, NULL,  8, 2.50, 'Reprovado por nota'),
(10, 3, '2026-07-20', 6.0, 6.0, NULL,  4, 6.00, 'Em exame'),
(16, 3, '2026-07-20', 8.5, 9.5, NULL,  2, 9.00, 'Aprovado'),
(13, 2, '2026-07-20', 7.5, 7.5, NULL,  4, 7.50, 'Aprovado');

-- Functions
DELIMITER $$

CREATE FUNCTION fn_calcular_media(p_n1 DECIMAL(4,2), p_n2 DECIMAL(4,2), p_exame DECIMAL(4,2))
RETURNS DECIMAL(4,2)
DETERMINISTIC
BEGIN
    DECLARE v_media DECIMAL(4,2);
    IF p_n1 IS NULL OR p_n2 IS NULL THEN
        RETURN NULL;
    END IF;
    SET v_media = (p_n1 + p_n2) / 2;
    IF p_exame IS NOT NULL THEN
        SET v_media = (v_media + p_exame) / 2;
    END IF;
    RETURN ROUND(v_media, 2);
END$$

CREATE FUNCTION fn_frequencia(p_id_matricula INT)
RETURNS DECIMAL(5,2)
READS SQL DATA
BEGIN
    DECLARE v_faltas INT;
    DECLARE v_aulas INT;
    SELECT m.faltas, t.total_aulas INTO v_faltas, v_aulas
    FROM matricula m
    JOIN turma t ON t.id_turma = m.id_turma
    WHERE m.id_matricula = p_id_matricula;
    RETURN ROUND(((v_aulas - IFNULL(v_faltas, 0)) / v_aulas) * 100, 2);
END$$

CREATE FUNCTION fn_situacao(p_id_matricula INT)
RETURNS VARCHAR(30)
READS SQL DATA
BEGIN
    DECLARE v_n1 DECIMAL(4,2);
    DECLARE v_n2 DECIMAL(4,2);
    DECLARE v_exame DECIMAL(4,2);
    DECLARE v_media DECIMAL(4,2);
    DECLARE v_freq DECIMAL(5,2);

    SELECT n1, n2, exame INTO v_n1, v_n2, v_exame
    FROM matricula
    WHERE id_matricula = p_id_matricula;

    IF v_n1 IS NULL OR v_n2 IS NULL THEN
        RETURN 'Pendente';
    END IF;

    SET v_freq = fn_frequencia(p_id_matricula);
    IF v_freq < 75 THEN
        RETURN 'Reprovado por falta';
    END IF;

    SET v_media = fn_calcular_media(v_n1, v_n2, v_exame);

    IF v_exame IS NOT NULL THEN
        IF v_media >= 5 THEN
            RETURN 'Aprovado';
        ELSE
            RETURN 'Reprovado por nota';
        END IF;
    END IF;

    IF v_media >= 7 THEN
        RETURN 'Aprovado';
    ELSEIF v_media >= 4 THEN
        RETURN 'Em exame';
    ELSE
        RETURN 'Reprovado por nota';
    END IF;
END$$

DELIMITER ;

-- Views
CREATE OR REPLACE VIEW vw_boletim AS
SELECT
    a.nome AS aluno,
    a.ra,
    d.nome AS disciplina,
    t.semestre,
    m.n1,
    m.n2,
    m.exame,
    m.media_final,
    m.faltas,
    m.situacao
FROM matricula m
JOIN aluno a ON a.id_aluno = m.id_aluno
JOIN turma t ON t.id_turma = m.id_turma
JOIN disciplina d ON d.id_disciplina = t.id_disciplina;

CREATE OR REPLACE VIEW vw_turmas_lotacao AS
SELECT
    t.id_turma AS turma,
    d.nome AS disciplina,
    p.nome AS professor,
    t.vagas,
    COUNT(m.id_matricula) AS matriculados,
    (t.vagas - COUNT(m.id_matricula)) AS vagas_restantes,
    ROUND((COUNT(m.id_matricula) / t.vagas) * 100, 2) AS ocupacao
FROM turma t
JOIN disciplina d ON d.id_disciplina = t.id_disciplina
JOIN professor p ON p.id_professor = t.id_professor
LEFT JOIN matricula m ON m.id_turma = t.id_turma
GROUP BY t.id_turma, d.nome, p.nome, t.vagas;

CREATE OR REPLACE VIEW vw_desempenho_turma AS
SELECT
    t.id_turma,
    d.nome AS disciplina,
    t.semestre,
    ROUND(AVG(m.media_final), 2) AS media_turma,
    MAX(m.media_final) AS maior_nota,
    MIN(m.media_final) AS menor_nota,
    ROUND((SUM(CASE WHEN m.situacao = 'Aprovado' THEN 1 ELSE 0 END) / NULLIF(COUNT(m.id_matricula), 0)) * 100, 2) AS pct_aprovados,
    ROUND((SUM(CASE WHEN m.situacao LIKE 'Reprovado%' THEN 1 ELSE 0 END) / NULLIF(COUNT(m.id_matricula), 0)) * 100, 2) AS pct_reprovados
FROM turma t
JOIN disciplina d ON d.id_disciplina = t.id_disciplina
LEFT JOIN matricula m ON m.id_turma = t.id_turma
GROUP BY t.id_turma, d.nome, t.semestre;

-- Triggers
DELIMITER $$

CREATE TRIGGER trg_valida_vagas
BEFORE INSERT ON matricula
FOR EACH ROW
BEGIN
    DECLARE v_vagas INT;
    DECLARE v_qtd INT;

    SELECT vagas INTO v_vagas FROM turma WHERE id_turma = NEW.id_turma;
    SELECT COUNT(*) INTO v_qtd FROM matricula WHERE id_turma = NEW.id_turma;

    IF v_qtd >= v_vagas THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Turma lotada';
    END IF;
END$$

CREATE TRIGGER trg_auditoria_nota
AFTER UPDATE ON matricula
FOR EACH ROW
BEGIN
    IF NOT (OLD.n1 <=> NEW.n1) THEN
        INSERT INTO log_nota (id_matricula, nota_antiga, nota_nova) VALUES (NEW.id_matricula, OLD.n1, NEW.n1);
    END IF;
    IF NOT (OLD.n2 <=> NEW.n2) THEN
        INSERT INTO log_nota (id_matricula, nota_antiga, nota_nova) VALUES (NEW.id_matricula, OLD.n2, NEW.n2);
    END IF;
    IF NOT (OLD.exame <=> NEW.exame) THEN
        INSERT INTO log_nota (id_matricula, nota_antiga, nota_nova) VALUES (NEW.id_matricula, OLD.exame, NEW.exame);
    END IF;
END$$

CREATE TRIGGER trg_atualiza_situacao
BEFORE UPDATE ON matricula
FOR EACH ROW
BEGIN
    DECLARE v_aulas INT;
    DECLARE v_freq DECIMAL(5,2);
    DECLARE v_media DECIMAL(4,2);

    IF NEW.n1 IS NOT NULL AND NEW.n2 IS NOT NULL THEN
        SET v_media = fn_calcular_media(NEW.n1, NEW.n2, NEW.exame);
        SET NEW.media_final = v_media;

        SELECT total_aulas INTO v_aulas FROM turma WHERE id_turma = NEW.id_turma;
        SET v_freq = ((v_aulas - IFNULL(NEW.faltas, 0)) / v_aulas) * 100;

        IF v_freq < 75 THEN
            SET NEW.situacao = 'Reprovado por falta';
        ELSEIF NEW.exame IS NOT NULL THEN
            IF v_media >= 5 THEN
                SET NEW.situacao = 'Aprovado';
            ELSE
                SET NEW.situacao = 'Reprovado por nota';
            END IF;
        ELSEIF v_media >= 7 THEN
            SET NEW.situacao = 'Aprovado';
        ELSEIF v_media >= 4 THEN
            SET NEW.situacao = 'Em exame';
        ELSE
            SET NEW.situacao = 'Reprovado por nota';
        END IF;
    END IF;
END$$

-- Procedures
CREATE PROCEDURE sp_matricular_aluno(IN p_id_aluno INT, IN p_id_turma INT)
BEGIN
    DECLARE v_status VARCHAR(20);
    DECLARE v_vagas INT;
    DECLARE v_qtd INT;
    DECLARE v_disc INT;
    DECLARE v_sem_req INT;

    SELECT status INTO v_status FROM aluno WHERE id_aluno = p_id_aluno;
    IF v_status IN ('Trancado', 'Formado') THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Aluno trancado ou formado';
    END IF;

    SELECT id_disciplina, vagas INTO v_disc, v_vagas FROM turma WHERE id_turma = p_id_turma;
    SELECT COUNT(*) INTO v_qtd FROM matricula WHERE id_turma = p_id_turma;
    IF v_qtd >= v_vagas THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Turma lotada';
    END IF;

    SELECT COUNT(*) INTO v_sem_req
    FROM pre_requisito pr
    WHERE pr.id_disciplina = v_disc
      AND NOT EXISTS (
          SELECT 1
          FROM matricula m
          JOIN turma t ON t.id_turma = m.id_turma
          WHERE m.id_aluno = p_id_aluno
            AND t.id_disciplina = pr.id_disciplina_requisito
            AND m.situacao = 'Aprovado'
      );

    IF v_sem_req > 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Falta pre-requisito';
    END IF;

    INSERT INTO matricula (id_aluno, id_turma, data_matricula) VALUES (p_id_aluno, p_id_turma, CURDATE());
END$$

CREATE PROCEDURE sp_lancar_notas(IN p_id_matricula INT, IN p_n1 DECIMAL(4,2), IN p_n2 DECIMAL(4,2), IN p_faltas INT)
BEGIN
    UPDATE matricula
    SET n1 = p_n1, n2 = p_n2, faltas = p_faltas
    WHERE id_matricula = p_id_matricula;
END$$

CREATE PROCEDURE sp_lancar_exame(IN p_id_matricula INT, IN p_exame DECIMAL(4,2))
BEGIN
    DECLARE v_sit VARCHAR(30);
    SELECT situacao INTO v_sit FROM matricula WHERE id_matricula = p_id_matricula;
    IF v_sit <> 'Em exame' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Aluno nao esta em exame';
    END IF;
    UPDATE matricula SET exame = p_exame WHERE id_matricula = p_id_matricula;
END$$

CREATE PROCEDURE sp_historico_aluno(IN p_id_aluno INT)
BEGIN
    SELECT t.semestre, d.nome AS disciplina, m.n1, m.n2, m.exame, m.media_final, m.faltas, m.situacao
    FROM matricula m
    JOIN turma t ON t.id_turma = m.id_turma
    JOIN disciplina d ON d.id_disciplina = t.id_disciplina
    WHERE m.id_aluno = p_id_aluno
    ORDER BY t.semestre;
END$$

DELIMITER ;
