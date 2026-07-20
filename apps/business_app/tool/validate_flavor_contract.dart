import 'dart:io';

import 'src/flavor_contract.dart';

void main() {
  try {
    final root = findRepositoryRoot(Directory.current);
    final contract = FlavorContract.load(File.fromUri(root.uri.resolve('config/flavors.json')));
    final errors = contract.validateRepository(root);
    if (errors.isNotEmpty) {
      for (final error in errors) {
        stderr.writeln(error);
      }
      exitCode = 1;
      return;
    }
    stdout.writeln('Flavor contract is valid (${contract.flavors.keys.join(', ')}).');
  } on Object catch (error) {
    stderr.writeln('Flavor contract validation failed: $error');
    exitCode = 1;
  }
}
