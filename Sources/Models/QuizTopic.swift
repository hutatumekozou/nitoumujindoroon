import Foundation

enum QuizTopic: CaseIterable, Identifiable {
    case droneRegulations
    case flightRestrictions
    case relatedLaws
    case aircraftSystems
    case flightPrinciples
    case operatorDuties
    case operationManagement
    case weatherRisk

    var id: String { fileName }

    var title: String {
        switch self {
        case .droneRegulations:     return "無人航空機に関する規則"
        case .flightRestrictions:   return "飛行禁止空域と許可・承認要件"
        case .relatedLaws:          return "関連法規（重要施設周辺・電波法など）"
        case .aircraftSystems:      return "無人航空機のシステム（機体構造・種類など）"
        case .flightPrinciples:     return "無人航空機の飛行原理と操縦方法"
        case .operatorDuties:       return "操縦者の義務と運航上のマナー"
        case .operationManagement:  return "操縦者および運航体制（役割分担・緊急時対応など）"
        case .weatherRisk:          return "気象と運航上のリスク管理"
        }
    }

    var fileName: String {
        switch self {
        case .droneRegulations:     return "drone_regulations"
        case .flightRestrictions:   return "flight_restrictions"
        case .relatedLaws:          return "related_laws"
        case .aircraftSystems:      return "aircraft_systems"
        case .flightPrinciples:     return "flight_principles"
        case .operatorDuties:       return "operator_duties"
        case .operationManagement:  return "operation_management"
        case .weatherRisk:          return "weather_risk"
        }
    }
}