//
//  FrameworkGridViewModel.swift
//  UIKit_MVVM
//
//  Created by Shubham Karna on 14/12/26.
//

import Combine
import SwiftUI

final class FrameworkGridViewModel: ObservableObject {
    @Published var selectedFramework: Framework?
}
