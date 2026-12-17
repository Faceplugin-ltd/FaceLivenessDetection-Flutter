Pod::Spec.new do |s|
  s.name             = 'face_liveness_sdk'
  s.version          = '0.2.0'
  s.summary          = 'FacePlugin Face Liveness Detection SDK for Flutter.'
  s.description      = <<-DESC
On-device passive anti-spoofing and guided active liveness. The engine and both camera screens are
the native FacePlugin implementations, vendored from Face-LivenessDetection-iOS.
                       DESC
  s.homepage         = 'https://faceplugin.com'
  s.license          = { :type => 'Commercial', :text => 'FacePlugin commercial license. See https://faceplugin.com' }
  s.author           = { 'FacePlugin' => 'info@faceplugin.com' }
  s.source           = { :path => '.' }

  s.source_files     = 'Classes/**/*.swift'
  s.dependency 'Flutter'
  s.platform         = :ios, '13.0'
  s.swift_version    = '5.0'
  s.libraries        = 'c++'

  # One engine: facerecognitionsdk.xcframework.
  xc = File.join(__dir__, 'Frameworks', 'facerecognitionsdk.xcframework')
  unless File.directory?(xc)
    raise Pod::Informative, <<~MSG
      face_liveness_sdk: missing ios/Frameworks/facerecognitionsdk.xcframework.

      Copy facerecognitionsdk.xcframework from
      Face-LivenessDetection-iOS into ios/Frameworks/, then run `pod install` again.
    MSG
  end
  s.vendored_frameworks = 'Frameworks/facerecognitionsdk.xcframework'

  s.pod_target_xcconfig = {
    'DEFINES_MODULE' => 'YES',
    'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386 arm64',
    'CLANG_ALLOW_NON_MODULAR_INCLUDES_IN_FRAMEWORK_MODULES' => 'YES',
    'OTHER_LDFLAGS' => '$(inherited) -framework "facerecognitionsdk" -framework "UniformTypeIdentifiers" -lc++',
  }
end
