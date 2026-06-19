SET @p_mensagem = '';
CALL inserir_ou_atualizar_aluno ('Victorino Vila','vv@alura.com', @p_mensagem);
SELECT @p_mensagem;

SET @p_mensagem = '';
CALL atualizar_curso_e_secao ('MySQl com IA', 'IA','Cadastrando alunos'
,'Criando procedures para cadastrar alunos', 331, @p_mensagem);
SELECT @p_mensagem;

SET @p_mensagem = '';
CALL atualizar_secao('MySQl com IA', 'Cadastrando cursos'
,'Criando procedures para cadastrar cursos', 332, @p_mensagem);
SELECT @p_mensagem;

SET @p_mensagem = '';
CALL atualizar_secao('MySQl com IA', 'Cadastrando matrículas'
,'Criando procedures para cadastrar matrículas', 333, @p_mensagem);
SELECT @p_mensagem;

SET @p_mensagem = '';
CALL incluir_exercicio('Cadastrando alunos', 'Como cadastro alunos?'
,'Crie um prompt criativo e pergunte a IA', @p_mensagem);
SELECT @p_mensagem;

SET @p_mensagem = '';
CALL incluir_exercicio('Cadastrando alunos', 'Como altero um aluno cadastrado?'
,'Através de um aprocedure que será fornecida pela IA', @p_mensagem);
SELECT @p_mensagem;

SET @p_mensagem = '';
CALL incluir_exercicio('Cadastrando alunos', 'Como excluo um aluno cadastrado?'
,'Usando o comando DELETE depois de perguntar a IA como fazer esta exclusão com sucesso', @p_mensagem);
SELECT @p_mensagem;

SET @p_mensagem = '';
Call matricular_aluno ('Victorino Vila', 'MySQl com IA', '2023-08-01', 'Regular', @p_mensagem);
SELECT @p_mensagem;

SET @p_mensagem = '';
Call incluir_ou_alterar_resposta ('Victorino Vila', 'Como cadastro alunos?'
, 'Através da IA com prompts criativos', @p_mensagem);
SELECT @p_mensagem;

SET @p_mensagem = '';
Call incluir_ou_alterar_resposta ('Victorino Vila', 'Como altero um aluno cadastrado?'
, 'Através do comando Update', @p_mensagem);
SELECT @p_mensagem;

SET @p_mensagem = '';
Call incluir_ou_alterar_nota ('Victorino Vila', 'Como cadastro alunos?', 9.2, @p_mensagem);
SELECT @p_mensagem;

SET @p_mensagem = '';
Call incluir_ou_alterar_nota ('Victorino Vila', 'Como altero um aluno cadastrado?', 9.1, @p_mensagem);
SELECT @p_mensagem;

SET @p_mensagem = '';
Call excluir_respostas_e_notas_aluno_curso ('Victorino Vila', 'MySQl com IA', @p_mensagem);
SELECT @p_mensagem;

SET @p_mensagem = '';
Call excluir_matricula ('Victorino Vila', 'MySQl com IA', '2023-08-01', @p_mensagem);
SELECT @p_mensagem;

SET @p_mensagem = '';
CALL excluir_exercicio ('Como cadastro alunos?', @p_mensagem);
SELECT @p_mensagem AS SAIDA;

SET @p_mensagem = '';
CALL excluir_exercicio ('Como altero um aluno cadastrado?', @p_mensagem);
SELECT @p_mensagem AS SAIDA;

SET @p_mensagem = '';
CALL excluir_exercicio ('Como excluo um aluno cadastrado?', @p_mensagem);
SELECT @p_mensagem AS SAIDA;

SET @p_mensagem = '';
Call excluir_curso ('MySQl com IA', @p_mensagem);
SELECT @p_mensagem;