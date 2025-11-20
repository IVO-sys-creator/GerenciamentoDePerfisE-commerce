/*SCRIPT DE GERENCIAMENTO DE PRIVILÉGIOS (GRANTS) PARA E-COMMERCE*/

-- O comando FLUSH é usado no final para garantir que o MySQL recarregue a 
-- tabela de privilégios e as permissões entrem em vigor imidiatamente.

-- ========================================================================
-- CRIAÇÃO DE USUÁRIOS (PRÉ-REQUISITO)
-- ========================================================================

-- DBA Master (Acesso total local)
CREATE USER 'dba_master'@'localhost' IDENTIFIED BY 'senha_dba_forte';
-- Estoquista (Acesso de qualquer host)
CREATE USER 'estoquista'@'%' IDENTIFIED BY 'senha_estoque';
-- Logística (Acesso de qualquer host)
CREATE USER 'logistica'@'%' IDENTIFIED BY 'senha_log';
-- Marketing (Acesso de qualquer host)
CREATE USER 'marketing'@'%' IDENTIFIED BY 'senha_mkt';
-- Atendimento/SAC (Acesso de qualquer host)
CREATE USER 'atendimento'@'%' IDENTIFIED BY 'senha_sac';

-- =============================================================================
-- 2. PRIVILÉGIOS GLOBAIS (NÍVEL*.*)
-- =============================================================================

-- DBA Master: Permissão total no servidor, incluindo a criação de outros usuários.
GRANT ALL PRIVILEGES ON *.* TO 'dba_master'@'localhost' WITH GRANT OPTION;
-- Uso restrito à máquina local.

-- ================================================================================
-- 3. PRIVILÉGIOS DE OBJETO/COLUNTA (NÍVEL MAIS RESTRITO)
-- ================================================================================

-- --------------------------------------------------------------------------------
-- PERFIL: ESTOQUISTA
-- Apenas para gerenciar estoque. Não pode alterar preços ou deletar.
-- ---------------------------------------------------------------------------------

-- Leitura completa de Produtos (para vefificar dados)
GRANT SELECT ON ecommerce.Produtos TO 'estoquista'@'%';
-- Permissão de escrita (UPDATE) APENAS na coluna 'estoque'.
GRANT UPDATE (quantidade_estoque) ON ecommerce.Produtos TO 'estoquista'@'%';
-- ------------------------------------------------------------------------------------
-- PERFIL: LOGÍSTICA
-- Apenas para rastreio e envio de pedidos.
-- --------------------------------------------------------------------------------------
-- Leitura completa da tabela Pedidos.
GRANT SELECT ON ecommerce.Pedidos TO 'logistica'@'%';
-- Permissão de escrita (UPDATE) APENAS nas colunas de rastreamento.
GRANT UPDATE (status, data_pedido) ON ecommerce.Pedidos TO 'logistica'@'%';

-- -----------------------------------------------------------------------------------
-- PERFIL: MARKETING
-- Apenas para extrair e-mails para campanhas. Segurança de PII.
-- -----------------------------------------------------------------------------------
-- Permissão de LEITURA (SELECT) APENAS na coluna 'email' da tabela Cliente.
GRANT SELECT (email) ON ecommerce.Usuarios TO 'marketing'@'%';

-- -----------------------------------------------------------------------------------
-- PERFIL: ATENDIMENTO (SAC)
-- Usuário puramente consultivo. Não deve alterar, inserir ou deletar.
-- ------------------------------------------------------------------------------------
-- Leitura nas tabelas de Cliente, Pedidos e Itens do Pedido.
GRANT SELECT ON ecommerce.Usuarios TO 'atendimento'@'%';
GRANT SELECT ON ecommerce.Pedidos TO 'atendimento'@'%';
GRANT SELECT ON ecommerce.Itens_Pedidos TO 'atendimento'@'%';

-- ======================================================================================
-- 4. FINALIZAÇÃO
-- ======================================================================================

-- Comando obrigatório para que as novas permissões sejam lidas e aplicadas imediatamente.
FLUSH PRIVILEGES;
-- ---------------------------------------------------------------------------------------
-- #######################################################################################





