// Resolving the sources takes a while, even more so with coverage.
@Timeout.factor(4)
library;

import 'package:analyzer/dart/analysis/results.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:build/build.dart';
import 'package:build_test/build_test.dart';
import 'package:riverpod_analyzer_utils/riverpod_analyzer_utils.dart';
import 'package:test/test.dart';

void main() {
  test('parses dependencies imported with a prefix', () async {
    final errors = <RiverpodAnalysisError>[];
    final previousErrorReporter = errorReporter;
    errorReporter = errors.add;
    addTearDown(() => errorReporter = previousErrorReporter);

    final dependencies = await resolveSources(
      {
        'riverpod_analyzer_utils|test/src/nodes/prefixed.dart': r'''
import 'package:riverpod_annotation/riverpod_annotation.dart';

@riverpod
int functional(Ref ref) => 0;

@riverpod
class ClassBased extends _$ClassBased {
  @override
  int build() => 0;
}
''',
        'riverpod_analyzer_utils|test/src/nodes/main.dart': '''
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'prefixed.dart' as p;

@riverpod
int unprefixed(Ref ref) => 0;

@Riverpod(dependencies: [p.functional, p.ClassBased, unprefixed])
int provider(Ref ref) => 0;
''',
      },
      (resolver) async {
        final library = await resolver.libraryFor(
          AssetId.parse('riverpod_analyzer_utils|test/src/nodes/main.dart'),
        );
        final result = await library.session.getResolvedLibraryByElement(
          library,
        ) as ResolvedLibraryResult;

        return result.units.single.unit.declarations
            .whereType<FunctionDeclaration>()
            .last
            .provider!
            .annotation
            .dependencyList!
            .values!
            .map((e) => (e.provider.name, e.importPrefix))
            .toList();
      },
      readAllSourcesFromFilesystem: true,
    );

    expect(dependencies, [
      ('functional', 'p'),
      ('ClassBased', 'p'),
      ('unprefixed', null),
    ]);
    expect(errors, isEmpty);
  });

  test('a member without @Dependencies has the dependencies of its class, '
      'except for fields and extensions', () async {
    final found = await resolveSources(
      {
        'riverpod_analyzer_utils|test/src/nodes/main.dart': """
import 'package:riverpod_annotation/experimental/scope.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

@Riverpod(dependencies: [])
int scoped(Ref ref) => 0;

@Dependencies([scoped])
class Annotated {
  final int field = 0;
  int get getter => 0;
  void method() {}
  static void staticMethod() {}
  @Dependencies([scoped])
  void ownAnnotation() {}
}

@Dependencies([scoped])
extension AnnotatedExtension on int {
  void extensionMethod() {}
}

class Plain {
  void plainMethod() {}
}

void uses(Annotated annotated, Plain plain) {
  annotated.field;
  annotated.getter;
  annotated.method();
  Annotated.staticMethod();
  annotated.ownAnnotation();
  0.extensionMethod();
  plain.plainMethod();
}
""",
      },
      (resolver) async {
        final library = await resolver.libraryFor(
          AssetId.parse('riverpod_analyzer_utils|test/src/nodes/main.dart'),
        );
        final result = await library.session.getResolvedLibraryByElement(
          library,
        ) as ResolvedLibraryResult;

        final uses = result.units.single.unit.declarations
            .whereType<FunctionDeclaration>()
            .last;
        final visitor = _SimpleIdentifiers();
        uses.functionExpression.body.accept(visitor);

        return {
          for (final identifier in visitor.identifiers)
            identifier.name:
                identifier.identifierDependencies?.isFromEnclosingClass,
        };
      },
      readAllSourcesFromFilesystem: true,
    );

    expect(found, {
      // The parameters
      'annotated': null,
      'plain': null,
      // Reading a field runs no code of the class.
      'field': null,
      'getter': true,
      'method': true,
      // The class name itself has the annotation.
      'Annotated': false,
      'staticMethod': true,
      'ownAnnotation': false,
      // No code names an extension to call its members.
      'extensionMethod': null,
      'plainMethod': null,
    });
  });
}

class _SimpleIdentifiers extends RecursiveAstVisitor<void> {
  final identifiers = <SimpleIdentifier>[];

  @override
  void visitSimpleIdentifier(SimpleIdentifier node) {
    identifiers.add(node);
    super.visitSimpleIdentifier(node);
  }
}
