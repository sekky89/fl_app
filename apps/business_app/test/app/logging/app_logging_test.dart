import 'package:fl_app/app/logging/app_logging.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:talker/talker.dart';

void main() {
  test('Talker logger emits catalog event with typed correlation context', () {
    final talker = Talker(settings: TalkerSettings(useConsoleLogs: false));
    final logger = TalkerAppLogger(talker);

    logger.info(
      AppLogEvent.outboxSendStarted,
      context: AppLogContext(
        operationId: const LogOperationId('operation-1'),
        flowId: const LogFlowId('flow-1'),
        attributes: {'attempt': '2'},
      ),
    );

    expect(talker.history.single.message, 'outbox.send.started operationId=operation-1 flowId=flow-1 attempt=2');
  });
}
