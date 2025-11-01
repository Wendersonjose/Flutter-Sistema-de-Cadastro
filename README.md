# Sistema de Cadastro Acadêmico - Flutter

![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)

> 🎓 **Projeto Acadêmico** - Sistema Móvel | 4º Período | Análise e Desenvolvimento de Sistemas

##  Descrição

Sistema de cadastro acadêmico desenvolvido em Dart/Flutter que demonstra conceitos de 
**Programação Orientada a Objetos**, 
- **Herança simples**
- **Classes abstratas**
- **Polimorfismo**
- **Cálculo de médias acadêmicas**

O projeto simula um sistema universitário onde um aluno está matriculado em três disciplinas e o sistema calcula automaticamente suas médias e status de aprovação.

## 🎯 Objetivos do Projeto

- Demonstrar herança entre classes (`AlunoCadastro` → `DisciplinaBase` → `DisciplinaA/B/C`)
- Implementar classe abstrata com métodos concretos e abstratos
- Calcular médias aritméticas de notas
- Determinar status de aprovação baseado em critérios definidos
- Gerar relatórios acadêmicos formatados

## 🏗️ Estrutura das Classes

### Hierarquia de Classes

```
AlunoCadastro (classe pai)
    ↓
DisciplinaBase (classe abstrata)
    ↓
┌─────────────┬─────────────┬─────────────┐
│ DisciplinaA │ DisciplinaB │ DisciplinaC │
└─────────────┴─────────────┴─────────────┘
```

### 📁 Classes Principais

#### `AlunoCadastro`
- **Propósito**: Classe pai que armazena dados básicos do aluno
- **Atributos**: 
  - `nome` (String): Nome completo do aluno
  - `matricula` (String): Número de matrícula
  - `periodo` (String): Período letivo atual

#### `DisciplinaBase` (abstrata)
- **Propósito**: Classe base para todas as disciplinas
- **Herda de**: `AlunoCadastro`
- **Atributos adicionais**:
  - `nomeDisciplina` (String): Nome da disciplina
  - `n1, n2, n3` (double): Três notas da disciplina
- **Métodos**:
  - `media()`: Calcula média aritmética das três notas
  - `aprovado()`: Verifica se média ≥ 6.0 (padrão)
  - `imprimirResumo()`: Exibe resumo formatado da disciplina

#### `DisciplinaA`, `DisciplinaB`, `DisciplinaC`
- **Propósito**: Implementações concretas das disciplinas
- **Herdam de**: `DisciplinaBase`
- **Diferencial**: Cada uma define seu próprio `nomeDisciplina`

## 🔧 Funcionalidades

### ✅ Cálculo Automático de Médias
```dart
double media() => (n1 + n2 + n3) / 3.0;
```

### ✅ Verificação de Aprovação
```dart
bool aprovado({double corte = 6.0}) => media() >= corte;
```

### ✅ Análise Geral do Semestre
```dart
bool aprovadoEmTodas(List<DisciplinaBase> disciplinas, {double corte = 6.0})
```

### ✅ Relatório Acadêmico Completo
- Dados do aluno
- Resumo por disciplina (notas, média, status)
- Resultado final consolidado

## 🚀 Como Executar

