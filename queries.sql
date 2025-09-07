USE Escola
--Fazer uma pesquisa que permita gerar as listas de chamadas, com RA e nome por disciplina ?
SELECT d.Nome AS 'Disciplina', a.RA, a.Nome AS 'Nome Aluno'
FROM AlunoDisciplina AS ad
INNER JOIN Alunos AS a
ON ad.RA_Aluno = a.RA
INNER JOIN Disciplinas AS D
ON ad.Codigo_Disciplina = d.Codigo
ORDER BY d.Nome, a.Nome;
--Fazer uma pesquisa que liste o nome das disciplinas e o nome dos professores que as ministram
USE Escola;
GO
SELECT d.Nome AS 'Disciplina', p.Nome AS 'Professor'
FROM ProfessorDisciplina AS pd
INNER JOIN Disciplinas AS d
ON pd.Codigo_Disciplina = d.Codigo
INNER JOIN Professor AS p
ON pd.Registro_Professor = p.Registro
ORDER BY d.Nome, p.Nome;
--Fazer uma pesquisa que , dado o nome de uma disciplina, retorne o nome do curso
USE Escola;
GO
DECLARE @NomeDisciplina NVARCHAR(100) = 'Laboratório de Banco de Dados';
SELECT d.Nome AS 'Disciplina', c.Nome AS 'Curso'
FROM Disciplinas AS d
INNER JOIN DisciplinaCurso AS dc
ON d.Codigo = dc.Codigo_Disciplina
INNER JOIN Curso AS c
ON dc.Codigo_Curso = c.Codigo
WHERE d.Nome = @NomeDisciplina;
--Fazer uma pesquisa que , dado o nome de uma disciplina, retorne sua área
USE Escola;
GO
DECLARE @NomeDisciplina NVARCHAR(100) = 'Laboratório de Banco de Dados';
SELECT d.nome AS 'Disciplina', c.Area AS 'Area'
FROM Disciplinas AS d
INNER JOIN DisciplinaCurso AS dc
ON d.Codigo = dc.Codigo_Disciplina
INNER JOIN  Curso AS c
ON dc.Codigo_Curso = c.Codigo
WHERE d.Nome = @NomeDisciplina;
--Fazer uma pesquisa que , dado o nome de uma disciplina, retorne o título do professor que a ministra
USE Escola;
GO
DECLARE @NomeDisciplina NVARCHAR(100) = 'Laboratório de Banco de Dados';
SELECT d.nome AS 'Disciplina', t.Titulo AS 'Titulo'
FROM Disciplinas AS d
INNER JOIN ProfessorDisciplina AS pd
ON d.Codigo = pd.Codigo_Disciplina
INNER JOIN Professor AS p
ON pd.Registro_Professor = p.Registro
INNER JOIN Titulacao AS t
ON p.Titulacao = t.Codigo
WHERE d.Nome = @NomeDisciplina;
--Fazer uma pesquisa que retorne o nome da disciplina e quantos alunos estão matriculados em cada uma delas
USE Escola;
GO
SELECT d.Nome AS 'Disciplina', COUNT(*) AS 'Quantidade de Alunos'
FROM Disciplinas AS d
INNER JOIN AlunoDisciplina AS ad
ON d.Codigo = ad.Codigo_Disciplina
GROUP BY d.Nome
ORDER BY d.Nome;
--Fazer uma pesquisa que, dado o nome de uma disciplina, retorne o nome do professor.  Só deve retornar de disciplinas que tenham, no mínimo, 5 alunos matriculados
USE Escola;
GO
DECLARE @NomeDisciplina NVARCHAR(100) ='Segurança da informação';
SELECT d.Nome AS 'Disciplina', p.Nome AS 'Professor'
FROM Disciplinas AS d
INNER JOIN AlunoDisciplina AS ad
ON d.Codigo = ad.Codigo_Disciplina
INNER JOIN ProfessorDisciplina AS pd
ON d.Codigo = pd.Codigo_Disciplina
INNER JOIN Professor AS p
ON pd.Registro_Professor = p.Registro
WHERE d.Nome = @NomeDisciplina
GROUP BY d.Nome, p.Nome
HAVING COUNT(ad.RA_Aluno) >= 5;
--Fazer uma pesquisa que retorne o nome do curso e a quatidade de professores cadastrados que ministram aula nele. A coluna deve se chamar quantidade													
USE Escola;
GO
SELECT c.Nome AS 'Curso', COUNT(DISTINCT pd.Registro_Professor) AS 'Quantidade'
FROM Curso AS c
INNER JOIN DisciplinaCurso AS dc
ON c.Codigo = dc.Codigo_Curso
INNER JOIN ProfessorDisciplina AS pd
ON dc.Codigo_Disciplina = pd.Codigo_Disciplina
GROUP BY c.Nome
ORDER BY c.Nome;