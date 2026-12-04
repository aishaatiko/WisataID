//
//  AboutView.swift
//  WisataID
//
//  Created by ais on 20/11/26.
//

import Common
import SwiftUI

public struct AboutView: View {

    public init() {}

    public var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(alignment: .leading, spacing: 20) {
                headerView()
                profileView()
                creatorView()
                applicationInfoView()
            }
            .padding(.horizontal)
            .padding(.top)
            .padding(.bottom, 24)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .toolbar(.hidden, for: .navigationBar)
    }

    private func headerView() -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("about_header_title".localized)
                .font(.title2)
                .fontWeight(.bold)

            Text("about_header_subtitle".localized)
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
                        .stroke(.darkGreen, lineWidth: 1)
                }

            Text("Aisha Atiko")
                .font(.title3)
                .fontWeight(.medium)
                .foregroundStyle(.darkGreen)
            Text("about_role_label".localized)
                .font(.caption)
                .fontWeight(.regular)
                .foregroundStyle(.gray)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 200)
        .background(.lightGreen)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .overlay {
            RoundedRectangle(cornerRadius: 10)
                .stroke(.darkGreen, lineWidth: 1)
        }
    }

    private func creatorView() -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("about_section_title".localized)
                .font(.caption)
                .fontWeight(.semibold)

            Text("about_section_description".localized)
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
            Text("about_app_info_title".localized)
                .font(.caption)
                .fontWeight(.semibold)

            VStack(alignment: .leading, spacing: 4) {
                Text("about_api_source".localized)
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
