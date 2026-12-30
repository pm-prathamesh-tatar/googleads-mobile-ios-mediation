//
// Copyright (C) 2015 Google, Inc.
//
// MediationExample-Bridging-Header.h
// Mediation Example
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//      http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.
//

// Use this file to import your target's public headers that you would like to expose to Swift.
//
// The PubMaticAdapter Swift sources (adapters/PubMatic/PubMaticAdapter) are compiled directly
// into the MediationExample target in this workspace, and they use OpenWrapSDK's Objective-C
// classes (POBBannerView, POBInterstitial, POBNativeAdLoader, etc.). In this workspace
// OpenWrapSDK is consumed as a CocoaPods development pod (see the :path pod in the Podfile),
// which does not vend a Swift module usable via `import OpenWrapSDK` here -- unlike the
// PubMaticAdapter.xcodeproj, where OpenWrapSDK comes from the OpenWrapSDK-Swift-Package.
// Importing its umbrella header through this bridging header exposes the POB* declarations
// to Swift files in this target; the adapter sources guard their `import OpenWrapSDK` with
// `#if canImport(OpenWrapSDK)` so they keep working in both projects.

#import <OpenWrapSDK/OpenWrapSDK.h>
