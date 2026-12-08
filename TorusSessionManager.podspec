Pod::Spec.new do |spec|
  spec.name         = "TorusSessionManager"
  spec.version      = "7.0.1"
  spec.platform      = :ios, "14.0"
  spec.summary      = "SessionManagement SDK"
  spec.homepage     = "https://github.com/MetaMask/session-manager-swift"
  spec.license      = { :type => 'MIT', :file => 'License.md' }
  spec.swift_version   = "5.9"
  spec.author       = { "Torus Labs" => "gaurav@tor.us" }
  spec.module_name = "SessionManager"
  spec.source       = { :git => "https://github.com/MetaMask/session-manager-swift.git", :tag => spec.version }
  spec.source_files = "Sources/SessionManager/**/*.{swift}"
  spec.dependency 'KeychainSwift', '~> 20.0.0'
  spec.dependency 'curvelib.swift', '~> 2.0.0'
end
