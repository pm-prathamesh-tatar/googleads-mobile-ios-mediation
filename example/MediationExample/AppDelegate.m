//
// Copyright (C) 2015 Google, Inc.
//
// AppDelegate.m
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

#import "AppDelegate.h"
#import <GoogleMobileAds/GoogleMobileAds.h>

#import "SceneDelegate.h"

@implementation AppDelegate

- (BOOL)application:(UIApplication *)application
    didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
  // [DEBUG]: Explicitly clear ua for simulating fresh install.
  [[NSUserDefaults standardUserDefaults] removeObjectForKey:@"POBInternalUserAgentKey"];
  [[GADMobileAds sharedInstance] startWithCompletionHandler:nil];
    // [OWSDK]: Add test device id
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"bee259bf723b0fba1fc00be1af05f41d" ];
  return YES;
}

#pragma mark - UISceneSession lifecycle

- (UISceneConfiguration *)application:(UIApplication *)application
    configurationForConnectingSceneSession:(UISceneSession *)connectingSceneSession
                                 options:(UISceneConnectionOptions *)options {
  // Called when a new scene session is being created.
  // Use this method to select a configuration to create the new scene with.
  UISceneConfiguration *configuration =
      [[UISceneConfiguration alloc] initWithName:@"Default Configuration"
                                   sessionRole:connectingSceneSession.role];
  // Set delegateClass explicitly instead of relying solely on the
  // UISceneDelegateClassName string in Info.plist. With DEAD_CODE_STRIPPING=YES,
  // a SceneDelegate referenced only by that string is stripped from the binary
  // (nothing in code references the class), so UIKit fails to load it
  // ("could not load class with name SceneDelegate") and shows a blank screen.
  // Referencing [SceneDelegate class] here keeps the class in the binary.
  configuration.delegateClass = [SceneDelegate class];
  return configuration;
}

- (void)application:(UIApplication *)application
    didDiscardSceneSessions:(NSSet<UISceneSession *> *)sceneSessions {
  // Called when the user discards a scene session.
  // If any sessions were discarded while the application was not running, this will be called
  // shortly after application:didFinishLaunchingWithOptions.
  // Use this method to release any resources that were specific to the discarded scenes, as they
  // will not return.
}

@end
