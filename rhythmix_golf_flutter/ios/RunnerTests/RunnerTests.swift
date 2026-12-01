import XCTest

/// Lance les tests d'intégration Dart (integration_test/app_test.dart) depuis
/// XCTest, avec « xcodebuild test » (voir .github/workflows/tests.yml).
///
/// Pourquoi pas « flutter test integration_test » : sur le simulateur, l'outil
/// Flutter attend l'adresse de l'app dans le journal du simulateur, et cette
/// lecture échoue au hasard (« The log reader failed unexpectedly ») : les
/// tests ne démarraient jamais. Ici, rien ne passe par ce journal : l'app est
/// compilée avec le test comme point d'entrée (flutter build ios --config-only
/// integration_test/app_test.dart), le test Dart tourne dans l'app, et le
/// plugin integration_test transmet les résultats à XCTest.
///
/// Le plugin est fourni par Swift Package Manager au seul target Runner : on
/// ne peut pas l'importer ici. On retrouve donc sa classe
/// FLTIntegrationTestRunner à l'exécution (le bundle de tests est chargé dans
/// l'app, qui la contient).
final class RunnerTests: XCTestCase {
  func testIntegrationTests() {
    guard let runnerClass = NSClassFromString("FLTIntegrationTestRunner") as? NSObject.Type else {
      XCTFail("FLTIntegrationTestRunner introuvable : le plugin integration_test n'est pas dans l'app.")
      return
    }
    let runner = runnerClass.init()
    var results = 0
    // Signature Objective-C : void (^)(SEL nativeTestSelector, BOOL success, NSString *failureMessage)
    let onResult: @convention(block) (Selector, Bool, NSString?) -> Void = { test, success, message in
      results += 1
      print("Test Dart \(NSStringFromSelector(test)) : \(success ? "réussi" : "ÉCHEC")")
      XCTAssertTrue(success, "\(NSStringFromSelector(test)) : \(message ?? "échec")")
    }
    // Attend (sans limite) que tous les tests Dart soient terminés.
    _ = runner.perform(
      NSSelectorFromString("testIntegrationTestWithResults:"),
      with: unsafeBitCast(onResult, to: AnyObject.self))
    XCTAssertGreaterThan(results, 0, "Aucun test Dart n'a renvoyé de résultat.")
  }
}
