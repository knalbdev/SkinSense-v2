// Hospital.swift
// SkinSense

import Foundation
import CoreLocation

struct Hospital: Identifiable, Hashable {
    let id: String
    let name: String
    let type: HospitalType
    let address: String
    let latitude: Double
    let longitude: Double
    let phone: String
    let operationalHours: String
    let doctors: [Doctor]
    var distanceKm: Double

    enum HospitalType: String {
        case hospital  = "Rumah Sakit"
        case clinic    = "Klinik"
        case puskesmas = "Puskesmas"
    }
}

struct Doctor: Identifiable, Hashable {
    let id: String
    let name: String
    let specialization: String
    let schedule: String
}

extension Hospital {
    static let dummyList: [Hospital] = [
        Hospital(
            id: "h1", name: "RS Umum Daerah Kota Bogor", type: .hospital,
            address: "Jl. Dr. Semeru No.120, Bogor Tengah",
            latitude: -6.5971, longitude: 106.7960,
            phone: "0251-324080", operationalHours: "24 Jam",
            doctors: [
                Doctor(id: "dr1", name: "dr. Anisa Rahmawati, Sp.KK", specialization: "Spesialis Kulit & Kelamin", schedule: "Senin–Jumat, 08.00–14.00"),
                Doctor(id: "dr2", name: "dr. Budi Santoso, Sp.KK", specialization: "Spesialis Kulit & Kelamin", schedule: "Sabtu, 08.00–12.00")
            ],
            distanceKm: 3.2
        ),
        Hospital(
            id: "h2", name: "Klinik Kulit Sehat", type: .clinic,
            address: "Jl. Pajajaran No.55, Bogor Barat",
            latitude: -6.5840, longitude: 106.7892,
            phone: "0251-8340123", operationalHours: "08.00–21.00",
            doctors: [
                Doctor(id: "dr3", name: "dr. Citra Dewi, Sp.KK", specialization: "Spesialis Kulit & Kelamin", schedule: "Setiap hari, 09.00–17.00")
            ],
            distanceKm: 5.7
        ),
        Hospital(
            id: "h3", name: "Puskesmas Tanah Sareal", type: .puskesmas,
            address: "Jl. Buring No.12, Tanah Sareal",
            latitude: -6.5743, longitude: 106.7834,
            phone: "0251-8321456", operationalHours: "07.30–15.30 (Senin–Jumat)",
            doctors: [
                Doctor(id: "dr4", name: "dr. Fajar Nugroho", specialization: "Dokter Umum", schedule: "Senin–Jumat, 08.00–12.00")
            ],
            distanceKm: 8.1
        ),
        Hospital(
            id: "h4", name: "RS Hermina Bogor", type: .hospital,
            address: "Jl. Ring Road Selatan No.1, Bogor",
            latitude: -6.6102, longitude: 106.8053,
            phone: "0251-8382525", operationalHours: "24 Jam",
            doctors: [
                Doctor(id: "dr5", name: "dr. Hana Permata, Sp.KK", specialization: "Spesialis Kulit & Kelamin", schedule: "Selasa & Kamis, 10.00–14.00")
            ],
            distanceKm: 12.4
        )
    ]
}
