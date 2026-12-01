//
//  AboutView.swift
//  WisataID
//
//  Created by ais on 20/11/26.
//

import SwiftUI

struct AboutView: View {

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            headerView()
            profileView()
            creatorView()
            Spacer()
            applicationInfoView()
        }
        .padding(.horizontal)
        .padding(.top)
        .toolbar(.hidden, for: .navigationBar)
    }

    private func headerView() -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("About")
                .font(.title2)
                .fontWeight(.bold)

            Text("Explore Indonesia dengan WisataID")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }

    private func profileView() -> some View {
        VStack(spacing: 8) {
            Image("Profile")
                .resizable()
                .scaledToFill()
                .frame(width: 100, height: 100)
                .clipShape(Circle())
                .overlay {
                    Circle()
                        .stroke(Color.darkGreen, lineWidth: 1)
                }

            Text("Aisha Atiko")
                .font(.title3)
                .fontWeight(.medium)
                .foregroundStyle(.darkGreen)
            Text("Mobile Developer")
                .font(.caption)
                .fontWeight(.regular)
                .foregroundStyle(.gray)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 200)
        .background(Color.lightGreen)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .overlay {
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.darkGreen, lineWidth: 1)
        }
    }

    private func creatorView() -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Tentang WisataID")
                .font(.caption)
                .fontWeight(.semibold)

            Text("""
                Pengembangan aplikasi WisataID menjadi salah satu proses pembelajaran \
                dalam mendalami pengembangan aplikasi iOS menggunakan Swift dan SwiftUI. \
                \n
                WisataID dibuat sebagai bagian dari submission kelas iOS Developer Expert \
                Dicoding. Aplikasi ini bertujuan untuk memperkenalkan beragam destinasi \
                wisata di Indonesia serta memudahkan pengguna dalam menemukan tempat \
                menarik untuk dikunjungi.
                """)
            .font(.caption)
            .foregroundStyle(.secondary)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(10)
            .background(Color.lightGreen.opacity(0.3))
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .overlay {
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color.darkGreen, lineWidth: 1)
            }
        }
    }

    private func applicationInfoView() -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Informasi aplikasi")
                .font(.caption)
                .fontWeight(.semibold)

            VStack(alignment: .leading, spacing: 4) {
                Text("API Tourism API Dicoding")
            }
            .font(.caption2)
            .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    AboutView()
}