### Pré-requisitos
- [Dart SDK](https://dart.dev/get-dart) instalado
- [Flutter SDK](https://flutter.dev/docs/get-started/install) (opcional)

### Executando o Projeto

#### Opção 1: DartPad Online (Recomendado)
1. Acesse [DartPad](https://dartpad.dev/)
2. Copie o conteúdo do arquivo `lib/main.dart`
3. Cole no DartPad
4. Clique em "Run"

#### Opção 2: Dart Local
```bash
# Clone o repositório
git clone https://github.com/Wendersonjose/Flutter-Sistema-de-Cadastro.git
cd Flutter-Sistema-de-Cadastro

# Execute o arquivo principal
dart run lib/main.dart
```

#### Opção 3: Flutter
```bash
# Clone o repositório
git clone https://github.com/Wendersonjose/Flutter-Sistema-de-Cadastro.git
cd Flutter-Sistema-de-Cadastro

# Instale as dependências
flutter pub get

# Execute o projeto
flutter run
```

## 📊 Exemplo de Saída

### 🖥️ Saída no Console

```bash
=== RELATÓRIO ACADÊMICO ===

Aluno: Wenderson José da Silva
Matrícula: ADS2025-001
Período: 4º período

Disciplina: Disciplina_A
Notas: 6.5, 7.0, 5.5
Média: 6.3 → Aprovado

Disciplina: Disciplina_B
Notas: 8.0, 6.0, 7.0
Média: 7.0 → Aprovado

Disciplina: Disciplina_C
Notas: 6.0, 6.5, 6.0
Média: 6.2 → Aprovado

Resultado final (todas as disciplinas com média >= 6.0): Aprovado
```

### 🎮 Testando no DartPad

1. **Acesse**: [dartpad.dev](https://dartpad.dev/)
2. **Cole o código** de `lib/main.dart`
3. **Clique em "Run"**
4. **Visualize** a saída no console à direita

## 🎓 Conceitos de POO Demonstrados

### 1. **Herança**
- `DisciplinaBase` herda de `AlunoCadastro`
- `DisciplinaA/B/C` herdam de `DisciplinaBase`

### 2. **Classe Abstrata**
- `DisciplinaBase` é abstrata (não pode ser instanciada)
- Define comportamentos comuns para todas as disciplinas

### 3. **Encapsulamento**
- Atributos `final` para imutabilidade
- Métodos específicos para cada responsabilidade

### 4. **Polimorfismo**
- Lista de `DisciplinaBase` aceita qualquer disciplina filha
- Método `imprimirResumo()` funciona para todas as disciplinas

## 📝 Personalizações Possíveis

### Alterando Critério de Aprovação
```dart
// Aprovação com média 7.0
final aprovado = disciplina.aprovado(corte: 7.0);
```

### Modificando Dados do Aluno
```dart
const nomeAluno = 'Seu Nome Aqui';
const matricula = 'SUA-MATRICULA';
const periodo = 'Seu Período';
```

### Alterando Notas
```dart
final dA = DisciplinaA(
  nome: nomeAluno,
  matricula: matricula,
  periodo: periodo,
  n1: 8.5, n2: 9.0, n3: 7.5, // Suas notas aqui
);
```

## 📚 Estrutura do Projeto

```
Flutter-Sistema-de-Cadastro/
├── 📁 lib/
│   └── 📄 main.dart          # Arquivo principal com todas as classes
├── 📁 test/
│   └── 📄 widget_test.dart   # Testes unitários (padrão Flutter)
├── 📁 android/               # Configurações Android
├── 📁 ios/                   # Configurações iOS
├── 📁 web/                   # Configurações Web
├── 📁 windows/               # Configurações Windows
├── 📁 linux/                 # Configurações Linux
├── 📁 macos/                 # Configurações macOS
├── 📄 pubspec.yaml           # Dependências e configurações do projeto
├── 📄 analysis_options.yaml  # Regras de análise de código
└── 📄 README.md              # Este arquivo
```

### 🎯 Arquivo Principal
O código principal está localizado em `lib/main.dart` e contém:
- **4 classes** implementando conceitos de POO
- **Simulação completa** de um sistema acadêmico
- **Exemplo prático** de uso das classes

## 🛠️ Tecnologias Utilizadas

- **Dart** - Linguagem de programação
- **Flutter** - Framework para desenvolvimento multiplataforma
- **DartPad** - Ambiente de desenvolvimento online
- **Programação Orientada a Objetos** - Paradigma principal
- **VS Code** - IDE de desenvolvimento

## 🤝 Contribuições

Este é um projeto educacional. Sugestões de melhorias são bem-vindas:

- ✨ Adicionar mais disciplinas
- ⚖️ Implementar sistema de pesos nas notas
- 🎨 Criar interface gráfica Flutter
- 💾 Adicionar persistência de dados
- 📊 Implementar gráficos de desempenho
- 🔐 Adicionar sistema de autenticação

## 📄 Licença

Projeto desenvolvido para fins educacionais - Curso de Análise e Desenvolvimento de Sistemas.

## 🔗 Links Úteis

- 🌐 [Repositório no GitHub](https://github.com/Wendersonjose/Flutter-Sistema-de-Cadastro)
- 💻 [DartPad Online](https://dartpad.dev/)
- 📚 [Documentação Dart](https://dart.dev/guides)
- 📖 [Documentação Flutter](https://flutter.dev/docs)
- 🎯 [Conceitos de POO em Dart](https://dart.dev/language/class-modifiers)

---

<div align="center">

**Desenvolvido por**: [Wenderson José da Silva](https://github.com/Wendersonjose)  
**Disciplina**: Sistema Móvel - 4º Período  
**Instituição**: Análise e Desenvolvimento de Sistemas  
**Data**: Novembro de 2025

[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Wendersonjose)

</div>
