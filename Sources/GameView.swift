import SwiftUI
import RealityKit

struct GameView: UIViewRepresentable {
    func makeUIView(context: Context) -> ARView {
        let arView = ARView(frame: .zero, cameraMode: .nonAR, automaticallyConfigureSession: false)
        arView.environment.background = .color(.black)

        // Anchor for the 3D scene
        let anchor = AnchorEntity(world: [0, 0, -2])

        // Placeholder 3D box (we will swap this for your .usdz model later)
        let boxMesh = MeshResource.generateBox(size: 0.4)
        let material = SimpleMaterial(color: .cyan, isMetallic: true)
        let boxEntity = ModelEntity(mesh: boxMesh, materials: [material])
        anchor.addChild(boxEntity)

        // Basic directional light
        let light = DirectionalLight()
        light.light.intensity = 2000
        light.position = [1, 2, 2]
        anchor.addChild(light)

        arView.scene.addAnchor(anchor)
        return arView
    }

    func updateUIView(_ uiView: ARView, context: Context) {}
}
