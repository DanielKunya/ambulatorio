create table medico(
	id_medico int primary key,
	nome varchar (100) not null,
	crm varchar (15) not null unique,
	especialidade varchar (60) not null 
);

create table paciente(
	id_paciente int primary key,
	nome varchar (100) not null,
	cpf varchar	(11) not null unique,
	telefone varchar (15) not null,
	data_nascimento date not null 
);

create table consulta (
	id_consulta int primary key,
	data_consulta date not null,
	id_medico int not null,
	id_paciente int not null,
	foreign key (id_medico) references medico (id_medico),
	foreign key (id_paciente) references paciente (id_paciente)
);

create table exame (
	id_exame int primary key,
	nome varchar(80) not null,
	valor decimal(10,2) not null check (valor >= 0)
);

create table procedimento(
	id_procedimento int primary key,
	nome varchar(80) not null,
	descricao varchar(255) not null,
	valor_padrao decimal(10,2) not null check (valor_padrao >= 0)
);

create table exame_realizado(
	id_exame_realizado int primary key,
	id_paciente int not null,
	id_exame int not null,
	data_realizacao date not null,
	foreign key (id_paciente) references paciente (id_paciente),
	foreign key (id_exame) references exame (id_exame)
);

create table consulta_procedimento(
	id_procedimento int not null,
	id_consulta int not null,
	data_realizada date not null,
	quantidade int not null,
	desconto decimal(4,2) not null,
	total decimal(10,2),
	foreign key (id_procedimento) references procedimento (id_procedimento),
	foreign key (id_consulta) references consulta (id_consulta)
);

CREATE OR REPLACE FUNCTION fn_auto_desconto()
RETURNS trigger
LANGUAGE plpgsql
AS $$
DECLARE
    teste decimal(10,2);
BEGIN
    SELECT valor_padrao INTO teste
    FROM procedimento
    WHERE id_procedimento = NEW.id_procedimento;

    NEW.total := (COALESCE(teste, 0) * NEW.quantidade) * (1 - COALESCE(NEW.desconto, 0));
    RETURN NEW;
END;
$$;

CREATE TRIGGER auto_desconto
BEFORE INSERT ON consulta_procedimento
FOR EACH ROW
EXECUTE FUNCTION fn_auto_desconto();

INSERT INTO medico (id_medico, nome, crm, especialidade) VALUES
(1, 'Dr. Carlos Mendes', 'CRM/RJ 521045', 'Cardiologia'),
(2, 'Dra. Mariana Silva', 'CRM/RJ 528910', 'Dermatologia'),
(3, 'Dr. Rafael Costa', 'CRM/RJ 534112', 'Ortopedia'),
(4, 'Dra. Beatriz Almeida', 'CRM/RJ 541209', 'Clínica Geral'),
(5, 'Dr. Lucas Ferreira', 'CRM/RJ 549876', 'Pediatria');

INSERT INTO paciente (id_paciente, nome, cpf, telefone, data_nascimento) VALUES
(1, 'Ana Paula Souza', '11122233344', '24998110001', '1990-05-14'),
(2, 'Bruno Oliveira', '22233344455', '24998110002', '1985-11-23'),
(3, 'Carla Pereira', '33344455566', '24998110003', '1998-02-08'),
(4, 'Daniel Santos', '44455566677', '24998110004', '1979-07-30'),
(5, 'Eduarda Lima', '55566677788', '24998110005', '2001-09-19'),
(6, 'Felipe Rocha', '66677788899', '24998110006', '1993-01-12'),
(7, 'Gabriela Martins', '77788899900', '24998110007', '1988-04-27'),
(8, 'Henrique Araujo', '88899900011', '24998110008', '2016-06-03'),
(9, 'Isabela Carvalho', '99900011122', '24998110009', '1972-12-15'),
(10, 'João Pedro Gomes', '10120230344', '24998110010', '2019-03-21');

INSERT INTO consulta (id_consulta, data_consulta, id_medico, id_paciente) VALUES
(1, '2026-10-01', 1, 1),
(2, '2026-10-02', 2, 2),
(3, '2026-10-03', 3, 3),
(4, '2026-10-04', 4, 4),
(5, '2026-10-05', 5, 8),
(6, '2026-10-06', 1, 5),
(7, '2026-10-07', 2, 6),
(8, '2026-10-08', 3, 7),
(9, '2026-10-09', 4, 9),
(10, '2026-10-10', 5, 10);

INSERT INTO exame (id_exame, nome, valor) VALUES
(1, 'Hemograma Completo', 65.00),
(2, 'Eletrocardiograma', 120.00),
(3, 'Raio-X de Tórax', 150.00),
(4, 'Glicemia em Jejum', 35.00),
(5, 'Ultrassom Abdominal', 240.00);

INSERT INTO exame_realizado (id_exame_realizado, id_paciente, id_exame, data_realizacao) VALUES
(1, 1, 2, '2026-10-01'),
(2, 2, 1, '2026-10-02'),
(3, 3, 3, '2026-10-03'),
(4, 4, 4, '2026-10-04'),
(5, 5, 1, '2026-10-06'),
(6, 6, 5, '2026-10-07'),
(7, 7, 3, '2026-10-08'),
(8, 8, 1, '2026-10-05'),
(9, 9, 4, '2026-10-09'),
(10, 10, 2, '2026-10-10');

INSERT INTO procedimento (id_procedimento, nome, descricao, valor_padrao) VALUES
(1, 'Curativo Simples', 'Limpeza e cobertura de ferimento superficial', 80.00),
(2, 'Sutura Local', 'Fechamento de corte com pontos simples', 220.00),
(3, 'Imobilização Gessada', 'Colocação de tala ou gesso em membro', 310.00),
(4, 'Nebulização', 'Inalação medicamentosa em consultório', 60.00),
(5, 'Remoção de Cerume', 'Lavagem otológica para remoção de cera', 110.00);

INSERT INTO consulta_procedimento (id_procedimento, id_consulta, data_realizada, quantidade, desconto) VALUES
(1, 1, '2026-10-01', 1, 0.00),
(4, 2, '2026-10-02', 2, 0.10),
(3, 3, '2026-10-03', 1, 0.05),
(5, 4, '2026-10-04', 1, 0.00),
(4, 5, '2026-10-05', 1, 0.15),
(2, 6, '2026-10-06', 1, 0.00),
(1, 7, '2026-10-07', 3, 0.20),
(3, 8, '2026-10-08', 1, 0.10),
(5, 9, '2026-10-09', 2, 0.05),
(1, 10, '2026-10-10', 1, 0.00);