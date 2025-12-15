abstract class StringValidator {
  static String? validateTaskName(String? value) {
    const String taskNameRegex =
        r'^[\p{L}0-9]+(?:[\p{L}0-9\s._-]*[\p{L}0-9])?$';

    final RegExp validTaskName = RegExp(taskNameRegex, unicode: true);

    if (value == null || value.isEmpty) {
      return 'O nome da tarefa não pode estar vazio.';
    }

    if (value.length < 3 || value.length > 50) {
      return 'O nome da tarefa deve ter entre 3 e 50 caracteres.';
    }

    if (!validTaskName.hasMatch(value)) {
      return 'O nome da tarefa só pode conter letras, números, espaços, hífens, sublinhados ou pontos, e não pode começar ou terminar com caracteres especiais.';
    }

    return null;
  }
}
