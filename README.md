# Task Todo App

## Visão geral do projeto

### Base de Arquitetura: 
 * Modular / Clean Architecture

### Pacotes principais: 
 * flutter_bloc, get_it, equatable, shared_preferences, flutter_animate.

### Ponto de entrada: 
 * main.dart — inicializa TasksModule e roda AppEntry usando AppTheme.light() e TasksPage. 

### Estrutura principal (resumo):
 * lib — código fonte da app
 * core/ — exceções, logs, helpers, tema e widgets comuns
 * modules/ — módulos da aplicação (task_list) - (domain, external, presentation)
 * assets — assets usados na aplicação
    * fontes (assets/fonts/quicksand/...)

### Tema/Estilo: 
 * Fonte custom Quicksand declarada em pubspec.yaml; AppTheme implementado em core/theme e usado globalmente.

### Observações: 
 * Projeto usa get_it para injeção/serviços e flutter_bloc para estado;
 * TasksModule.init() é chamado antes de runApp para inicialização modular.
