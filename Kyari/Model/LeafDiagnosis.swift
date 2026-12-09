// LeafDiagnosis.swift
// What the leaf model answers for one photo: the 14 classes with their confidence, best first.
// Used by the Diagnosis screens and saved in DiagnosisHistory. The engine that fills it is Diagnosis/LeafDiagnoser.swift.
import Foundation

/// One possible problem and how sure the model is (0...1).
struct LeafGuess: Identifiable, Hashable, Codable {
    let problem: LeafProblem
    let confidence: Double
    var id: String { problem.rawValue }
}

/// What the model said about one photo.
struct LeafDiagnosis: Hashable, Codable {
    /// All 14 classes, most likely first.
    let guesses: [LeafGuess]

    var top: LeafGuess { guesses[0] }
    var second: LeafGuess? { guesses.count > 1 ? guesses[1] : nil }

    /// Below this the report shows "we're not sure" and the second answer next to the first
    /// (fix 7 in "Things need to be improved in the model": confident wrong answers are common,
    /// median confidence was 0.83 when right and 0.59 when wrong on outside photos).
    static let sureThreshold = 0.6

    var isSure: Bool { top.confidence >= Self.sureThreshold }
    /// The photo isn't usable: the model's own "Not a leaf or unclear" class won.
    var isUnclear: Bool { top.problem == .notALeaf }
}
