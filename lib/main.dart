// Exercício: Herança simples + análise de médias
// Cole no dartpad.dev (modo Dart) e execute.

// -------------------- Classe Pai --------------------
class AlunoCadastro {
  final String nome;
  final String matricula;
  final String periodo;

  AlunoCadastro({
    required this.nome,
    required this.matricula,
    required this.periodo,
  });
}

// -------------------- Classe base de Disciplina --------------------
// Obs.: para ficar didático, as "filhas" herdam de AlunoCadastro,
// carregando os dados do aluno + as notas daquela disciplina.
abstract class DisciplinaBase extends AlunoCadastro {
  final String nomeDisciplina;
  final double n1, n2, n3;

  DisciplinaBase({
    required String nome,
    required String matricula,
    required String periodo,
    required this.nomeDisciplina,
    required this.n1,
    required this.n2,
    required this.n3,
  }) : super(nome: nome, matricula: matricula, periodo: periodo);

  double media() => (n1 + n2 + n3) / 3.0;

  bool aprovado({double corte = 6.0}) => media() >= corte;

  void imprimirResumo() {
    print('Disciplina: $nomeDisciplina');
    print('Notas: ${n1.toStringAsFixed(1)}, '
        '${n2.toStringAsFixed(1)}, ${n3.toStringAsFixed(1)}');
    print('Média: ${media().toStringAsFixed(1)} '
        '→ ${aprovado() ? "Aprovado" : "Não aprovado"}');
    print('');
  }
}

// -------------------- Classes Filhas --------------------
class DisciplinaA extends DisciplinaBase {
  DisciplinaA({
    required String nome,
    required String matricula,
    required String periodo,
    required double n1,
    required double n2,
    required double n3,
  }) : super(
          nome: nome,
          matricula: matricula,
          periodo: periodo,
          nomeDisciplina: 'Disciplina_A',
          n1: n1,
          n2: n2,
          n3: n3,
        );
}

class DisciplinaB extends DisciplinaBase {
  DisciplinaB({
    required String nome,
    required String matricula,
    required String periodo,
    required double n1,
    required double n2,
    required double n3,
  }) : super(
          nome: nome,
          matricula: matricula,
          periodo: periodo,
          nomeDisciplina: 'Disciplina_B',
          n1: n1,
          n2: n2,
          n3: n3,
        );
}

class DisciplinaC extends DisciplinaBase {
  DisciplinaC({
    required String nome,
    required String matricula,
    required String periodo,
    required double n1,
    required double n2,
    required double n3,
  }) : super(
          nome: nome,
          matricula: matricula,
          periodo: periodo,
          nomeDisciplina: 'Disciplina_C',
          n1: n1,
          n2: n2,
          n3: n3,
        );
}

// -------------------- Função de análise geral --------------------
// Retorna true se o aluno tirou média >= 6 em TODAS as disciplinas.
bool aprovadoEmTodas(List<DisciplinaBase> disciplinas, {double corte = 6.0}) {
  for (final d in disciplinas) {
    if (!d.aprovado(corte: corte)) return false;
  }
  return true;
}

// -------------------- Programa principal --------------------
void main() {
  // Dados do aluno (simples, fixos para o exercício)
  const nomeAluno = 'Wenderson José da Silva';
  const matricula = 'ADS2025-001';
  const periodo = '4º período';

  // Três disciplinas com 3 notas cada (exemplos de teste)
  final dA = DisciplinaA(
    nome: nomeAluno,
    matricula: matricula,
    periodo: periodo,
    n1: 6.5, n2: 7.0, n3: 5.5,
  );

  final dB = DisciplinaB(
    nome: nomeAluno,
    matricula: matricula,
    periodo: periodo,
    n1: 8.0, n2: 6.0, n3: 7.0,
  );

  final dC = DisciplinaC(
    nome: nomeAluno,
    matricula: matricula,
    periodo: periodo,
    n1: 6.0, n2: 6.5, n3: 6.0,
  );

  final disciplinas = [dA, dB, dC];

  // Cabeçalho do relatório
  print('=== RELATÓRIO ACADÊMICO ===\n');
  print('Aluno: $nomeAluno');
  print('Matrícula: $matricula');
  print('Período: $periodo\n');

  // Resumo por disciplina
  for (final d in disciplinas) {
    d.imprimirResumo();
  }

  // Resultado final
  final aprovadoGeral = aprovadoEmTodas(disciplinas);
  print('Resultado final (todas as disciplinas com média >= 6): '
        '${aprovadoGeral ? "Aprovado" : "Não aprovado"}');
}
