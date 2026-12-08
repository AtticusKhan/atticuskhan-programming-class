//
//  ImmersiveView.swift
//  FiveShapesApp
//
//  Created by Atticus Khan on 12/7/26.
//

import SwiftUI
import RealityKit

struct ImmersiveView: View {

    var body: some View {
        RealityView { content in

            // Sphere at the top of the circle
            let sphere1 = ModelEntity(
                mesh: .generateSphere(radius: 0.1),
                materials: [
                    SimpleMaterial(color: .cyan, isMetallic: false)
                ]
            )
            sphere1.position = [0.0, 1.65, -1.0]
            content.add(sphere1)

            // Sphere at the upper-right of the circle
            let sphere2 = ModelEntity(
                mesh: .generateSphere(radius: 0.1),
                materials: [
                    SimpleMaterial(color: .red, isMetallic: false)
                ]
            )
            sphere2.position = [0.35, 1.45, -1.0]
            content.add(sphere2)

            // Box at the lower-right of the circle
            let box1 = ModelEntity(
                mesh: .generateBox(size: 0.15),
                materials: [
                    SimpleMaterial(color: .yellow, isMetallic: false)
                ]
            )
            box1.position = [0.35, 1.05, -1.0]
            content.add(box1)

            // Box at the bottom of the circle
            let box2 = ModelEntity(
                mesh: .generateBox(size: 0.15),
                materials: [
                    SimpleMaterial(color: .green, isMetallic: false)
                ]
            )
            box2.position = [0.0, 0.85, -1.0]
            content.add(box2)

            // Cylinder at the lower-left of the circle
            let cylinder = ModelEntity(
                mesh: .generateCylinder(
                    height: 0.2,
                    radius: 0.1
                ),
                materials: [
                    SimpleMaterial(color: .orange, isMetallic: false)
                ]
            )
            cylinder.position = [-0.35, 1.05, -1.0]
            content.add(cylinder)

            // Cone at the upper-left of the circle
            let cone = ModelEntity(
                mesh: .generateCone(
                    height: 0.2,
                    radius: 0.1
                ),
                materials: [
                    SimpleMaterial(color: .purple, isMetallic: false)
                ]
            )
            cone.position = [-0.35, 1.45, -1.0]
            content.add(cone)
        }
    }
}

#Preview(immersionStyle: .full) {
    ImmersiveView()
        .environment(AppModel())
}
