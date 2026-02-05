import SwiftUI
import AppKit

@main
struct LicenseGeneratorApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .frame(minWidth: 500, minHeight: 600)
        }
        .windowStyle(.hiddenTitleBar)
        .defaultSize(width: 520, height: 650)
        .windowResizability(.contentSize)
    }
}

struct ContentView: View {
    @State private var machineID: String = ""
    @State private var customerName: String = ""
    @State private var bundleID: String = "com.saya.cropalert"
    @State private var licenseType: LicenseType = .perpetual
    @State private var expirationDays: String = "365"
    @State private var generatedKey: String = ""
    @State private var isGenerating: Bool = false
    @State private var errorMessage: String?
    @State private var copied: Bool = false

    enum LicenseType: String, CaseIterable {
        case perpetual = "Perpetual"
        case trial30 = "30-Day Trial"
        case year1 = "1 Year"
        case custom = "Custom Days"
    }

    var body: some View {
        ZStack {
            // Background
            LinearGradient(
                colors: [
                    Color(red: 0.05, green: 0.10, blue: 0.18),
                    Color(red: 0.08, green: 0.15, blue: 0.25)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                // Header
                VStack(spacing: 12) {
                    Image(systemName: "key.fill")
                        .font(.system(size: 44))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [Color(red: 0.4, green: 0.75, blue: 0.9), Color(red: 0.3, green: 0.6, blue: 0.75)],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )

                    Text("License Generator")
                        .font(.system(size: 22, weight: .semibold))
                        .foregroundColor(.white)

                    Text("Generate license keys for Cropalert")
                        .font(.system(size: 13))
                        .foregroundColor(.white.opacity(0.6))
                }
                .padding(.top, 30)
                .padding(.bottom, 25)

                // Form
                VStack(alignment: .leading, spacing: 18) {
                    // Machine ID
                    VStack(alignment: .leading, spacing: 6) {
                        Text("MACHINE ID")
                            .font(.system(size: 10, weight: .semibold))
                            .foregroundColor(Color(red: 0.4, green: 0.75, blue: 0.9))
                            .tracking(1.5)

                        TextField("XXXX-XXXX-XXXX-XXXX", text: $machineID)
                            .textFieldStyle(.plain)
                            .font(.system(size: 14, design: .monospaced))
                            .foregroundColor(.white)
                            .padding(12)
                            .background(Color.white.opacity(0.08))
                            .cornerRadius(8)
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color.white.opacity(0.15), lineWidth: 1)
                            )
                    }

                    // Customer Name
                    VStack(alignment: .leading, spacing: 6) {
                        Text("CUSTOMER NAME")
                            .font(.system(size: 10, weight: .semibold))
                            .foregroundColor(Color(red: 0.4, green: 0.75, blue: 0.9))
                            .tracking(1.5)

                        TextField("John Doe", text: $customerName)
                            .textFieldStyle(.plain)
                            .font(.system(size: 14))
                            .foregroundColor(.white)
                            .padding(12)
                            .background(Color.white.opacity(0.08))
                            .cornerRadius(8)
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color.white.opacity(0.15), lineWidth: 1)
                            )
                    }

