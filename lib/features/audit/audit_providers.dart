import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'data/audit_data_source.dart';
import 'data/audit_repository_impl.dart';
import 'data/demo_audit_data_source.dart';
import 'domain/audit_repository.dart';

/// Swap in the real API here. Until then debug and profile builds show sample
/// audits, and release builds report that no server is connected.
final auditDataSourceProvider = Provider<AuditDataSource>(
  (ref) => kReleaseMode
      ? const UnavailableAuditDataSource()
      : const DemoAuditDataSource(),
);

final auditRepositoryProvider = Provider<AuditRepository>(
  (ref) => AuditRepositoryImpl(ref.watch(auditDataSourceProvider)),
);
