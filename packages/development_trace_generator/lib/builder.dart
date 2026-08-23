import 'package:build/build.dart';
import 'package:source_gen/source_gen.dart';

import 'package:development_trace_generator/src/development_trace_generator.dart';

Builder developmentTraceBuilder(BuilderOptions options) =>
    SharedPartBuilder([const DevelopmentTraceGenerator()], 'development_trace');