                    // Bundle ID
                    VStack(alignment: .leading, spacing: 6) {
                        Text("BUNDLE ID")
                            .font(.system(size: 10, weight: .semibold))
                            .foregroundColor(Color(red: 0.4, green: 0.75, blue: 0.9))
                            .tracking(1.5)

                        TextField("com.company.app", text: $bundleID)
                            .textFieldStyle(.plain)
                            .font(.system(size: 14, design: .monospaced))
                            .foregroundColor(.white)
                            .padding(12)
                            .background(Color.white.opacity(0.08))
                            .cornerRadius(8)
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color.white.opacity(0.15), lineWidth: 1)
                            )
                    }

                    // License Type
                    VStack(alignment: .leading, spacing: 6) {
                        Text("LICENSE TYPE")
                            .font(.system(size: 10, weight: .semibold))
                            .foregroundColor(Color(red: 0.4, green: 0.75, blue: 0.9))
                            .tracking(1.5)

                        HStack(spacing: 8) {
                            ForEach(LicenseType.allCases, id: \.self) { type in
                                Button(action: { licenseType = type }) {
                                    Text(type.rawValue)
                                        .font(.system(size: 11, weight: .medium))
                                        .foregroundColor(licenseType == type ? Color(red: 0.05, green: 0.10, blue: 0.18) : .white.opacity(0.7))
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 8)
                                        .background(
                                            licenseType == type ?
                                            Color(red: 0.4, green: 0.75, blue: 0.9) :
                                            Color.white.opacity(0.1)
                                        )
                                        .cornerRadius(6)
                                }
                                .buttonStyle(.plain)
                            }
                        }

                        if licenseType == .custom {
                            HStack {
                                TextField("Days", text: $expirationDays)
                                    .textFieldStyle(.plain)
                                    .font(.system(size: 14))
                                    .foregroundColor(.white)
                                    .frame(width: 80)
                                    .padding(8)
                                    .background(Color.white.opacity(0.08))
                                    .cornerRadius(6)

                                Text("days")
                                    .font(.system(size: 13))
                                    .foregroundColor(.white.opacity(0.6))
                            }
                            .padding(.top, 8)
                        }
                    }
                }
                .padding(.horizontal, 30)

                // Generate Button
                Button(action: generateLicense) {
                    HStack {
                        if isGenerating {
                            ProgressView()
                                .scaleEffect(0.7)
                                .progressViewStyle(CircularProgressViewStyle(tint: Color(red: 0.05, green: 0.10, blue: 0.18)))
                        }
                        Text(isGenerating ? "Generating..." : "Generate License Key")
                            .font(.system(size: 14, weight: .semibold))
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 44)
                    .background(
                        LinearGradient(
                            colors: [Color(red: 0.4, green: 0.75, blue: 0.9), Color(red: 0.3, green: 0.6, blue: 0.75)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .foregroundColor(Color(red: 0.05, green: 0.10, blue: 0.18))
                    .cornerRadius(10)
                }
                .buttonStyle(.plain)
                .disabled(machineID.isEmpty || customerName.isEmpty || isGenerating)
                .opacity(machineID.isEmpty || customerName.isEmpty ? 0.5 : 1)
                .padding(.horizontal, 30)
                .padding(.top, 25)

                // Error Message
                if let error = errorMessage {
                    HStack {
                        Image(systemName: "exclamationmark.circle.fill")
                        Text(error)
                    }
                    .font(.system(size: 12))
                    .foregroundColor(.red)
                    .padding(.top, 10)
                }

                // Generated Key Output
                if !generatedKey.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text("LICENSE KEY")
                                .font(.system(size: 10, weight: .semibold))
                                .foregroundColor(.green)
                                .tracking(1.5)

                            Spacer()

                            Button(action: copyToClipboard) {
                                HStack(spacing: 4) {
                                    Image(systemName: copied ? "checkmark" : "doc.on.doc")
                                    Text(copied ? "Copied!" : "Copy")
                                }
                                .font(.system(size: 11, weight: .medium))
                                .foregroundColor(copied ? .green : Color(red: 0.4, green: 0.75, blue: 0.9))
                            }
                            .buttonStyle(.plain)
                        }

                        ScrollView {
                            Text(generatedKey)
                                .font(.system(size: 11, design: .monospaced))
                                .foregroundColor(.white.opacity(0.9))
                                .textSelection(.enabled)
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                        .frame(height: 80)
                        .padding(12)
                        .background(Color.green.opacity(0.1))
                        .cornerRadius(8)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color.green.opacity(0.3), lineWidth: 1)
                        )
                    }
                    .padding(.horizontal, 30)
                    .padding(.top, 20)
                }

                Spacer()

                // Footer
                Text("Cropalert License Generator v1.0.2")
                    .font(.system(size: 11))
                    .foregroundColor(.white.opacity(0.4))
                    .padding(.bottom, 20)
            }
        }
        .onAppear {
            NSApp.appearance = NSAppearance(named: .darkAqua)
        }
    }

    func generateLicense() {
        isGenerating = true
        errorMessage = nil
        generatedKey = ""

        DispatchQueue.global(qos: .userInitiated).async {
            let result = runLicenseGenerator()

            DispatchQueue.main.async {
                isGenerating = false
                if let key = result.key {
                    generatedKey = key
                } else {
                    errorMessage = result.error ?? "Unknown error"
                }
            }
        }
    }

    func runLicenseGenerator() -> (key: String?, error: String?) {
        // Find the KeyGenerator directory - first check inside app bundle
        let bundleResourcePath = Bundle.main.resourcePath ?? ""
        let bundleKeyGenPath = bundleResourcePath + "/KeyGenerator/license"

        // Also try common locations
        let possiblePaths = [
            bundleKeyGenPath,
            NSHomeDirectory() + "/Downloads/CLAUDE/TEST VIDEO/LicensingKit/KeyGenerator/license",
            "/Users/avid/Downloads/CLAUDE/TEST VIDEO/LicensingKit/KeyGenerator/license"
        ]

        var actualPath: String?
        for path in possiblePaths {
            if FileManager.default.fileExists(atPath: path) {
                actualPath = path
                break
            }
        }

        guard let licensePath = actualPath else {
            return (nil, "License generator script not found")
        }

        let process = Process()
        process.executableURL = URL(fileURLWithPath: licensePath)

        var arguments = ["-m", machineID.uppercased(), "-b", bundleID, "-n", customerName]

        // Add expiration if not perpetual
        switch licenseType {
        case .perpetual:
            break
        case .trial30:
            arguments += ["-e", "30"]
        case .year1:
            arguments += ["-e", "365"]
        case .custom:
            if let days = Int(expirationDays), days > 0 {
                arguments += ["-e", String(days)]
            }
        }

        process.arguments = arguments

        let pipe = Pipe()
        process.standardOutput = pipe
        process.standardError = pipe

        do {
            try process.run()
            process.waitUntilExit()

            let data = pipe.fileHandleForReading.readDataToEndOfFile()
            let output = String(data: data, encoding: .utf8) ?? ""

            // Extract the license key from output
            let lines = output.components(separatedBy: "\n")
            for (index, line) in lines.enumerated() {
                if line.contains("====") && index + 1 < lines.count {
                    let keyLine = lines[index + 1]
                    if !keyLine.contains("====") && !keyLine.isEmpty {
                        return (keyLine.trimmingCharacters(in: .whitespacesAndNewlines), nil)
                    }
                }
            }

            // If we couldn't parse it, check for errors
            if output.contains("Error") || output.contains("error") {
                return (nil, output)
            }

            return (nil, "Could not parse license key from output")

        } catch {
            return (nil, error.localizedDescription)
        }
    }

    func copyToClipboard() {
        NSPasteboard.general.clearContents()
        NSPasteboard.general.setString(generatedKey, forType: .string)
        copied = true

        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            copied = false
        }
    }
}
