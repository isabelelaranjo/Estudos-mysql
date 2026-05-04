-- ======================================================
-- ESTUDOS DE ADMINISTRAÇÃO DE BANCO DE DADOS (MySQL)
-- Disciplina: Programação de Banco de Dados - Senac SP
-- Conteúdo: Gerenciamento de Usuários, Privilégios e Roles
-- ======================================================

-- CRIANDO UM NOVO USUÁRIO
-- O '%' permite que o usuário se conecte de qualquer host.
CREATE USER 'admin_empresa'@'%' IDENTIFIED BY 'SenhaForte123';

-- GERENCIANDO PRIVILÉGIOS (GRANT)
-- Define permissões específicas de leitura e inserção em tabelas do banco.
GRANT SELECT, INSERT ON empresa.vendas TO 'admin_empresa'@'%';

-- UTILIZANDO ROLES (GRUPOS DE PERMISSÕES)
-- As Roles facilitam a administração centralizada de múltiplos usuários.
CREATE ROLE 'analista_dados';

-- Definindo permissões para a Role
GRANT SELECT ON empresa.* TO 'analista_dados';

-- ATRIBUINDO A ROLE AO USUÁRIO
-- Vincula o conjunto de permissões do grupo ao usuário criado.
GRANT 'analista_dados' TO 'admin_empresa'@'%';

-- DEFININDO A ROLE COMO PADRÃO
-- Garante que as permissões da Role sejam ativadas automaticamente no login.
SET DEFAULT ROLE ALL TO 'admin_empresa'@'%';
