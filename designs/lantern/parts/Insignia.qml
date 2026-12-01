import QtQuick
import QtQuick.Shapes
import qs.modules.common.functions
import qs.modules.iris.style

// The Lantern insignia: a paper lantern hanging from its cord, ribs across it and a cap at each end, lit from inside
// in the accent. Drawn on a 100-unit grid and scaled to the host's size; small, it keeps three ribs. A host that asks
// for a colour other than the accent (a lit tile's ink) gets the whole mark in that colour.
Item {
    id: root
    property Item host: null
    property color ink: !root.host || Qt.colorEqual(root.host.color, IrisStyle.accent) ? IrisStyle.text : root.host.color
    readonly property bool mono: !!root.host && !Qt.colorEqual(root.host.color, IrisStyle.accent)
    readonly property real size: Math.min(width, height)
    readonly property bool small: root.size < 40
    readonly property real stroke: root.small ? 5 : 3
    readonly property color glow: root.mono ? root.ink : IrisStyle.accent

    // Half the paper's width at a height: the body is an ellipse round (50, 54), 30 across and 32 tall.
    function half(y: real): real {
        const t = (y - 54) / 32
        return 30 * Math.sqrt(Math.max(0, 1 - t * t))
    }

    component Rib: ShapePath {
        id: rib
        required property real at
        strokeWidth: root.stroke * 0.7
        strokeColor: ColorUtils.applyAlpha(root.ink, 0.55)
        fillColor: "transparent"
        capStyle: ShapePath.RoundCap
        startX: 50 - root.half(rib.at); startY: rib.at
        PathQuad { x: 50 + root.half(rib.at); y: rib.at; controlX: 50; controlY: rib.at + 4 }
    }

    Shape {
        width: 100
        height: 100
        anchors.centerIn: parent
        scale: root.size / 100
        preferredRendererType: Shape.CurveRenderer
        // The cord it hangs from.
        ShapePath {
            strokeWidth: root.stroke * 0.6
            strokeColor: root.ink
            capStyle: ShapePath.RoundCap
            fillColor: "transparent"
            startX: 50; startY: 2
            PathLine { x: 50; y: 14 }
        }
        // The light inside the paper.
        ShapePath {
            strokeWidth: -1
            strokeColor: "transparent"
            fillGradient: RadialGradient {
                centerX: 50; centerY: 54; centerRadius: 34
                focalX: 50; focalY: 54
                GradientStop { position: 0; color: ColorUtils.applyAlpha(root.glow, root.mono ? 0.35 : 0.95) }
                GradientStop { position: 1; color: ColorUtils.applyAlpha(root.glow, 0.08) }
            }
            startX: 50; startY: 22
            PathArc { x: 50; y: 86; radiusX: 30; radiusY: 32 }
            PathArc { x: 50; y: 22; radiusX: 30; radiusY: 32 }
        }
        Rib { at: root.small ? 40 : 36 }
        Rib { at: 54 }
        Rib { at: root.small ? 68 : 72 }
        Rib { at: root.small ? 54 : 45 }
        Rib { at: root.small ? 54 : 63 }
        // The paper's outline.
        ShapePath {
            strokeWidth: root.stroke
            strokeColor: root.ink
            fillColor: "transparent"
            startX: 50; startY: 22
            PathArc { x: 50; y: 86; radiusX: 30; radiusY: 32 }
            PathArc { x: 50; y: 22; radiusX: 30; radiusY: 32 }
        }
        // The caps, top and bottom.
        ShapePath {
            strokeWidth: -1
            strokeColor: "transparent"
            fillColor: root.ink
            startX: 38; startY: 13
            PathLine { x: 62; y: 13 }
            PathLine { x: 62; y: 23 }
            PathLine { x: 38; y: 23 }
            PathLine { x: 38; y: 13 }
        }
        ShapePath {
            strokeWidth: -1
            strokeColor: "transparent"
            fillColor: root.ink
            startX: 38; startY: 85
            PathLine { x: 62; y: 85 }
            PathLine { x: 62; y: 95 }
            PathLine { x: 38; y: 95 }
            PathLine { x: 38; y: 85 }
        }
    }
}
