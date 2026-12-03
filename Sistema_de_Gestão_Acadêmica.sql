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
