create database consultorio;

CREATE TABLE medico (
    id_medico numerico PRIMARY KEY,
    crm texto,
    especialidade texto,
    nome texto
);

CREATE TABLE paciente (
    id_paciente numerico PRIMARY KEY,
    cpf texto,
    telefone texto,
    data_nascimento data,
    nome texto
);

CREATE TABLE exame (
    id_exame numerico PRIMARY KEY,
    nome texto,
    valor_padrao numerico
);

CREATE TABLE procedimento (
    id_procedimento numerico PRIMARY KEY,
    nome texto,
    descricao texto,
    valor_unitario numerico
);

CREATE TABLE consulta (
    id_consulta numerico PRIMARY KEY,
    data_consulta data,
    fk_medico_id_medico numerico,
    fk_paciente_id_paciente numerico
);

CREATE TABLE exame_realizado (
    fk_exame_id_exame numerico,
    fk_paciente_id_paciente numerico,
    id_exame_realizado numerico PRIMARY KEY,
    data_realizacao data
);

CREATE TABLE consulta_procedimento (
    fk_consulta_id_consulta numerico,
    fk_procedimento_id_procedimento numerico,
    quantidade numerico,
    valor_unitario numerico,
    percentual_desconto numerico,
    valor_total numerico,
    PRIMARY KEY (fk_consulta_id_consulta, fk_procedimento_id_procedimento)
);
 
ALTER TABLE consulta ADD CONSTRAINT FK_consulta_2
    FOREIGN KEY (fk_medico_id_medico)
    REFERENCES medico (id_medico)
    ON DELETE RESTRICT;
 
ALTER TABLE consulta ADD CONSTRAINT FK_consulta_3
    FOREIGN KEY (fk_paciente_id_paciente)
    REFERENCES paciente (id_paciente)
    ON DELETE RESTRICT;
 
ALTER TABLE exame_realizado ADD CONSTRAINT FK_exame_realizado_1
    FOREIGN KEY (fk_exame_id_exame)
    REFERENCES exame (id_exame)
    ON DELETE RESTRICT;
 
ALTER TABLE exame_realizado ADD CONSTRAINT FK_exame_realizado_2
    FOREIGN KEY (fk_paciente_id_paciente)
    REFERENCES paciente (id_paciente)
    ON DELETE SET NULL;
 
ALTER TABLE consulta_procedimento ADD CONSTRAINT FK_consulta_procedimento_1
    FOREIGN KEY (fk_consulta_id_consulta)
    REFERENCES consulta (id_consulta)
    ON DELETE RESTRICT;
 
ALTER TABLE consulta_procedimento ADD CONSTRAINT FK_consulta_procedimento_2
    FOREIGN KEY (fk_procedimento_id_procedimento)
    REFERENCES procedimento (id_procedimento)
    ON DELETE RESTRICT;