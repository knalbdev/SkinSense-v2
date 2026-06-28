// HospitalService.swift
// SkinSense

import Foundation

class HospitalService {
    static let shared = HospitalService()
    private init() {}

    func fetchNearbyHospitals() async -> [Hospital] {
        try? await Task.sleep(nanoseconds: 800_000_000)
        return Hospital.dummyList
    }

    func logSelectedHospital(scanResultId: String, hospitalId: String) async {
        print("📍 Logged: scan \(scanResultId) → hospital \(hospitalId)")
        try? await Task.sleep(nanoseconds: 200_000_000)
    }
}
